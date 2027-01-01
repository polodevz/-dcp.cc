-- discord.gg/syncrypt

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

local function v4()
	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local UserInputService = game:GetService("UserInputService")
	local HttpService = game:GetService("HttpService")
	local LocalPlayer = Players.LocalPlayer
	local ok, result = pcall(function()
		return getgenv()
	end)
	local _G_ = ok and type(result) == "table" and result or _G

	if type(_G_.NEOX_RSOC_Unload) == "function" then
		pcall(_G_.NEOX_RSOC_Unload)
	end

	local t1 = {
		TITLE = "NEOX HUB - Ragdoll Soccer",
		LOGO = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
		DIR = "NEOX HUB/Ragdoll Soccer",
		Registry = {},
		Toggles = {},
		pickers = {},
		connections = {},
		unloadHooks = {},
		alerts = true,
		alive = true
	}
	local v14 = typeof(readfile) == "function" and typeof(writefile) == "function" and typeof(isfile) == "function" and typeof(isfolder) == "function" and typeof(makefolder) == "function"

	local function v15(p1)
		if not v14 then
			return
		end

		pcall(function()
			if not isfolder("NeoxHub") then
				makefolder("NeoxHub")
			end

			writefile("NeoxHub/WindUI.lua", p1)
		end)
	end
	local function v16(p2)
		if type(p2) ~= "string" or #p2 < 10000 then
			return nil
		end

		local chunk = loadstring(p2)

		if not chunk then
			return nil
		end

		local ok2, result2 = pcall(chunk)

		return ok2 and type(result2) == "table" and type(result2.CreateWindow) == "function" and result2 or nil
	end

	local lua

	if v14 then
		pcall(function()
			if isfile("NeoxHub/WindUI.lua") then
				lua = readfile("NeoxHub/WindUI.lua")
			end
		end)
	end

	local v21 = v16(lua)

	if v21 then
		task.spawn(function()
			task.wait(15)

			local ok2, result2 = pcall(function()
				return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
			end)

			if ok2 then
				if type(result2) == "string" and #result2 > 10000 and result2 ~= lua then
					v15(result2)
				end
			end
		end)
	else
		local v24

		for i = 1, 4 do
			local ok2, result2 = pcall(function()
				return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
			end)
			local v28 = ok2 and v16(result2) or nil

			if v28 then
				v21 = v28
				v15(result2)

				break
			end

			v24 = ok2 and "bad source" or result2

			if i < 4 then
				task.wait(2)
			end
		end

		if not v21 then
			error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v24), 0)
		end
	end

	t1.WindUI = v21

	local function v29()
		v21:AddTheme({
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
	end

	pcall(v29)

	local t2 = {
		{
			"Home",
			"house"
		},
		{
			"Shooting",
			"crosshair",
			"Main"
		},
		{
			"Dribbling",
			"circle-dot",
			"Main"
		},
		{
			"Skills",
			"wand-sparkles",
			"Main"
		},
		{
			"Defending",
			"swords",
			"Main"
		},
		{
			"Goalkeeper",
			"hand",
			"Keeper"
		},
		{
			"Movement",
			"zap",
			"Player"
		},
		{
			"Ragdoll",
			"person-standing",
			"Player"
		},
		{
			"Visuals",
			"eye",
			"Looks"
		},
		{
			"World",
			"sun",
			"Looks"
		},
		{
			"Cosmetics",
			"shirt",
			"Looks"
		},
		{
			"Spoofers",
			"venetian-mask",
			"Looks"
		},
		{
			"Rewards",
			"gift",
			"Farm"
		},
		{
			"Match",
			"flag",
			"Farm"
		},
		{
			"Performance",
			"gauge",
			"Tools"
		},
		{
			"Server",
			"server",
			"Tools"
		},
		{
			"Config",
			"folder-cog",
			"Hub"
		},
		{
			"Settings",
			"settings",
			"Hub"
		}
	}
	local t3 = {}
	local t4 = {}
	local t5 = {
		ShotAimbot = true,
		AutoScore = true,
		BallMagnet = true,
		AutoTricks = true,
		AutoSteal = true,
		AutoBlock = true,
		AutoDive = true,
		AntiRagdoll = true,
		CustomSpeed = true
	}

	local function title(p3)
		local v35 = tostring(p3 or "")

		return t4[v35] or v35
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
				"Community",
				"users",
				true
			}
		},
		Shooting = {
			{
				"Silent Aim",
				"crosshair",
				true
			},
			{
				"Curve",
				"spline",
				true
			},
			{
				"Power",
				"flame",
				true
			},
			{
				"Auto Shoot",
				"target",
				true
			},
			{
				"Status",
				"activity",
				true
			}
		},
		Dribbling = {
			{
				"Ball Pickup",
				"magnet",
				true
			},
			{
				"Ball Control",
				"circle-dot",
				true
			}
		},
		Skills = {
			{
				"Auto Tricks",
				"wand-sparkles",
				true
			},
			{
				"Do A Trick",
				"sparkles",
				true
			}
		},
		Defending = {
			{
				"Steal",
				"hand",
				true
			},
			{
				"Poke",
				"pointer",
				true
			},
			{
				"Tackle",
				"swords",
				true
			},
			{
				"Guard",
				"shield",
				true
			}
		},
		Goalkeeper = {
			{
				"Auto Save",
				"shield-check",
				true
			},
			{
				"Catching",
				"hand",
				true
			},
			{
				"Diving",
				"move-diagonal",
				true
			},
			{
				"Keeper Tools",
				"wrench",
				true
			}
		},
		Movement = {
			{
				"Speed",
				"gauge",
				true
			},
			{
				"Handling",
				"rotate-cw",
				true
			},
			{
				"Slide",
				"move-right",
				true
			},
			{
				"Collision",
				"ghost",
				true
			},
			{
				"Teleport",
				"map-pin",
				true
			}
		},
		Ragdoll = { {
			"Ragdoll",
			"person-standing",
			true
		} },
		Visuals = {
			{
				"Ball",
				"circle",
				true
			},
			{
				"Players",
				"users",
				true
			},
			{
				"Camera",
				"camera",
				true
			}
		},
		World = {
			{
				"Lighting",
				"sun",
				true
			},
			{
				"Effects",
				"sparkles",
				true
			}
		},
		Cosmetics = {
			{
				"Unlocks",
				"unlock",
				true
			},
			{
				"Emotes",
				"smile",
				true
			}
		},
		Spoofers = {
			{
				"Name",
				"user-pen",
				true
			},
			{
				"Stats",
				"bar-chart-3",
				true
			}
		},
		Rewards = {
			{
				"Auto Rewards",
				"repeat",
				true
			},
			{
				"Claim",
				"gift",
				true
			},
			{
				"Codes",
				"ticket",
				true
			}
		},
		Match = {
			{
				"Join",
				"log-in",
				true
			},
			{
				"Quality Of Life",
				"sparkles",
				true
			},
			{
				"Safety",
				"shield",
				true
			},
			{
				"Status",
				"activity",
				true
			}
		},
		Performance = { {
			"FPS Boost",
			"gauge",
			true
		} },
		Server = { {
			"Server",
			"server",
			true
		} }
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

	local function v42(p4)
		if p4.obj then
			return p4.obj
		end

		local Server = t1.tabs[p4.tabName] or t1.tabs.Server
		local v44 = t6[p4.tabName .. "/" .. p4.header]

		if not v44 then
			t1.extraOrder += 10
			v44 = {
				order = t1.extraOrder,
				opened = false
			}
		end

		local function v45(p5)
			local ok2, result2 = pcall(function()
				return Server:Section({
					Title = p4.header,
					Icon = p5,
					Box = true,
					BoxBorder = true,
					Opened = v44.opened,
					TextSize = 17
				})
			end)

			if ok2 and type(result2) == "table" and type(result2.Toggle) == "function" then
				return result2
			end

			return nil
		end

		local icon = v44.icon and v45(v44.icon) or v45(nil)

		if icon then
			pcall(function()
				icon.ElementFrame.LayoutOrder = v44.order
			end)
			p4.obj = icon
		else
			pcall(function()
				Server:Section({
					Title = p4.header
				})
			end)
			p4.obj = Server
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
			local v51 = v42(p6)[v](v42(p6), p7)

			if v == "Button" then
				pcall(function()
					local UIElements = v51.UIElements

					UIElements = UIElements and v51.UIElements.ButtonIcon

					if UIElements then
						UIElements.Visible = false
					end
				end)
			end

			return v51
		end
	end

	t1.section = function(p8, p9)
		if not t1.tabs[p8] then
			p8 = "Server"
		end

		local v53 = p8 .. "/" .. p9
		local obj = t1.boxes[v53]

		if not obj then
			obj = setmetatable({
				tabName = p8,
				header = p9
			}, t7)
			t1.boxes[v53] = obj
		end

		return obj
	end

	local u55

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

		local v58 = tostring(p11 or "")

		if v58 ~= "" then
			if t1.alerts or p13 then
				pcall(function()
					v21:Notify({
						Title = tostring(p10 or "NEOX HUB"),
						Content = v58,
						Duration = tonumber(p12) or 4,
						Icon = "bell"
					})
				end)

				return
			end
		end
	end

	t1.notify = notify
	t8.Notify = function(p14, p15, p16, p17)
		notify("NEOX HUB", p16, p17)
	end
	t8.T = function(p18, p19)
		return p19
	end

	local function v59(p20)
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
	local function v63(p21, p22)
		local t10 = {}
		local v65 = p22 or {}

		for _, v in ipairs(v65) do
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
	local function v70(p23, p24)
		p23.Value = p24

		if p23.building or not p23.Callback then
			return
		end

		local ok2, result2 = pcall(p23.Callback, p24)

		if not ok2 then
			warn("[NEOX HUB] " .. tostring(p23.Idx) .. ": " .. tostring(result2))
		end
	end
	local function v73(p25, p26)
		if p25.Blocked and p26 == true then
			return false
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
			local v80 = p28 == true

			if not v73(p27, v80) then
				v80 = false
			end

			p27.building = true
			pcall(function()
				p27.element:Set(v80)
			end)
			p27.building = false

			if not (p27.Value == v80 and p27.Initialized) then
				p27.Initialized = true
				v70(p27, v80)
			end
		elseif Type == "Slider" then
			local v81 = math.clamp(tonumber(p28) or p27.Default, p27.Min, p27.Max)

			p27.building = true
			pcall(function()
				p27.element:Set(v81)
			end)
			p27.building = false
			v70(p27, v81)
		elseif Type == "Dropdown" then
			if p27.Multi then
				local v82 = v59(p28)

				p27.building = true
				pcall(function()
					p27.element:Select(v63(v82, p27.Values))
				end)
				p27.building = false
				v70(p27, v82)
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
				v70(p27, p28)
			end
		else
			local v83 = tostring(p28 or "")

			p27.building = true
			pcall(function()
				p27.element:Set(v83)
			end)
			p27.building = false
			v70(p27, v83)
		end
	end
	t11.SetValues = function(p29, p30)
		p29.Values = type(p30) == "table" and p30 or {}
		p29.building = true
		pcall(function()
			p29.element:Refresh(p29.Values)
		end)

		if p29.Multi then
			pcall(function()
				p29.element:Select(v63(p29.Value or {}, p29.Values))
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

		local picker = {
			text = p36.title .. " Key",
			default = type(p38) == "table" and p38.Default or nil,
			toggle = p36
		}

		picker.key = tostring(p37 or p36.Idx .. "Key")
		p36.picker = picker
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
			v70(p39, false)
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

			if box.count <= 0 and box.obj then
				if box.obj ~= t1.tabs[box.tabName] then
					pcall(function()
						box.obj:Destroy()
					end)
				end
			end
		end

		if t1.Registry[p39.Idx] then
			t1.Registry[p39.Idx] = nil

			local v87 = table.find(t1.order, p39.Idx)

			if v87 then
				table.remove(t1.order, v87)
			end
		end

		if p39.picker then
			local v88 = table.find(t1.pickers, p39.picker)

			if v88 then
				table.remove(t1.pickers, v88)
			end

			p39.picker = nil
		end
	end

	local function v89(p40, p41, p42, p43, p44)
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
		local v93 = p47 or {}
		local obj = setmetatable({
			Value = false,
			Callback = v93.Callback,
			building = true,
			title = title(v93.Text),
			Initialized = true
		}, t11)

		v89(obj, "Toggle", p46, false, v93.NoSave)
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
					if not v73(obj, true) then
						obj.building = true
						pcall(function()
							obj.element:Set(false)
						end)
						obj.building = false
						obj.Value = false

						return
					end
				end

				v70(obj, value)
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
		local v96 = p51 or {}
		local v97 = tonumber(v96.Min) or 0
		local v98 = tonumber(v96.Max) or 100
		local v99 = math.clamp(tonumber(v96.Default) or v97, v97, v98)
		local v100 = tonumber(v96.Rounding) or 0
		local v101 = v100 > 0 and 10 ^ (-v100) or 1
		local obj = setmetatable({
			Value = v99,
			Min = v97,
			Max = v98,
			Callback = v96.Callback,
			building = true,
			title = title(v96.Text)
		}, t11)

		v89(obj, "Slider", p50, v99, v96.NoSave)
		obj.element = p49.tab:Slider({
			Title = obj.title,
			Step = v101,
			Value = {
				Min = v97,
				Max = v98,
				Default = v99
			},
			Callback = function(p52)
				local v103 = tonumber(p52) or v99
				local v104

				if v100 > 0 then
					local v105 = 10 ^ v100

					v104 = math.floor(v103 * v105 + 0.5) / v105
				else
					v104 = math.floor(v103 + 0.5)
				end

				v70(obj, v104)
			end
		})
		obj.building = false
		obj.box = p49.tab
		p49.tab.count = (p49.tab.count or 0) + 1

		return obj
	end
	t12.AddDropdown = function(p53, p54, p55)
		local v106 = p55 or {}
		local Values = type(v106.Values) == "table" and v106.Values or {}
		local v108 = v106.Multi == true
		local v109 = v108 and {}

		v109 = v109 or nil

		local obj = setmetatable({
			Value = v109,
			Values = Values,
			Multi = v108,
			Callback = v106.Callback,
			building = true,
			title = title(v106.Text)
		}, t11)

		v89(obj, "Dropdown", p54, v108 and v63(v109, Values) or v109, v106.NoSave)

		local tab = p53.tab
		local v112 = tab
		local Dropdown = tab.Dropdown
		local t13 = {
			Title = obj.title,
			Values = Values,
			Value = v108 and v63(v109, Values) or v109,
			Multi = v108,
			AllowNone = v108 or nil
		}
		local v115 = v106.Searchable == true

		t13.SearchBarEnabled = v115 or #Values > 10 or nil
		t13.Callback = function(p56)
			if v108 then
				v70(obj, v59(p56))
			else
				if type(p56) == "table" then
					p56 = p56.Title or p56[1]
				end

				v70(obj, p56)
			end
		end
		obj.element = Dropdown(v112, t13)
		obj.building = false
		obj.box = p53.tab
		p53.tab.count = (p53.tab.count or 0) + 1

		return obj
	end
	t12.AddInput = function(p57, p58, p59)
		local v116 = p59 or {}
		local v117 = tostring(v116.Default or "")
		local obj = setmetatable({
			Value = v117,
			Callback = v116.Callback,
			building = true,
			title = title(v116.Text)
		}, t11)

		v89(obj, "Input", p58, v117, v116.NoSave)
		obj.element = p57.tab:Input({
			Title = obj.title,
			Value = v117,
			Placeholder = v116.Placeholder or v116.Numeric and "Number" or "",
			Callback = function(p60)
				local v119 = tostring(p60 or "")

				if v116.Numeric and not (v119 == "" or tonumber(v119)) then
					return
				end

				v70(obj, v119)
			end
		})
		obj.building = false
		obj.box = p57.tab
		p57.tab.count = (p57.tab.count or 0) + 1

		return obj
	end

	local function v120(p61, p62)
		local v121 = p62 or {}
		local tab = p61.tab

		tab.count = (p61.tab.count or 0) + 1

		local v123 = title(v121.Text)
		local Func = v121.Func or v121.Callback

		pcall(function()
			p61.tab:Button({
				Title = v123,
				Callback = function()
					if type(Func) ~= "function" then
						return
					end

					local ok2, result2 = pcall(Func)

					if not ok2 then
						warn("[NEOX HUB] " .. v123 .. ": " .. tostring(result2))
					end
				end
			})
		end)

		return setmetatable({}, {
			__index = {
				AddButton = function(p63, p64)
					return v120(p61, p64)
				end
			}
		})
	end

	t12.AddButton = function(p65, p66)
		return v120(p65, p66)
	end
	t12.AddParagraph = function(p67, p68)
		local v127 = p68 or {}
		local u128
		local u129 = tostring(v127.Content or v127.Desc or "")

		p67.tab.count = (p67.tab.count or 0) + 1
		pcall(function()
			u128 = p67.tab:Paragraph({
				Title = tostring(v127.Title or ""),
				Desc = u129
			})
		end)

		local function v130(p69)
			local v131 = tostring(p69)

			if not u128 or v131 == u129 then
				return
			end

			u129 = v131
			pcall(function()
				u128:SetDesc(v131)
			end)
		end

		return {
			SetText = function(p70, p71)
				v130(p71)
			end,
			SetDesc = function(p72, p73)
				v130(p73)
			end,
			SetTitle = function(p74, p75)
				if u128 then
					pcall(function()
						u128:SetTitle(tostring(p75))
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
	t12.AddDivider = function()
	end

	local function v132(p78)
		local v133 = t3[tostring(p78)]

		if v133 then
			return v133[1], v133[2]
		end

		return "Server", title(p78)
	end

	t1.card = function(p79, p80)
		return setmetatable({
			tab = t1.section(p79, p80)
		}, t12)
	end

	local t14 = {}

	t14.__index = t14
	t14.AddLeftGroupbox = function(p81, p82)
		local v135, v136 = v132(p82)

		return t1.card(v135, v136)
	end
	t14.AddRightGroupbox = t14.AddLeftGroupbox

	local t15 = {}

	t15.__index = t15
	t15.AddTabSection = function()
	end
	t15.AddTab = function()
		return setmetatable({}, t14)
	end
	t15.AddSettingsTab = function()
		return setmetatable({}, t14)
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
	local t16 = {
		Namecall = function()
			local Api = compat.Api

			if not Api.HookMetamethod or not Api.GetNamecallMethod then
				return false
			end

			local proxy = newproxy(true)

			getmetatable(proxy).__index = function()
				return "plain"
			end

			local v142 = Api.HookMetamethod(proxy, "__index", function()
				return "hooked"
			end)
			local v143 = type(v142) == "function" and proxy.probe == "hooked" and v142(proxy, "probe") == "plain"

			return v143
		end,
		Connections = function()
			if not compat.Api.GetConnections then
				return false
			end

			local BindableEvent = Instance.new("BindableEvent")
			local n2 = 0

			local function v146()
				n2 += 1
			end

			local connection = BindableEvent.Event:Connect(v146)

			for _, v in ipairs(compat.Api.GetConnections(BindableEvent.Event)) do
				if v.Function == v146 then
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
			local v150 = t16[p84]

			if not v150 then
				return nil
			end

			local thread = coroutine.create(v150)
			local v152, v153 = coroutine.resume(thread)
			local v154 = v152 and coroutine.status(thread) == "dead" and v153 == true

			if coroutine.status(thread) == "suspended" then
				pcall(coroutine.close, thread)
			end

			rawset(p83, p84, v154)

			return v154
		end
	})
	compat.Has = function(p85)
		local v155 = type(p85) == "table" and p85 or { p85 }

		for _, v in ipairs(v155) do
			if not compat.Caps[v] then
				return false, v
			end
		end

		return true
	end
	compat.HookMeta = function(p86, p87, p88)
		if not compat.Caps.Namecall then
			return nil
		end

		local u158 = p88

		pcall(function()
			local v159 = compat.Api.NewCClosure(p88)

			if type(v159) == "function" then
				u158 = v159
			end
		end)

		local ok2, result2 = pcall(compat.Api.HookMetamethod, p86, p87, u158)

		if not ok2 or type(result2) ~= "function" then
			return nil
		end

		local function v162()
			compat.Api.HookMetamethod(p86, p87, result2)
		end

		table.insert(compat.Restores, v162)

		local function v163()
			local v164 = table.find(compat.Restores, v162)

			if not v164 then
				return
			end

			table.remove(compat.Restores, v164)
			pcall(v162)
		end

		return result2, v163
	end
	compat.RestoreAll = function()
		for i = #compat.Restores, 1, -1 do
			pcall(compat.Restores[i])
		end

		table.clear(compat.Restores)
	end

	local function v166(p89)
		if type(p89) == "string" then
			return t8.Options[p89]
		end

		return p89
	end

	compat.NeedCap = function(p90, p91)
		local v167 = v166(p90)

		if type(v167) == "table" and v167.Hide and not compat.Has(p91) then
			v167:Hide()
		end
	end
	compat.Block = function(p92)
		local v168 = v166(p92)

		if type(v168) == "table" and v168.Hide then
			v168:Hide()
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
			if type(getthreadidentity) == "function" then
				if type(setthreadidentity) == "function" and getthreadidentity() < 3 then
					setthreadidentity(8)
				end
			end
		end)
		u55 = v21:CreateWindow({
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
		t1.Window = u55

		local function v171()
			u55:SetToggleKey(Enum.KeyCode.RightControl)
		end

		pcall(v171)
		pcall(function()
			v21:SetNotificationLower(true)
		end)

		local t17 = {}

		for _, v in ipairs(t2) do
			local v175 = v[3]
			local v176 = u55

			if v175 then
				if t17[v175] == nil then
					local ok2, result2 = pcall(function()
						return u55:Section({
							Title = v175,
							Opened = true
						})
					end)

					t17[v175] = ok2 and type(result2) == "table" and type(result2.Tab) == "function" and result2 or false
				end

				v176 = t17[v175] or u55
			end

			local ok2, result2 = pcall(function()
				return v176:Tab({
					Title = v[1],
					Icon = v[2]
				})
			end)

			if not ok2 or type(result2) ~= "table" then
				ok2, result2 = pcall(function()
					return v176:Tab({
						Title = v[1]
					})
				end)
			end

			if not ok2 or type(result2) ~= "table" then
				result2 = u55:Tab({
					Title = v[1]
				})
			end

			t1.tabs[v[1]] = result2
		end

		pcall(function()
			u55:OnDestroy(function()
				t1.windowGone = true

				if t1.unload then
					t1.unload()
				end
			end)
		end)
		t8.Window = setmetatable({}, t15)

		if type(p101) == "table" and type(p101.OnUnlocked) == "function" then
			local u181 = false

			task.spawn(function()
				local ok2, result2 = pcall(p101.OnUnlocked)

				if not ok2 then
					warn("[NEOX HUB] " .. tostring(result2))
				end

				u181 = true
			end)

			local v184 = os.clock() + 3

			while not u181 and os.clock() < v184 do
				task.wait()
			end
		end

		t8:Finish()

		return t8.Window
	end

	local t18 = {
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
		local function v186(p102, p103)
			notify(p102, p103, 3, true)
		end

		local t19

		t19 = {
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
				local v190 = ok2 and result2 or nil

				return v190
			end,
			dur = function(p105)
				local v191 = math.max(0, math.floor(p105))

				if v191 < 60 then
					return v191 .. "s"
				end

				if v191 < 3600 then
					return string.format("%dm %ds", v191 // 60, v191 % 60)
				end

				if v191 < 86400 then
					return string.format("%dh %dm", v191 // 3600, v191 % 3600 // 60)
				end

				return string.format("%dd %dh", v191 // 86400, v191 % 86400 // 3600)
			end,
			isPremium = function()
				local neoxKeyType = t19.genv("NEOX_KEY_TYPE")

				return neoxKeyType == "lifetime" or neoxKeyType == "1month"
			end,
			keyType = function()
				local neoxKeyType = t19.genv("NEOX_KEY_TYPE")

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
		}
		t19.timeLeft = function()
			if t19.genv("NEOX_KEY_IS_LIFETIME") then
				return "Never"
			end

			local neoxKeyExpiry = t19.genv("NEOX_KEY_EXPIRY")

			if type(neoxKeyExpiry) ~= "number" then
				return "Unknown"
			end

			local v195 = math.floor(neoxKeyExpiry - os.time())

			if v195 <= 0 then
				return "Expired"
			end

			return t19.dur(v195)
		end
		t19.expiresOn = function()
			if t19.genv("NEOX_KEY_IS_LIFETIME") then
				return "Never"
			end

			local neoxKeyExpiry = t19.genv("NEOX_KEY_EXPIRY")

			if type(neoxKeyExpiry) == "number" then
				return os.date("%Y-%m-%d %H:%M", neoxKeyExpiry)
			end

			return "Unknown"
		end
		t19.field = function(p106, p107, p108)
			return string.format("<font color=\"rgb(%d,%d,%d)\">%s:</font> %s", math.floor(p108.R * 255), math.floor(p108.G * 255), math.floor(p108.B * 255), p106, tostring(p107))
		end
		t19.copy = function(p109, p110, p111)
			local setclipboard_ = setclipboard or toclipboard

			if type(setclipboard_) == "function" and pcall(setclipboard_, p109) then
				v186("Copied", p110)
			else
				v186("NEOX HUB", p111 or p109)
			end
		end
		t19.put = function(p112, p113, p114)
			if p112 and t19.cache[p113] ~= p114 then
				t19.cache[p113] = p114
				pcall(function()
					p112:SetDesc(p114)
				end)
			end
		end
		t19.executor = "Unknown"
		pcall(function()
			if type(identifyexecutor) == "function" then
				local v198, v199 = identifyexecutor()

				if type(v198) == "string" and v198 ~= "" then
					t19.executor = type(v199) == "string" and v199 ~= "" and v198 .. " " .. v199 or v198
				end
			end
		end)

		local Home = t1.section("Home", "Membership")

		if t19.isPremium() then
			Home:Paragraph({
				Title = "NEOX HUB | PREMIUM ACTIVE",
				Desc = "Thank you for supporting NEOX HUB!\nNo ads, no key resets. Enjoy the match.",
				Image = t1.LOGO,
				ImageSize = 60
			})
		else
			Home:Paragraph({
				Title = "NEOX HUB | GO PREMIUM",
				Desc = "You are on the free 10 hour key.\n\n" .. "With Premium you get:\n" .. "  - No ads, no new key every 10 hours\n" .. "  - Play all night without your key running out\n" .. "  - Monthly or Lifetime (never expires)\n" .. "  - You support new features and fixes\n\n" .. "Get it at: " .. t19.PREMIUM_URL,
				Image = t1.LOGO,
				ImageSize = 60
			})
			Home:Button({
				Title = "Copy Premium Link",
				Callback = function()
					t19.copy("https://" .. t19.PREMIUM_URL, "Premium link copied! Paste it in your browser.", "Go to " .. t19.PREMIUM_URL)
				end
			})
		end

		local Home2 = t1.section("Home", "Account")

		connect(RunService.Heartbeat, function()
			t19.frames += 1

			local now = os.clock()

			if now - t19.fpsAt >= 1 then
				t19.fps = t19.frames
				t19.frames = 0
				t19.fpsAt = now
			end
		end)
		t19.sessionDesc = function()
			local field = t19.field
			local color3 = Color3.fromRGB(100, 230, 160)
			local color32 = Color3.fromRGB(120, 180, 255)
			local color33 = Color3.fromRGB(160, 165, 180)
			local color34 = Color3.fromRGB(255, 175, 90)
			local v208 = tostring(game.JobId)

			if #v208 > 18 then
				v208 = string.sub(v208, 1, 18) .. "..."
			end

			local neoxKeyUsageCount = t19.genv("NEOX_KEY_USAGE_COUNT")
			local neoxKeyDiscord = t19.genv("NEOX_KEY_DISCORD")
			local neoxActiveHwid = t19.genv("NEOX_ACTIVE_HWID")
			local s1 = "-"

			pcall(function()
				local value = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()

				if type(value) == "number" then
					s1 = math.floor(value) .. "ms"
				end
			end)

			local s2 = "Unknown"

			pcall(function()
				s2 = tostring(LocalPlayer.AccountAge) .. " days"
			end)

			local User = field("User", LocalPlayer.Name, color3)
			local Executor = field("Executor", t19.executor, color3)
			local Game = field("Game", "Ragdoll Soccer [" .. tostring(game.PlaceId) .. "]", color32)
			local Server = field("Server", v208, color33)
			local Players2 = field("Players", #Players:GetPlayers() .. "/" .. tostring(Players.MaxPlayers), color33)
			local sessionTime = field("Session time", t19.dur(os.clock() - t19.start), color34)
			local keyType = field("Key Type", t19.keyType(), color32)
			local timeLeft = field("Time Left", t19.timeLeft(), color34)
			local expiresOn = field("Expires On", t19.expiresOn(), color33)
			local Usage = field("Usage", type(neoxKeyUsageCount) == "number" and tostring(neoxKeyUsageCount) or "-", color33)
			local Discord = field("Discord", type(neoxKeyDiscord) == "string" and neoxKeyDiscord ~= "" and neoxKeyDiscord or "Not Linked", color32)
			local v226 = field
			local s3 = "HWID"
			local v228 = type(neoxActiveHwid) == "string" and #neoxActiveHwid >= 4 and "****" .. string.sub(neoxActiveHwid, -4) or "Unknown"

			return User .. "\n" .. Executor .. "\n" .. Game .. "\n" .. Server .. "\n" .. Players2 .. "\n" .. sessionTime .. "\n" .. keyType .. "\n" .. timeLeft .. "\n" .. expiresOn .. "\n" .. Usage .. "\n" .. Discord .. "\n" .. v226(s3, v228, color33) .. "\n" .. field("Ping", s1, color3) .. "\n" .. field("FPS", tostring(t19.fps), color3) .. "\n" .. field("Account Age", s2, color33)
		end
		t19.session = Home2:Paragraph({
			Title = "Session",
			Desc = t19.sessionDesc()
		})
		t1.section("Home", "Community"):Button({
			Title = "Copy Discord Invite",
			Callback = function()
				t19.copy(t19.DISCORD, "Discord invite has been copied to your clipboard.", "neoxsoftworks.eu/discord")
			end
		})
		task.spawn(function()
			while t1.alive do
				task.wait(1)

				if not t1.alive then
					break
				end

				if u55 and u55.Closed then
					continue
				end

				local exitTo

				repeat
					pcall(function()
						t19.put(t19.session, "session", t19.sessionDesc())
					end)
					exitTo = nil

					while true do
						if t1.alive then
							task.wait(1)

							if not t1.alive then
								break
							end

							if u55 and u55.Closed then
								continue
							end

							exitTo = 1

							break
						end

						break
					end
				until exitTo ~= 1

				return
			end
		end)
		task.spawn(function()
			if t19.isPremium() then
				return
			end

			task.wait(20)

			local t20 = {}
			local now = os.clock()

			local function v232(p115, p116, p117)
				if t20[p115] then
					return
				end

				t20[p115] = true
				v186(p116, p117 .. "\nCopy the link in Home > Copy Premium Link.")
			end

			while t1.alive do
				local neoxKeyExpiry = t19.genv("NEOX_KEY_EXPIRY")
				local v234 = type(neoxKeyExpiry) == "number" and math.floor(neoxKeyExpiry - os.time()) or nil

				if v234 and v234 > 0 then
					if v234 <= 900 then
						local exitTo

						repeat
							v232("15m", "Key Expiring Soon", "Your free key ends in about " .. math.max(1, math.floor(v234 / 60)) .. " minutes. Premium never stops your session.")
							exitTo = nil

							while true do
								if os.clock() - now >= 1800 then
									v232("play", "Nice Session!", "You've been playing for 30+ minutes. Premium keeps it going all night with no key resets.")
								end

								task.wait(30)

								if not t1.alive then
									break
								end

								local neoxKeyExpiry2 = t19.genv("NEOX_KEY_EXPIRY")

								v234 = type(neoxKeyExpiry2) == "number" and math.floor(neoxKeyExpiry2 - os.time()) or nil

								if not v234 or not (v234 > 0) then
									continue
								end

								if v234 <= 900 then
									exitTo = 1

									break
								end

								if v234 <= 3600 then
									v232("60m", "Key Ends In 1 Hour", "Your free key has about 1 hour left. With Premium you never need a new key.")
								end
							end
						until exitTo ~= 1

						return
					end

					if v234 <= 3600 then
						v232("60m", "Key Ends In 1 Hour", "Your free key has about 1 hour left. With Premium you never need a new key.")
					end

					if os.clock() - now >= 1800 then
						v232("play", "Nice Session!", "You've been playing for 30+ minutes. Premium keeps it going all night with no key resets.")
					end

					task.wait(30)
				else
					if os.clock() - now >= 1800 then
						v232("play", "Nice Session!", "You've been playing for 30+ minutes. Premium keeps it going all night with no key resets.")
					end

					task.wait(30)
				end
			end
		end)

		local Settings = t1.card("Settings", "Appearance")
		local t21 = {}

		pcall(function()
			local t22 = {}

			for k, v in pairs(v21:GetThemes()) do
				local v242 = type(k) == "string" and k or type(v) == "string" and v

				v242 = v242 or type(v) == "table" and v.Name or nil

				if type(v242) == "string" and not t22[v242] then
					t22[v242] = true
					table.insert(t21, v242)
				end
			end
		end)
		table.sort(t21)

		local v243 = table.find(t21, "NEOX")

		if v243 then
			table.remove(t21, v243)
		end

		table.insert(t21, 1, "NEOX")
		Settings:AddDropdown("NX_Theme", {
			Text = "Theme",
			Values = t21,
			Default = 1,
			Callback = function(p118)
				pcall(function()
					v21:SetTheme(p118)
				end)
			end
		})
		Settings:AddToggle("NX_SeeThrough", {
			Text = "See-Through Window",
			Default = false,
			Callback = function(p119)
				pcall(function()
					u55:ToggleTransparency(p119)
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
					u55:SetUIScale(p120)
				end)
			end
		})

		local Settings2 = t1.card("Settings", "Menu")

		Settings2:AddDropdown("NX_MenuKey", {
			Text = "Menu Key",
			Values = {
				"RightControl",
				"RightShift",
				"LeftAlt",
				"RightAlt",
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
				local v245 = Enum.KeyCode[tostring(p121)]

				if v245 then
					pcall(function()
						u55:SetToggleKey(v245)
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
				local v249 = table.clone(t18)
				local default = type(picker.default) == "string" and picker.default ~= "" and picker.default or "None"

				if not table.find(v249, default) then
					table.insert(v249, 2, default)
				end

				picker.bound = default ~= "None" and default or nil
				Settings3:AddDropdown(picker.key, {
					Text = picker.text,
					Values = v249,
					Default = default,
					Callback = function(p123)
						picker.bound = p123 and p123 ~= "None" and p123 or nil
					end
				})
			end

			connect(UserInputService.InputBegan, function(p124, p125)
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
			Desc = "Toggle the window with the key selected above (default: RightControl).",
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

			local v256, v257, v258 = ipairs({
				"NEOX HUB",
				t1.DIR,
				t23.PROFILES
			})
			local v259 = geniter(v256, v257, v258)
			local v260 = table.pack(v259())

			if v260[1] then
				local v261 = v260[3]

				while true do
					pcall(function()
						if type(isfolder) == "function" then
							if not isfolder(v261) then
								makefolder(v261)
							end
						else
							makefolder(v261)

							return
						end
					end)

					local v262 = table.pack(v259())

					if not v262[1] then
						break
					end

					v261 = v262[3]
				end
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
				local v268 = string.match(tostring(v), "([^/\\]+)%.json$")

				if v268 then
					table.insert(t24, v268)
				end
			end

			table.sort(t24)

			return t24
		end

		local function v269(p128)
			local Value = p128.obj.Value

			if p128.kind == "Color" then
				local ok2, result2 = pcall(function()
					return Value:ToHex()
				end)
				local v273 = ok2 and result2 or nil

				return v273
			end

			if p128.kind ~= "Dropdown" or not p128.obj.Multi then
				local kind = type(Value)

				if kind == "boolean" or kind == "number" or kind == "string" then
					return Value
				end

				return nil
			end

			local t25 = {}
			local v276 = type(Value) == "table" and Value or {}

			for k, v in pairs(v276) do
				if v then
					t25[#t25 + 1] = tostring(k)
				end
			end

			table.sort(t25)

			return t25
		end

		t23.payload = function()
			local t26 = {}

			for _, v in ipairs(t1.order) do
				local v282 = t1.Registry[v]
				local v283 = not v282.nosave and v269(v282)

				v283 = v283 or nil

				if v283 ~= nil then
					t26[v] = {
						kind = v282.kind,
						value = v283
					}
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
				local v288 = t1.Registry[k]

				if v288 and not v288.nosave and type(v) == "table" and v.value ~= nil then
					table.insert(t28, {
						entry = v288,
						value = v.value
					})
				end
			end

			table.sort(t28, function(p130, p131)
				local v289 = t27[p130.entry.kind] or 6
				local v290 = t27[p131.entry.kind] or 6

				if v289 == v290 then
					return p130.entry.order < p131.entry.order
				end

				return v289 < v290
			end)

			local n3 = 0

			for _, v in ipairs(t28) do
				if v.entry.obj.Value == v.value and type(v.value) ~= "table" then
					n3 += 1
				elseif pcall(function()
						v.entry.obj:SetValue(v.value)
					end) then
					n3 += 1
				end
			end

			return n3
		end
		t23.encode = function(p132)
			local ok2, result2 = pcall(function()
				return HttpService:JSONEncode(p132)
			end)
			local v296 = ok2 and result2 or nil

			return v296
		end
		t23.decode = function(p133)
			local ok2, result2 = pcall(function()
				return HttpService:JSONDecode(p133)
			end)
			local v299 = ok2 and result2 or nil

			return v299
		end
		t23.ago = function(p134)
			if not p134 then
				return "never"
			end

			local v300 = math.max(0, math.floor(os.clock() - p134))

			if v300 < 60 then
				return v300 .. "s ago"
			end

			if v300 < 3600 then
				return math.floor(v300 / 60) .. "m ago"
			end

			return math.floor(v300 / 3600) .. "h ago"
		end
		t23.autoName = function()
			if not t23.canFiles then
				return nil
			end

			local ok2, result2 = pcall(isfile, t23.AUTOLOAD)

			if ok2 then
				if result2 then
					local ok3, result3 = pcall(readfile, t23.AUTOLOAD)
					local v305 = ok3 and t23.clean(result3) or ""

					return v305 ~= "" and v305 or nil
				end
			end

			return nil
		end
		t23.status = function()
			if not t23.statusRef then
				return
			end

			local v307 = "Current: " .. (t23.current or "none loaded")
			local v308 = "Last saved: " .. t23.ago(t23.savedAt)
			local autoLoad = t23.autoName() or "off"
			local t29 = {
				v307,
				v308,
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

			local v310 = t23.list()

			pcall(function()
				t23.drop:Refresh(v310)
			end)

			if p135 and table.find(v310, p135) then
				t23.selected = p135
				pcall(function()
					t23.drop:Select(p135)
				end)
			end
		end
		t23.save = function(p136, p137)
			local v311 = t23.clean(p136)

			if v311 == "" then
				v186("Config", "Type a config name first.")

				return false
			end

			local v312 = t23.encode(t23.payload())

			if t23.canFiles and v312 then
				if t23.ensureFolders() then
					if pcall(writefile, t23.path(v311), v312) then
						local now = os.clock()

						t23.current = v311
						t23.savedAt = now
						t23.savedText = v312

						if not p137 then
							v186("Config Saved", "Saved as \"" .. v311 .. "\".")
						end

						t23.refresh(v311)
						t23.status()

						return true
					end
				end
			end

			v186("Save Failed", t23.canFiles and "Could not write the config file." or "Your executor does not support saving files.")

			return false
		end
		t23.load = function(p138, p139)
			local v314 = t23.clean(p138)
			local ok2, result2 = pcall(readfile, t23.path(v314))
			local v317 = ok2 and t23.decode(result2) or nil

			if type(v317) ~= "table" then
				if not p139 then
					v186("Load Failed", "Could not read \"" .. v314 .. "\".")
				end

				return false
			end

			local v318 = t23.apply(v317)

			t23.current = v314
			t23.savedText = t23.encode(t23.payload())

			if not p139 then
				v186("Config Loaded", "\"" .. v314 .. "\": applied " .. v318 .. " settings.")
			end

			t23.status()

			return true, v318
		end

		local function v319()
			if t23.selected then
				return true
			end

			v186("Config", "Pick a config in Select Config first.")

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
				local v321 = type(p140) == "table" and p140[1]
				local v322 = v321 or p140

				t23.selected = v322 and t23.clean(v322) or nil
			end
		})
		Config:Input({
			Title = "Config Name",
			Value = "",
			Placeholder = "e.g. Main",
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
				if v319() then
					t23.load(t23.selected)
				end
			end
		})
		Config:Button({
			Title = "Overwrite Selected",
			Callback = function()
				if v319() then
					t23.save(t23.selected)
				end
			end
		})
		Config:Button({
			Title = "Rename Selected",
			Callback = function()
				if not v319() then
					return
				end

				local selected = t23.selected
				local v325 = t23.clean(t23.typed)

				if v325 == "" or v325 == selected then
					v186("Config", "Type the new name in Config Name first.")

					return
				end

				local ok2, result2 = pcall(readfile, t23.path(selected))

				if ok2 and type(result2) == "string" then
					if pcall(writefile, t23.path(v325), result2) then
						if type(delfile) == "function" then
							pcall(delfile, t23.path(selected))
						end

						if t23.autoName() == selected then
							pcall(writefile, t23.AUTOLOAD, v325)
						end

						if t23.current == selected then
							t23.current = v325
						end

						v186("Config", "Renamed to \"" .. v325 .. "\".")
						t23.refresh(v325)
						t23.status()

						return
					end
				end

				v186("Rename Failed", "Could not rename that config.")
			end
		})
		Config:Button({
			Title = "Delete Selected",
			Callback = function()
				if not v319() then
					return
				end

				local selected = t23.selected
				local ok2, result2 = pcall(isfile, t23.path(selected))

				if not t23.canFiles or type(delfile) ~= "function" or not ok2 or not result2 then
					v186("Delete Failed", "Could not delete that config.")

					return
				end

				pcall(delfile, t23.path(selected))

				if t23.autoName() == selected then
					pcall(delfile, t23.AUTOLOAD)
				end

				if t23.current == selected then
					t23.current = nil
				end

				v186("Config", "Deleted \"" .. selected .. "\".")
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

				if p142 then
					if t23.autoName() and not t23.selected and not t23.current then
						return
					end
				end

				if p142 then
					local selected = t23.selected or t23.current

					if not selected then
						v186("Config", "Pick or save a config first, then turn this on.")

						return
					end

					t23.ensureFolders()
					pcall(writefile, t23.AUTOLOAD, selected)
					v186("Config", "\"" .. selected .. "\" will load when the script starts.")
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
					v186("Config", "Load or save a config first; auto save keeps that one up to date.")
				end
			end
		})

		local Config3 = t1.section("Config", "Clipboard")

		Config3:Button({
			Title = "Export Settings To Clipboard",
			Callback = function()
				local v334 = t23.encode(t23.payload())
				local setclipboard_ = setclipboard

				setclipboard_ = setclipboard_ or toclipboard

				if not v334 or type(setclipboard_) ~= "function" or not pcall(setclipboard_, v334) then
					v186("Export Failed", "Your executor does not support the clipboard.")

					return
				end

				v186("Exported", "Settings copied to clipboard.")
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
				local v336 = string.match(tostring(t23.importText or ""), "^%s*(.-)%s*$")

				if v336 == "" then
					v186("Import Failed", "Paste exported settings into the box first.")

					return
				end

				local v337 = t23.decode(v336)

				if type(v337) ~= "table" then
					v186("Import Failed", "That is not valid exported settings.")

					return
				end

				local v338 = t23.apply(v337)

				if v338 == 0 then
					v186("Import Failed", "Nothing in there matched this script.")

					return
				end

				v186("Imported", "Applied " .. v338 .. " settings. Save them as a config to keep them.")
			end
		})
		t1.section("Config", "Reset"):Button({
			Title = "Reset All Settings To Default",
			Callback = function()
				if os.clock() - t23.resetArmed > 4 then
					t23.resetArmed = os.clock()
					v186("Reset", "Tap again within 4 seconds to reset every setting to default.")

					return
				end

				t23.resetArmed = 0

				local t30 = {}

				for _, v in ipairs(t1.order) do
					local v342 = t1.Registry[v]

					if not (v342.default == nil or v342.nosave) then
						local default = v342.default

						if v342.kind == "Color" then
							local ok2, result2 = pcall(function()
								return default:ToHex()
							end)

							default = ok2 and result2 or nil
						end

						if default ~= nil then
							t30[v] = {
								kind = v342.kind,
								value = default
							}
						end
					end
				end

				local v346 = t23.apply(t30)

				t23.current = nil
				t23.status()
				v186("Reset", "Reset " .. v346 .. " settings to default.")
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

				if not t23.autoSave then
					t23.status()

					continue
				end

				if not t23.current or not t23.canFiles then
					t23.status()

					continue
				end

				local exitTo

				repeat
					local v348 = t23.encode(t23.payload())

					if v348 and v348 ~= t23.savedText then
						t23.save(t23.current, true)
					end

					exitTo = nil

					while true do
						t23.status()

						if t1.alive then
							task.wait(60)

							if not t1.alive then
								break
							end

							if t23.autoSave and t23.current and t23.canFiles then
								exitTo = 1

								break
							end

							continue
						end

						break
					end
				until exitTo ~= 1

				return
			end
		end)
		pcall(function()
			u55:SelectTab(1)
		end)
		v186(t1.TITLE, "Loaded Successfully! Press RightControl to hide or show the menu.")
		task.delay(1, function()
			if not t1.alive then
				return
			end

			local v349 = t23.autoName()

			if not v349 then
				return
			end

			local v350, v351 = t23.load(v349, true)

			if v350 then
				t23.refresh(v349)
				v186("Config Auto-Loaded", "\"" .. v349 .. "\": applied " .. tostring(v351) .. " settings.")
			end
		end)
	end
	t1.unload = function()
		if not t1.alive then
			return
		end

		for _, v in ipairs(t1.order) do
			local v354 = t1.Registry[v]

			if v354.kind == "Toggle" and v354.obj.Value == true and v354.default ~= true then
				pcall(function()
					v354.obj:SetValue(false)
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
				u55:Destroy()
			end)
		end

		if _G_.NEOX_RSOC_Unload == t1.unload then
			_G_.NEOX_RSOC_Unload = nil
		end
	end
	_G_.NEOX_RSOC_Unload = t1.unload

	return t8
end

local v359 = v4()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer
local TeleportService = game:GetService("TeleportService")
local NX = v359.NX
local t31, t32, t33, v374, v375, v376, v377, v378, v379, v380
local v381, v382, v383, v384, v385

do
	local Shared = ReplicatedStorage:WaitForChild("Shared")
	local Game = Shared:WaitForChild("Game")
	local Net = Shared:WaitForChild("Net")

	t31 = { "WELCOME" }
	t32 = {
		Unloaded = false,
		ForceShotUntil = 0,
		AutoScoreUntil = 0,
		Aimbot = false,
		AimMode = nil,
		AimSpot = nil,
		AimWidth = 70,
		AimHeight = 70,
		AimRange = 150,
		Humanize = false,
		Curve = false,
		CurveDir = nil,
		CurveStrength = 35,
		MaxPower = false,
		ShotPower = 100,
		Accuracy = false,
		AutoShootRange = 70,
		AutoShootHold = 0.3,
		MagnetRange = 60,
		MagnetLowOnly = false,
		Reach = 2,
		TrickList = nil,
		TrickRange = 12,
		TrickCooldown = 1.5,
		ManualTrick = nil,
		StealRange = 40,
		PokeRange = 7,
		SlideRange = 9,
		GuardDistance = 5,
		SaveWindow = 0.6,
		MinShotSpeed = 20,
		LowSave = nil,
		SavePoint = nil,
		CatchReach = 3,
		DiveBoost = 1.5,
		CustomSpeed = false,
		Jog = 19,
		Sprint = 31,
		Accel = 2,
		Turn = 1.6,
		SlideBoost = 1.6,
		GetUpRate = 3,
		BallColor = Color3.fromRGB(255, 220, 60),
		FOV = 80,
		ClockTime = 14,
		Saturation = 0.3,
		Contrast = 0.15,
		Bloom = 0.6,
		FpsCap = 240,
		FpsPreset = nil,
		SpoofName = "",
		SpoofCoins = 999999,
		SpoofPing = 1,
		SpoofGoals = 99,
		Emote = nil,
		Team = nil,
		JoinKeeper = false,
		Code = ""
	}

	local t34 = {}

	t33 = {}

	local function v390(p145)
		if not (typeof(p145) == "Instance" and p145:IsA("ModuleScript")) then
			return nil
		end

		local ok, result = pcall(require, p145)

		if ok then
			return result
		end

		return nil
	end

	v374 = function(...)
		local v393 = table.concat({ ... }, ".")

		if t34[v393] then
			return t34[v393]
		end

		local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
		local Client = PlayerScripts and PlayerScripts:FindFirstChild("Client")
		local Game2 = Client and Client:FindFirstChild("Game")

		for _, v in ipairs({ ... }) do
			Game2 = Game2 and Game2:FindFirstChild(v)
		end

		local v399 = v390(Game2)

		if v399 then
			t34[v393] = v399
		end

		return v399
	end
	v375 = function(...)
		local v400 = "shared." .. table.concat({ ... }, ".")

		if t34[v400] then
			return t34[v400]
		end

		local v401 = Game

		for _, v in ipairs({ ... }) do
			v401 = v401 and v401:FindFirstChild(v)
		end

		local v404 = v390(v401)

		if type(v404) == "table" then
			t34[v400] = v404
		end

		return v404
	end
	v376 = function()
		local Kick = v375("Kick")

		if type(Kick) == "table" and Kick.Strike then
			if Kick.Flight then
				return Kick
			end
		end

		return nil
	end
	v377 = function()
		local MannequinAnimation = v375("MannequinAnimation", "Tuning")

		if type(MannequinAnimation) == "table" then
			if type(MannequinAnimation.Speed) == "table" then
				return MannequinAnimation
			end
		end

		return nil
	end
	v378 = function()
		local Dribble = v375("Dribble", "Rules")

		if type(Dribble) == "table" and type(Dribble.Pickup) == "table" then
			return Dribble
		end

		return nil
	end
	v379 = function(p146, p147, p148)
		local v408 = t33[p146]

		if v408 and v408[p147] then
			if v408[p147][p148] then
				return v408[p147][p148].v
			end
		end

		return p147[p148]
	end
	v380 = function(p149, p150, p151, p152)
		if type(p150) ~= "table" then
			return
		end

		t33[p149] = t33[p149] or {}

		local v409 = t33[p149]

		v409[p150] = v409[p150] or {}

		if not v409[p150][p151] then
			v409[p150][p151] = {
				v = p150[p151]
			}
		end

		pcall(function()
			p150[p151] = p152
		end)
	end
	v381 = function(p153)
		local v410 = t33[p153]

		if not v410 then
			return
		end

		for k, v in pairs(v410) do
			for k2, v2 in pairs(v) do
				pcall(function()
					k[k2] = v2.v
				end)
			end
		end

		t33[p153] = nil
	end
	v382 = function(p154, p155, p156, p157)
		if type(p155) == "table" then
			if type(v379(p154, p155, p156)) == "number" then
				v380(p154, p155, p156, v379(p154, p155, p156) * p157)
			end
		end
	end
	v383 = function(p158)
		return Net:FindFirstChild("RE/" .. p158)
	end

	local function v415(p159)
		return Net:FindFirstChild("RF/" .. p159)
	end

	v384 = function(p160, ...)
		local v416 = v383(p160)

		if not v416 then
			return false
		end

		local v417 = table.pack(...)

		pcall(function()
			v416:FireServer(table.unpack(v417, 1, v417.n))
		end)

		return true
	end
	v385 = function(p161, ...)
		local v418 = v415(p161)

		if not v418 then
			return false, nil
		end

		local v419 = table.pack(...)

		local function v420()
			return v418:InvokeServer(table.unpack(v419, 1, v419.n))
		end

		return pcall(v420)
	end
end

local function v421(p162, p163)
	NX.notify(p162, p163, 4)
end
local function v422(p164)
	return Vector3.new(p164.X, 0, p164.Z)
end
local function v423()
	return LocalPlayer.Character
end
local function v424(p165)
	if not p165 then
		return nil
	end

	local Root = p165:FindFirstChild("Root") or p165:FindFirstChild("HumanoidRootPart") or p165:FindFirstChild("Pelvis")

	if Root and Root:IsA("BasePart") then
		return Root
	end

	if p165:IsA("Model") and p165.PrimaryPart then
		return p165.PrimaryPart
	end

	return nil
end
local function v426()
	return v424(v423())
end
local function v427(p166)
	return p166 ~= nil and (p166:GetAttribute("Role") == "Goalkeeper" or p166:GetAttribute("AIGoalie") ~= nil or p166.Name:find("AIGoalie") ~= nil)
end
local function v428(p167)
	local attribute = p167 and p167:GetAttribute("DribbleId")

	return type(attribute) == "number" and attribute or 0
end
local function v430()
	local t35 = {}
	local t36 = {}

	local function v433(p168)
		if p168 then
			if p168:IsA("Model") and p168.Parent and not t36[p168] then
				t36[p168] = true
				table.insert(t35, p168)
			end
		end
	end

	for _, player in ipairs(Players:GetPlayers()) do
		v433(player.Character)
	end

	for _, v in ipairs(CollectionService:GetTagged("MannequinCharacter")) do
		if v:IsDescendantOf(workspace) then
			v433(v)
		end
	end

	for _, child in ipairs(workspace:GetChildren()) do
		if child:IsA("Model") then
			if child.Name:find("AIGoalie") then
				v433(child)
			end
		end
	end

	return t35
end

local v440, v441, v442, v443, v444, v445, v446, v447, v448, v449
local v450, v451, v452, t37, v454, v455, v456, v457, v458

do
	local function v459()
		local BallView = v374("BallView")

		if BallView and BallView.getBall then
			local ok, result = pcall(BallView.getBall)

			if ok and typeof(result) == "Instance" and result.Parent then
				return result
			end
		end

		return CollectionService:GetTagged("SoccerBall")[1] or workspace:FindFirstChild("Ball")
	end

	v440 = function()
		local BallView = workspace:FindFirstChild("BallView")

		if BallView and BallView:IsA("BasePart") then
			return BallView
		end

		return v459()
	end
	v441 = function()
		local BallView = v374("BallView")

		if BallView and BallView.getPosition then
			local ok, result = pcall(BallView.getPosition)

			if ok and typeof(result) == "Vector3" then
				return result
			end
		end

		local v467 = v440()

		return v467 and v467.Position or nil
	end
	v442 = function()
		local BallView = v374("BallView")

		if BallView and BallView.freeSim then
			local ok, result = pcall(BallView.freeSim)

			if ok and type(result) == "table" and typeof(result.pos) == "Vector3" and typeof(result.vel) == "Vector3" then
				return result
			end
		end

		return nil
	end
	v443 = function(p169)
		local BallView = v374("BallView")

		if BallView and BallView.groundBallY then
			local ok, result = pcall(BallView.groundBallY, p169)

			if ok then
				if type(result) == "number" then
					return result
				end
			end
		end

		return p169.Y
	end
	v444 = function()
		local v474 = v459()
		local attribute = v474

		attribute = attribute and v474:GetAttribute("Possessor")

		return type(attribute) == "number" and attribute or 0
	end
	v445 = function(p170)
		if p170 == 0 then
			return nil
		end

		for _, v in ipairs(v430()) do
			if v428(v) == p170 then
				return v
			end
		end

		return nil
	end
	v446 = function()
		local BallSide = v374("BallSide")

		if BallSide and BallSide.get then
			local ok, result = pcall(BallSide.get)

			if ok and type(result) == "string" then
				return result
			end
		end

		local v481 = v444()

		if v481 == 0 then
			return "Loose"
		end

		if v481 == v428(v423()) then
			return "Mine"
		end

		local v482 = v445(v481)
		local attribute = v423() and v423():GetAttribute("Team")

		if v482 and attribute and v482:GetAttribute("Team") == attribute then
			return "Team"
		end

		return "Opponent"
	end
	v447 = function(p171)
		return p171 ~= "Mine" and p171 ~= "Opponent" and p171 ~= "Team"
	end

	local function v484(p172)
		if not p172 or p172 == v423() then
			return false
		end

		local attribute = v423() and v423():GetAttribute("Team")

		if attribute and p172:GetAttribute("Team") == attribute then
			return false
		end

		return true
	end

	v448 = function()
		local v486 = v445(v444())

		if v486 and v484(v486) then
			return v486
		end

		return nil
	end
	v449 = function(p173, p174)
		local v487
		local v488

		for _, v in ipairs(v430()) do
			if v484(v) and (p174 or not v427(v)) then
				local v491 = v424(v)

				if v491 then
					local Magnitude = (v422(v491.Position) - v422(p173)).Magnitude

					if not v488 or Magnitude < v488 then
						v487 = v
						v488 = Magnitude
					end
				end
			end
		end

		return v487, v488
	end

	local u493
	local n4 = 0

	local function v495()
		if u493 then
			if os.clock() - n4 < 4 then
				return u493
			end
		end

		local t38 = {}
		local v497, v498, v499 = ipairs(CollectionService:GetTagged("SoccerGoalFrame"))
		local v500 = geniter(v497, v498, v499)
		local v501 = table.pack(v500())
		local v502, v503, v504

		if v501[1] then
			local v505 = v501[3]

			while true do
				if v505:IsA("BasePart") and v505:IsDescendantOf(workspace) then
					table.insert(t38, v505)

					local v506 = table.pack(v500())

					if not v506[1] then
						break
					end

					v505 = v506[3]

					continue
				end

				local v507 = table.pack(v500())

				if not v507[1] then
					break
				end

				v505 = v507[3]
			end

			if #t38 < 2 then
				t38 = {}
				v502, v503, v504 = ipairs(workspace:GetChildren())

				for _, v in v502, v503, v504 do
					if v:IsA("BasePart") then
						if v.Name:match("^Goal_.+_FrameLive$") then
							table.insert(t38, v)
						end
					end
				end
			end
		elseif #t38 < 2 then
			t38 = {}

			local ipairs_ = ipairs

			v502, v503, v504 = ipairs_(workspace:GetChildren())

			for _, v in v502, v503, v504 do
				if v:IsA("BasePart") then
					local Name = v.Name

					if Name:match("^Goal_.+_FrameLive$") then
						table.insert(t38, v)
					end
				end
			end
		end

		if #t38 < 2 then
			return {}
		end

		table.sort(t38, function(p175, p176)
			return p175.Position.X < p176.Position.X
		end)

		local function v514(p177, p178)
			return p177.Position.X - p178 * p177.Size.X / 2 + p178 * (0.21428571428571425 * (p177.Size.Y / 9.1428571428571423))
		end

		local t39 = {
			v514(t38[1], -1),
			v514(t38[#t38], 1)
		}
		local v516 = (t39[1] + t39[2]) / 2
		local t40 = {}
		local v518, v519, v520 = ipairs(t38)

		for _, v in v518, v519, v520 do
			local v523 = v.Position.X < v516 and t39[1] or t39[2]
			local v524 = v.Size.Y / 9.1428571428571423
			local v525 = v.Position.Y - v.Size.Y / 2

			table.insert(t40, {
				x = v523,
				z = v.Position.Z,
				halfWidth = 13.071428571428571 * v524,
				top = v525 + 8.7142857142857135 * v524,
				ground = v525,
				out = v523 < v516 and -1 or 1
			})
		end

		local now = os.clock()

		u493 = t40
		n4 = now

		return t40
	end
	local function v527()
		local v528 = v423()

		if not v528 then
			return nil
		end

		local attribute = v528:GetAttribute("Team")
		local v530 = workspace:GetAttribute("BlueSide") == 1 and 1 or -1

		if attribute == "Blue" then
			return -v530
		end

		if attribute == "Red" then
			return v530
		end

		return nil
	end
	local function v531(p179, p180)
		local v532
		local v533

		for _, v in ipairs(v495()) do
			if p179 == nil or v.out == p179 then
				local Magnitude = (Vector3.new(v.x, 0, v.z) - v422(p180)).Magnitude

				if not v533 or Magnitude < v533 then
					v532 = v
					v533 = Magnitude
				end
			end
		end

		return v532, v533
	end

	v450 = function(p181)
		return v531(v527(), p181)
	end
	v451 = function(p182)
		local v537 = v527()

		return v531(v537 and -v537 or nil, p182)
	end

	local function v538(p183)
		local v539
		local v540

		for _, v in ipairs(v430()) do
			if v ~= v423() and v427(v) then
				local v543 = v424(v)

				if v543 then
					local Magnitude = (v422(v543.Position) - Vector3.new(p183.x, 0, p183.z)).Magnitude

					if Magnitude < 45 and (not v540 or Magnitude < v540) then
						v539 = v543
						v540 = Magnitude
					end
				end
			end
		end

		return v539
	end

	v452 = function(p184, p185)
		local v545, v546 = v450(p184)

		if not v545 or not p185 and t32.AimRange < v546 then
			return nil, nil
		end

		local v547 = v545.halfWidth - math.clamp(v545.halfWidth * 0.16, 1.2, 2.4)
		local v548 = v545.ground + 1.4
		local v549 = math.max(v545.top - 1.6, v548 + 1)
		local v550 = v545.x + v545.out * 1.5

		local function v551(p186, p187)
			return Vector3.new(v550, v548 + (v549 - v548) * p187, v545.z + v545.out * v547 * p186)
		end

		local t41 = {
			["Top Left"] = v551(-1, 1),
			["Top Right"] = v551(1, 1),
			["Bottom Left"] = v551(-1, 0),
			["Bottom Right"] = v551(1, 0),
			Center = v551(0, 0.5),
			Custom = v551(t32.AimWidth / 100, t32.AimHeight / 100)
		}
		local vector3

		if t32.AimSpot and t41[t32.AimSpot] then
			vector3 = t41[t32.AimSpot]
		else
			local v554 = v538(v545)
			local Z = v554 and v554.Position.Z

			Z = Z or p184.Z

			local Y = v554 and v554.Position.Y or v545.ground + 3
			local v557

			for _, v in ipairs({
				"Top Left",
				"Top Right",
				"Bottom Left",
				"Bottom Right"
			}) do
				local v560 = t41[v]
				local v561 = (v560.Z - Z) ^ 2 + ((v560.Y - Y) * 0.8) ^ 2

				if not v557 or v557 < v561 then
					vector3 = v560
					v557 = v561
				end
			end
		end

		if t32.Humanize and vector3 then
			local v562 = Random.new()
			local v563 = v562:NextNumber(-0.22, 0.22) * v547

			vector3 = Vector3.new(vector3.X, math.clamp(vector3.Y + v562:NextNumber(-0.18, 0.18) * (v549 - v548), v548, v549), math.clamp(vector3.Z + v563, v545.z - v547, v545.z + v547))
		end

		return vector3, v545
	end

	local t42 = {
		Laced = true,
		Power = true,
		Finesse = true,
		Trivela = true,
		Volley = true,
		SideVolley = true,
		RunOutside = true,
		Backheel = true,
		Bicycle = true,
		Header = true,
		JumpHeader = true,
		RunningHeader = true,
		DivingHeader = true
	}

	local function v565(p188)
		local speed = p188.speed and p188.speed[2] or 0

		return math.max(speed, p188.shotSpeed and p188.shotSpeed[2] or 0) * 1.08 * (p188.header and 1 or 1.05) * 0.98
	end

	local t43

	t37 = {
		solve = false,
		plan = false
	}

	local function v568(p189)
		local traceback = debug.traceback and debug.traceback() or ""

		if traceback:find("Brains") or traceback:find("AIGoalie") then
			return false
		end

		local v570 = v426()

		if not v570 or typeof(p189.from) ~= "Vector3" then
			return false
		end

		if traceback:find("KickClient") then
			return true
		end

		return (v570.Position - p189.from).Magnitude < 14
	end
	local function v571(p190, p191, p192)
		if not t32.Curve and not (os.clock() < t32.AutoScoreUntil) then
			return 0
		end

		local v572 = v422(p191 - p190)

		if v572.Magnitude < 0.01 then
			return 0
		end

		local v573 = v572.Unit:Cross(Vector3.new(0, 1, 0))
		local CurveDir = t32.CurveDir or "Toward Corner"
		local n5

		if CurveDir == "Left" then
			n5 = 1
		elseif CurveDir == "Right" then
			n5 = -1
		else
			local v576 = (p191 - Vector3.new(p192.x, p191.Y, p192.z)):Dot(v573)

			if math.abs(v576) < 0.5 then
				return 0
			end

			n5 = v576 > 0 and -1 or 1
		end

		local CurveStrength = t32.CurveStrength

		if t32.Humanize then
			CurveStrength *= Random.new():NextNumber(0.75, 1.1)
		end

		return n5 * CurveStrength
	end
	local function v578(p193, p194)
		if t32.Unloaded or type(p193) ~= "table" or type(p193.family) ~= "table" then
			return nil
		end

		local v579 = os.clock() < t32.AutoScoreUntil
		local Aimbot = t32.Aimbot or v579
		local MaxPower = t32.MaxPower or v579
		local Accuracy = t32.Accuracy or v579

		if not Aimbot and not MaxPower and not Accuracy and not t32.Curve then
			return nil
		end

		if not v568(p193) then
			return nil
		end

		local family = p193.family
		local aim = type(p193.aim) == "table" and p193.aim or {}
		local v585 = t42[family.name] == true or aim.kind == "Point" or aim.atGoal == true or os.clock() < t32.ForceShotUntil

		if Accuracy then
			p193.errorScale = 0
		end

		if MaxPower and v585 then
			p193.charge = 1
		end

		if Aimbot and (v585 or t32.AimMode == "Every Kick") then
			local v586, v587 = v452(p193.from, v579)
			local v588 = v376()

			if v586 and v587 and v588 then
				local v589 = (v579 and 100 or t32.ShotPower) / 100

				if t32.Humanize then
					v589 = math.min(v589, Random.new():NextNumber(0.88, 0.96))
				end

				local v590 = MaxPower and v565(family) * v589

				if not v590 then
					v590 = v588.Strike.speedFor(family, math.clamp(p193.charge or 1, 0, 1), p193.exact)
				end

				local v591 = math.clamp((family.back or 0) * (math.clamp(p193.charge or 1, 0, 1) * 0.55 + 0.45), -60, 60)
				local v592 = v571(p193.from, v586, v587)
				local v593 = math.sqrt(math.max(5476 - v591 ^ 2, 0))
				local v594 = math.clamp(v592, -v593, v593)
				local P = p193.P or v588.Flight.params(v459())
				local groundY = p193.groundY or v443(p193.from)
				local v597 = math.max((family.launch and family.launch[2] or 0.2) * 2.2, 0.52359877559829882)

				for _, v in ipairs({
					v594,
					0
				}) do
					local ok, result, result2, result3, result4 = pcall(v588.Flight.solve, p193.from, v586, v590, v, v591, P, groundY, v597, family.minLaunch)

					if not ok or typeof(result) ~= "Vector3" or typeof(result2) ~= "Vector3" or type(result4) ~= "number" or not (result4 < 2.5) then
						if v == 0 then
							break
						end

						continue
					end

					t43 = {
						vel = result,
						at = os.clock()
					}

					return {
						vel = result,
						spin = result2,
						speed = result.Magnitude,
						launch = math.asin(math.clamp(result.Unit.Y, -1, 1)),
						contact = Vector2.new(0, 0),
						bootSpeed = result.Magnitude / (family.ratio or 1),
						flightTime = result3,
						miss = result4
					}
				end

				local v605 = v422(v586 - p193.from)
				local aim2 = {
					kind = "Point"
				}

				aim2.dir = v605.Magnitude > 0.001 and v605.Unit or aim.dir or Vector3.new(0, 0, -1)
				aim2.point = v586
				p193.aim = aim2
				p193.straight = true
				p193.maxLaunch = nil

				local ok, result = pcall(p194, p193)

				if ok and type(result) == "table" then
					t43 = {
						vel = result.vel,
						at = os.clock()
					}

					return result
				end
			end
		elseif t32.Curve and v585 then
			local v609, v610 = v450(p193.from)
			local v611 = v422(typeof(aim.dir) == "Vector3" and aim.dir or Vector3.new(0, 0, -1))

			if v609 and v611.Magnitude > 0.001 then
				local v612 = p193.from + v611.Unit * v610

				p193.curve = (p193.curve or 0) + v571(p193.from, Vector3.new(v612.X, p193.from.Y, v612.Z), v609)
			end
		end

		return nil
	end

	v454 = function()
		if t37.solve then
			return true
		end

		local v613 = v376()

		if v613 then
			if type(v613.Strike.solve) == "function" then
				if type(hookfunction) == "function" then
					local u614

					t37.solve = pcall(function()
						u614 = hookfunction(v613.Strike.solve, function(...)
							local ok, result = pcall(v578, ..., u614)

							if ok and result ~= nil then
								return result
							end

							return u614(...)
						end)
					end) and u614 ~= nil

					if type(hookmetamethod) == "function" and type(getnamecallmethod) == "function" and not t37.plan then
						local u617

						pcall(function()
							u617 = hookmetamethod(game, "__namecall", function(p195, ...)
								if not t32.Unloaded and t43 and getnamecallmethod() == "FireServer" and typeof(p195) == "Instance" and p195.Name == "RE/KickPlan" then
									local v618 = ...

									if type(v618) == "table" and typeof(v618.vel) == "Vector3" then
										if v618.vel == t43.vel then
											local v619 = v422(v618.vel)

											if v619.Magnitude > 0.01 then
												v618.dir = v619.Unit
											end

											if t32.MaxPower or os.clock() < t32.AutoScoreUntil then
												v618.power = 1
											end
										end
									end
								end

								return u617(p195, ...)
							end)
						end)
						t37.plan = u617 ~= nil
					end

					return t37.solve
				end
			end
		end

		return false
	end

	local function v620(p196, p197)
		local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
		local v622 = PlayerScripts and PlayerScripts:FindFirstChild(p196)
		local v623 = v622 and v622:FindFirstChild(p197)

		if v623 and v623:IsA("InputAction") then
			return v623
		end

		return nil
	end

	v455 = function(p198, p199, p200, p201)
		local v624 = p201 or 0.06
		local v625 = v620(p198, p199)

		if v625 and pcall(function()
			v625:Fire(true)
		end) then
			task.delay(v624, function()
				pcall(function()
					v625:Fire(false)
				end)
			end)

			return true
		end

		if p200 then
			pcall(function()
				VirtualInputManager:SendKeyEvent(true, p200, false, game)
			end)
			task.delay(v624, function()
				pcall(function()
					VirtualInputManager:SendKeyEvent(false, p200, false, game)
				end)
			end)

			return true
		end

		local ViewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(800, 600)
		local v627 = ViewportSize.X * 0.5
		local v628 = ViewportSize.Y * 0.82

		pcall(function()
			VirtualInputManager:SendMouseButtonEvent(v627, v628, 0, true, game, 0)
		end)
		task.delay(v624, function()
			pcall(function()
				VirtualInputManager:SendMouseButtonEvent(v627, v628, 0, false, game, 0)
			end)
		end)

		return true
	end
	v456 = function(p202, p203)
		local v629 = v426()

		if not v629 then
			return false
		end

		local cFrame

		if p203 then
			if v422(p203 - p202).Magnitude > 0.01 then
				cFrame = CFrame.lookAt(p202, Vector3.new(p203.X, p202.Y, p203.Z))
			else
				cFrame = CFrame.new(p202) * (v629.CFrame - v629.CFrame.Position)
			end
		else
			cFrame = CFrame.new(p202) * (v629.CFrame - v629.CFrame.Position)
			v629.AssemblyLinearVelocity = Vector3.zero
			v629.CFrame = cFrame

			return true
		end

		v629.AssemblyLinearVelocity = Vector3.zero
		v629.CFrame = cFrame

		return true
	end
	v457 = function(p204)
		local v631 = v426()
		local v632 = v441()

		if not v631 or not v632 then
			return false
		end

		local v633 = v450(v632)
		local v634

		if v633 then
			v634 = v422(Vector3.new(v633.x, 0, v633.z) - v632)
		else
			v634 = v422(v632 - v631.Position)
		end

		local Unit = v634.Magnitude > 0.01 and v634.Unit or Vector3.new(0, 0, -1)
		local v636 = v632 - Unit * (p204 or 2.2)
		local vector3 = Vector3.new(v636.X, v631.Position.Y, v636.Z)

		return v456(vector3, vector3 + Unit)
	end
	v458 = function(p205)
		local v638 = v442()
		local v639 = v376()

		if v638 then
			if v639 then
				local ok, result = pcall(v639.Flight.simulate, v638.pos, v638.vel, v638.spin or Vector3.zero, 0, v639.Flight.params(v459()), v443(v638.pos), p205)

				if ok and type(result) == "table" and type(result.pos) == "table" then
					return result, v638
				end

				return nil
			end
		end

		return nil
	end
end

local function v642(p206)
	if not p206 then
		return nil
	end

	local v643 = v442()

	if not v643 or v643.vel.X * p206.out <= 3 or v643.vel.Magnitude < t32.MinShotSpeed then
		return nil
	end

	local v644 = v458(2.5)

	if not v644 then
		return nil
	end

	local v645
	local n6 = 2
	local v647 = v644.n or #v644.pos

	for i = n6, v647 do
		local v649 = v644.pos[i]

		if v649 then
			local v650 = (v649.X - p206.x) * p206.out

			if not v645 and v650 >= -6 then
				v645 = v649
			end

			if not (v650 >= 0) then
				continue
			end

			if math.abs(v649.Z - p206.z) <= p206.halfWidth + 2.5 and v649.Y <= p206.top + 1.5 then
				return v649, (i - 1) / 120, v645 or v649
			end

			return nil
		end
	end

	return nil
end
local function v651()
	local MannequinClient = v374("MannequinClient")
	local v653 = v423()

	if not MannequinClient or not MannequinClient.getAnimator or not v653 then
		return nil
	end

	local ok, result = pcall(MannequinClient.getAnimator, v653)

	if not ok or type(result) ~= "table" or type(result.getBody) ~= "function" then
		return nil
	end

	local ok2, result2 = pcall(result.getBody, result)

	if ok2 and type(result2) == "table" then
		return result2
	end

	return nil
end

local t44 = {
	Fall = true,
	GetUp = true,
	KickFall = true,
	FrontFall = true
}
local v659

do
	local u660
	local u661 = false

	local function v662()
		if u661 then
			return
		end

		u661 = true
		task.delay(0.75, function()
			u661 = false

			if not t32.Unloaded then
				v384("MannequinRecovered")
			end
		end)
	end

	v659 = function(p207)
		local v663 = p207 and v651() or nil

		if u660 and u660 ~= v663 then
			u660.fall = nil
			u660.knock = nil
			u660.kickFall = nil
			u660._frontFall = nil
			u660 = nil
		end

		if p207 and v663 and u660 ~= v663 then
			v663.fall = function()
				v662()
			end
			v663.knock = function()
				v662()
			end
			v663.kickFall = function()
				return false
			end
			v663._frontFall = function()
				return false
			end
			u660 = v663
		end
	end
end

local function v664(p208)
	if not p208 or not p208.active or not t44[p208.mode] then
		return false
	end

	local v665 = v426()

	if v665 then
		local LookVector = v665.CFrame.LookVector

		if v422(LookVector).Magnitude > 0.01 then
			p208.yaw = math.atan2(-LookVector.X, -LookVector.Z)
		end
	end

	p208.reseatPending = true

	return pcall(p208.reseat, p208)
end
local function v667(p209)
	local v668 = v377()

	if not v668 then
		return
	end

	if not p209 then
		v381("speed")

		return
	end

	local Speed = v668.Speed
	local v670 = t32.Jog / (v379("speed", Speed, "Jog") or 19)
	local v671 = t32.Sprint / (v379("speed", Speed, "Sprint") or 31)

	for k in pairs(Speed) do
		if type(v379("speed", Speed, k)) == "number" then
			if not tostring(k):find("Grip") and k ~= "Walk" then
				if tostring(k):find("Sprint") then
					v382("speed", Speed, k, v671)
				else
					v382("speed", Speed, k, v670)
				end
			end
		end
	end
end

local v673

do
	local u674 = false

	v673 = function(p210)
		local MannequinClient = v374("MannequinClient")

		if not MannequinClient then
			return
		end

		if p210 then
			if u674 == false then
				u674 = {
					fn = MannequinClient.keepSprint
				}
			end

			MannequinClient.keepSprint = function()
				return true
			end
		elseif u674 then
			MannequinClient.keepSprint = u674.fn
			u674 = false
		end
	end
end

local function v676(p211)
	local v677 = v378()

	if not v677 then
		return
	end

	if not p211 then
		v381("reach")

		return
	end

	local Reach = t32.Reach
	local Pickup = v677.Pickup

	v380("reach", Pickup, "FootReach", v379("reach", Pickup, "FootReach") + Reach)
	v380("reach", Pickup, "BodyReach", v379("reach", Pickup, "BodyReach") + Reach)
	v380("reach", Pickup, "CushionReach", v379("reach", Pickup, "CushionReach") + Reach)
	v380("reach", Pickup, "MaxHeight", v379("reach", Pickup, "MaxHeight") + Reach * 0.5)

	if type(v677.Reach) == "table" then
		v380("reach", v677.Reach, "Far", v379("reach", v677.Reach, "Far") + Reach)
		v380("reach", v677.Reach, "ChestReach", v379("reach", v677.Reach, "ChestReach") + Reach * 0.5)
	end
end
local function v680(p212)
	local v681 = v378()

	if not v681 then
		return
	end

	if not p212 then
		v381("stick")

		return
	end

	if type(v681.Glue) == "table" and type(v681.Glue.Reach) == "table" then
		for _, v in ipairs({
			"Ahead",
			"Back",
			"Side"
		}) do
			v382("stick", v681.Glue.Reach, v, 2)
		end
	end

	if type(v681.Release) == "table" then
		v382("stick", v681.Release, "LostDistance", 2.2)
		v382("stick", v681.Release, "LostTime", 2.5)
	end

	if type(v681.Touch) == "table" then
		v382("stick", v681.Touch, "KeepReach", 1.8)
		v382("stick", v681.Touch, "LastReach", 1.6)
	end
end
local function v684(p213)
	local v685 = v378()

	if not v685 then
		return
	end

	if not p213 then
		v381("dribblecd")

		return
	end

	for _, v in ipairs({
		"KickLock",
		"LostLock",
		"RetryAfter"
	}) do
		v380("dribblecd", v685.Pickup, v, 0.05)
	end
end
local function v688(p214)
	local v689 = v378()

	if not v689 then
		return
	end

	if not p214 then
		v381("slowdown")

		return
	end

	if type(v689.Move) == "table" then
		v380("slowdown", v689.Move, "SpeedFactor", 1)
		v380("slowdown", v689.Move, "TurnSlow", 1)
	end

	if type(v689.BallTurn) == "table" and type(v689.Turn) == "table" then
		for k, v in pairs(v689.Turn) do
			if type(v) == "number" then
				v380("slowdown", v689.BallTurn, k, v)
			end
		end

		v380("slowdown", v689.BallTurn, "Slow", 1)
	end
end
local function v692(p215)
	local v693 = v378()

	if not p215 then
		v381("turn")

		return
	end

	if v693 and type(v693.Turn) == "table" then
		v382("turn", v693.Turn, "Grip", t32.Turn)
		v382("turn", v693.Turn, "MaxRate", t32.Turn)
	end

	local v694 = v377()

	if v694 then
		v382("turn", v694, "TurnAccel", t32.Turn)
	end
end
local function v695(p216)
	local v696 = v377()

	if not v696 or type(v696.Slide) ~= "table" then
		return
	end

	if not p216 then
		v381("slidecd")

		return
	end

	v380("slidecd", v696.Slide, "Cooldown", 0.3)
	LocalPlayer:SetAttribute("SlideReadyAt", 0)
end
local function v697(p217)
	local v698 = v377()

	if not v698 or type(v698.Slide) ~= "table" then
		return
	end

	if not p217 then
		v381("slideboost")

		return
	end

	v382("slideboost", v698.Slide, "Boost", t32.SlideBoost)
	v382("slideboost", v698.Slide, "MinSpeed", t32.SlideBoost)
	v382("slideboost", v698.Slide, "MaxSpeed", t32.SlideBoost)
	v382("slideboost", v698.Slide, "Decel", 1 / t32.SlideBoost)
end
local function v699(p218)
	if not p218 then
		v381("dive")

		return
	end

	local v700 = v377()

	if v700 and type(v700.Dive) == "table" then
		for _, v in ipairs({
			"Speed",
			"SpeedPower",
			"Lift",
			"LiftPower"
		}) do
			v382("dive", v700.Dive, v, t32.DiveBoost)
		end
	end

	local KeeperDives = v375("KeeperDives")

	if type(KeeperDives) == "table" and type(KeeperDives.Tuning) == "table" then
		v382("dive", KeeperDives.Tuning, "CarryMax", t32.DiveBoost)
		v382("dive", KeeperDives.Tuning, "Force", t32.DiveBoost)
	end
end
local function v704(p219)
	if not p219 then
		v381("catch")

		return
	end

	local KeeperHands = v375("KeeperHands")

	if type(KeeperHands) == "table" then
		v380("catch", KeeperHands, "CATCH_EASY", 400)
		v380("catch", KeeperHands, "CATCH_SPEED", 500)
	end
end
local function v706(p220)
	if not p220 then
		v381("catchreach")

		return
	end

	local CatchReach = t32.CatchReach
	local KeeperHands = v375("KeeperHands")

	if type(KeeperHands) == "table" then
		v382("catchreach", KeeperHands, "GATHER_REACH", CatchReach)
		v382("catchreach", KeeperHands, "GATHER_HIGH", math.sqrt(CatchReach))
		v382("catchreach", KeeperHands, "SMOTHER_REACH", CatchReach)
		v382("catchreach", KeeperHands, "MEET_SLACK", CatchReach * 2)
	end

	local KeeperDives = v375("KeeperDives")

	if type(KeeperDives) == "table" and type(KeeperDives.Tuning) == "table" then
		v382("catchreach", KeeperDives.Tuning, "CatchRadius", CatchReach)
	end
end
local function v710(p221)
	if not p221 then
		v381("getup")

		return
	end

	local v711 = v377()
	local GetUpRate = t32.GetUpRate

	if v711 then
		if type(v711.Fall) == "table" then
			v382("getup", v711.Fall, "MinDownTime", 1 / GetUpRate)
			v382("getup", v711.Fall, "MaxDownTime", 1 / GetUpRate)
			v382("getup", v711.Fall, "HoldTime", 1 / GetUpRate)
		end

		if type(v711.GetUp) == "table" then
			for _, v in ipairs({
				"GatherTime",
				"PushTime",
				"RiseTime",
				"StandTime",
				"MaxTime"
			}) do
				v382("getup", v711.GetUp, v, 1 / GetUpRate)
			end
		end
	end

	local KeeperDives = v375("KeeperDives")

	if type(KeeperDives) == "table" and type(KeeperDives.Tuning) == "table" then
		v382("getup", KeeperDives.Tuning, "MinDown", 1 / GetUpRate)
		v382("getup", KeeperDives.Tuning, "MaxDown", 1 / GetUpRate)
	end
end

local v716

do
	local t45 = {}

	v716 = function(p222)
		if p222 then
			for _, descendant in ipairs(workspace:GetDescendants()) do
				if descendant:IsA("BasePart") then
					if not descendant.Name:find("Net") then
						if not descendant.Name:match("^Goal_.+_Frame") then
							continue
						end
					end

					if descendant.CanCollide and not t45[descendant] then
						t45[descendant] = true
						descendant.CanCollide = false
					end
				end
			end
		else
			for k in pairs(t45) do
				if k.Parent then
					k.CanCollide = true
				end
			end

			table.clear(t45)
		end
	end
end

local t46 = {}

local function v722(p223)
	if p223 then
		for _, v in ipairs({
			"RoundSystemWalls",
			"PlayerBlockers"
		}) do
			local v725 = workspace:FindFirstChild(v)

			if v725 then
				for _, descendant in ipairs(v725:GetDescendants()) do
					if descendant:IsA("BasePart") and descendant.CanCollide and not t46[descendant] then
						t46[descendant] = true
						descendant.CanCollide = false
					end
				end
			end
		end
	else
		for k in pairs(t46) do
			if k.Parent then
				k.CanCollide = true
			end
		end

		table.clear(t46)
	end
end

local t47 = {
	"Rainbow Flick",
	"Elastico",
	"Step Over",
	"Roulette",
	"La Croqueta",
	"Ronaldo Chop",
	"Cruyff Turn",
	"Knock-On"
}
local v730

do
	local t48 = {
		["Rainbow Flick"] = {
			Left = "MM",
			Right = "MM"
		},
		Elastico = {
			Left = "RM",
			Right = "LM"
		},
		["Step Over"] = {
			Left = "ML",
			Right = "MR"
		},
		Roulette = {
			Left = "RML",
			Right = "LMR"
		},
		["La Croqueta"] = {
			Left = "LL",
			Right = "RR"
		},
		["Ronaldo Chop"] = {
			Left = "L",
			Right = "R"
		},
		["Cruyff Turn"] = {
			Left = "M",
			Right = "M"
		}
	}

	local function v732(p224, p225)
		if p224 == "Rainbow Flick" then
			return {
				kind = "Rainbow",
				dir = "Up"
			}
		end

		if p224 == "Elastico" then
			return {
				kind = "Elastico",
				dir = p225
			}
		end

		if p224 == "Step Over" then
			return {
				kind = "Roll",
				dir = p225,
				half = "Top"
			}
		end

		if p224 == "Roulette" then
			return {
				kind = "Roll",
				dir = p225,
				half = "Bottom"
			}
		end

		if p224 == "La Croqueta" then
			return {
				kind = "Hold",
				dir = p225
			}
		end

		if p224 == "Ronaldo Chop" then
			return {
				kind = "Flick",
				dir = p225
			}
		end

		if p224 == "Cruyff Turn" then
			return {
				kind = "Flick",
				dir = "Down"
			}
		end

		if p224 == "Knock-On" then
			return {
				kind = "Flick",
				dir = "Up"
			}
		end

		return nil
	end

	v730 = function(p226, p227)
		local v733 = p227 or math.random() < 0.5 and "Left" or "Right"
		local SkillMoves = v374("SkillMoves", "Playback")
		local v735 = v732(p226, v733)

		if SkillMoves and SkillMoves.request and v735 then
			local v736 = v426()
			local ok, result = pcall(SkillMoves.request, v735, v736 and v422(v736.AssemblyLinearVelocity).Magnitude or nil)
			local v739 = ok and result ~= nil

			return v739
		end

		local v740 = t48[p226] and t48[p226][v733]

		if not v740 then
			return false
		end

		local t49 = {
			L = "SkillLeft",
			M = "SkillMiddle",
			R = "SkillRight"
		}
		local t50 = {
			L = Enum.KeyCode.Z,
			M = Enum.KeyCode.X,
			R = Enum.KeyCode.C
		}

		task.spawn(function()
			for i = 1, #v740 do
				local v744 = v740:sub(i, i)

				v455("SkillKeys", t49[v744], t50[v744], 0.03)
				task.wait(0.07)
			end
		end)

		return true
	end
end

local Folder = Instance.new("Folder")

Folder.Name = "NeoxRagdollSoccer"
Folder.Parent = workspace.CurrentCamera or workspace

local Highlight
local BillboardGui
local TextLabel
local t51 = {}

local function v750()
	if Highlight then
		Highlight:Destroy()
		Highlight = nil
	end
end
local function v751()
	if BillboardGui then
		BillboardGui:Destroy()
		BillboardGui = nil
		TextLabel = nil
	end
end
local function v752()
	for _, v in ipairs(t51) do
		v.Transparency = 1
	end
end
local function v755()
	for _, v in ipairs(t51) do
		v:Destroy()
	end

	table.clear(t51)
end

local t52 = {}

local function v759(p228)
	local attribute = p228:GetAttribute("Team")

	if attribute == "Blue" then
		return Color3.fromRGB(70, 150, 255)
	end

	if attribute == "Red" then
		return Color3.fromRGB(255, 75, 75)
	end

	return Color3.fromRGB(235, 235, 235)
end
local function v761()
	for k, v in pairs(t52) do
		if v.hl then
			v.hl:Destroy()
		end

		if v.bb then
			v.bb:Destroy()
		end

		t52[k] = nil
	end
end
local function v764(p229, p230, p231)
	v380(p229, Lighting, p230, p231)
end

local t53 = {}

local function v766(p232, p233)
	local instance = t53[p233]

	if not instance or not instance.Parent then
		instance = Instance.new(p232)
		instance.Name = p233
		instance.Parent = Lighting
		t53[p233] = instance
	end

	return instance
end
local function v768(p234)
	if t53[p234] then
		t53[p234]:Destroy()
		t53[p234] = nil
	end
end

local t54 = {}

local function v770(p235)
	if p235 then
		v764("fog", "FogEnd", 1000000)
		v764("fog", "FogStart", 1000000)

		for _, child in ipairs(Lighting:GetChildren()) do
			if child:IsA("Atmosphere") and not t54[child] then
				t54[child] = child.Density
				child.Density = 0
			end
		end
	else
		v381("fog")

		for k, v in pairs(t54) do
			if k.Parent then
				k.Density = v
			end
		end

		table.clear(t54)
	end
end

local v775, v776

do
	local t55 = {}

	v775 = function(p236)
		local function v778(p237, p238, p239)
			if t55[p237] == nil then
				t55[p237] = {}
			end

			if t55[p237][p238] == nil then
				local ok, result = pcall(function()
					return p237[p238]
				end)

				if ok then
					t55[p237][p238] = result
				end
			end

			pcall(function()
				p237[p238] = p239
			end)
		end

		v778(Lighting, "GlobalShadows", false)

		for _, child in ipairs(Lighting:GetChildren()) do
			if child:IsA("PostEffect") then
				v778(child, "Enabled", false)
			end
		end

		if p236 == "Balanced" then
			return
		end

		for _, descendant in ipairs(workspace:GetDescendants()) do
			if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Smoke") or descendant:IsA("Fire") or descendant:IsA("Sparkles") then
				v778(descendant, "Enabled", false)
			elseif descendant:IsA("BasePart") and not descendant:IsDescendantOf(Folder) then
				v778(descendant, "CastShadow", false)

				if p236 == "Maximum" then
					v778(descendant, "Material", Enum.Material.SmoothPlastic)
					v778(descendant, "Reflectance", 0)
				end
			elseif p236 == "Maximum" and (descendant:IsA("Decal") or descendant:IsA("Texture")) then
				if not descendant:IsDescendantOf(LocalPlayer.Character or Folder) then
					v778(descendant, "Transparency", 1)
				end
			end
		end

		if p236 == "Maximum" then
			for _, v in ipairs({
				"StandFans",
				"StadiumBackground"
			}) do
				local v787 = workspace:FindFirstChild(v)

				if v787 then
					for _, descendant in ipairs(v787:GetDescendants()) do
						if descendant:IsA("BasePart") then
							v778(descendant, "LocalTransparencyModifier", 1)
						end
					end
				end
			end

			pcall(function()
				settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			end)
		end
	end
	v776 = function()
		for k, v in pairs(t55) do
			for k2, v2 in pairs(v) do
				pcall(function()
					k[k2] = v2
				end)
			end
		end

		table.clear(t55)
	end
end

local obj = setmetatable({}, {
	__mode = "k"
})

local function v795(p240)
	local t56 = {
		LocalPlayer.DisplayName,
		LocalPlayer.Name
	}
	local t57 = { LocalPlayer:FindFirstChild("PlayerGui") }

	for _, v in ipairs(v430()) do
		table.insert(t57, v)
	end

	for _, v in ipairs(t57) do
		if v then
			for _, descendant in ipairs(v:GetDescendants()) do
				if descendant:IsA("TextLabel") or descendant:IsA("TextButton") then
					if p240 and t32.SpoofName ~= "" then
						local Text = descendant.Text
						local v805 = Text

						for _, v2 in ipairs(t56) do
							if v2 ~= "" then
								local gsub = v805.gsub
								local v809 = v2:gsub("%p", "%%%0")
								local v810 = t32.SpoofName:gsub("%%", "%%%%")

								v805 = gsub(v805, v809, v810)
							end
						end

						if v805 ~= Text then
							if not obj[descendant] then
								obj[descendant] = Text
							end

							descendant.Text = v805
						end
					elseif not p240 and obj[descendant] then
						descendant.Text = obj[descendant]
						obj[descendant] = nil
					end
				end
			end
		end
	end
end

do
	local t58 = {}

	local function v812(p241, p242, p243)
		if not p241 then
			return
		end

		t58[p241] = t58[p241] or {}

		if t58[p241][p242] == nil then
			t58[p241][p242] = {
				v = p241:GetAttribute(p242)
			}
		end

		p241:SetAttribute(p242, p243)
	end
	local function v813(p244)
		for k, v in pairs(t58) do
			if v[p244] then
				pcall(function()
					k:SetAttribute(p244, v[p244].v)
				end)
				v[p244] = nil
			end
		end
	end

	local u816 = false

	local function v817(p245)
		local Shop = v374("Shop")

		if not Shop or type(Shop.owns) ~= "function" and u816 == false then
			return
		end

		if p245 then
			if u816 == false then
				u816 = {
					fn = Shop.owns
				}
			end

			Shop.owns = function()
				return true
			end

			if Shop.changed and Shop.changed.Fire then
				pcall(Shop.changed.Fire, Shop.changed)
			end
		elseif u816 then
			Shop.owns = u816.fn
			u816 = false
		end
	end
	local function v819()
		local attribute = LocalPlayer:GetAttribute("Quests")

		if type(attribute) ~= "string" then
			return nil
		end

		local ok, result = pcall(HttpService.JSONDecode, HttpService, attribute)

		if ok and type(result) == "table" and type(result.list) == "table" then
			return result.list
		end

		return nil
	end
	local function v823()
		local v824 = v819()

		if not v824 then
			return 0
		end

		local n7 = 0

		for k, v in pairs(v824) do
			if type(v) == "table" and not v.claimed then
				local v828 = tonumber(v.n) or 0

				if (tonumber(v.goal) or 1) <= v828 then
					local QuestClaim, v830 = v385("QuestClaim", k, v.id)

					if QuestClaim and type(v830) == "table" and v830.ok then
						n7 += 1
					end

					task.wait(0.4)
				end
			end
		end

		return n7
	end
	local function v831(p246)
		local v832 = string.upper(tostring(p246 or "")):gsub("%s+", "")

		if v832 == "" then
			return
		end

		local CodesRedeem, v834 = v385("CodesRedeem", v832)

		if CodesRedeem and type(v834) == "table" and v834.ok then
			v421("Codes", v832 .. " redeemed", "Success")
		else
			local v835 = CodesRedeem and type(v834) == "table"

			if v835 then
				v835 = tostring(v834.reason or "failed")
			end

			v421("Codes", v832 .. ": " .. (v835 or "failed"), "Warning")
		end
	end
	local function v836()
		local t59 = {
			Blue = 0,
			Red = 0
		}

		for _, player in ipairs(Players:GetPlayers()) do
			local Character = player.Character
			local attribute = Character and Character:GetAttribute("Team")

			if attribute and t59[attribute] then
				t59[attribute] += 1
			end
		end

		return t59
	end
	local function v842()
		local Team = t32.Team

		if Team ~= "Blue" and Team ~= "Red" then
			local v844 = v836()

			Team = v844.Blue <= v844.Red and "Blue" or "Red"
		end

		return v384("LobbyChooseTeam", Team, t32.JoinKeeper and "Keeper" or nil)
	end
	local function v845()
		local Emotes = v375("Emotes")

		if type(Emotes) == "table" and type(Emotes.LIST) == "table" then
			return table.clone(Emotes.LIST)
		end

		return {
			"Siuuu",
			"SkyPoint",
			"Yoga",
			"Meditate",
			"Knockout",
			"TheWave",
			"Cold",
			"Photo",
			"FistPump",
			"Swagger",
			"DefaultDance",
			"RideThePony",
			"Floss",
			"Sleep",
			"Shrug",
			"StirThePot",
			"Silencer",
			"Dab",
			"ChaCha",
			"Worm",
			"Sniper",
			"HeelClick",
			"AirGuitar"
		}
	end
	local function v847(p247)
		if not p247 then
			v421("Emotes", "Pick an emote first", "Warning")

			return
		end

		local Emotes = v374("Emotes", "Playback")

		if not Emotes or not Emotes.playOwn then
			v421("Emotes", "Emote system not found", "Warning")

			return
		end

		local ok, result = pcall(Emotes.playOwn, p247)

		if ok and result then
			return
		end

		local value = Emotes.refuse and select(2, pcall(Emotes.refuse, p247)) or nil

		v421("Emotes", "Can't play now" .. (type(value) == "string" and ": " .. value or ""), "Warning")
	end

	local t60 = {
		alive = true
	}
	local t61 = {}
	local t62 = {}

	local function v855(p248, p249)
		local connection = p248:Connect(p249)

		table.insert(t61, connection)

		return connection
	end
	local function v857(p250, p251, p252)
		if t62[p250] then
			return
		end

		local t63 = {}

		t62[p250] = t63
		task.spawn(function()
			while t60.alive and t62[p250] == t63 do
				local ok, result = pcall(p252)

				if not ok then
					warn("[NEOX HUB] " .. p250 .. ": " .. tostring(result))
				end

				if t62[p250] ~= t63 then
					break
				end

				local v861 = type(p251) == "function" and p251() or p251

				if v861 and v861 > 0 then
					task.wait(v861)
				else
					task.wait()
				end
			end
		end)
	end
	local function v862(p253)
		t62[p253] = nil
	end
	local function v863(p254, p255, p256, p257, p258, p259)
		local _

		return p254:AddToggle(p255, {
			Text = p256,
			Callback = function(p260)
				if p260 then
					v857(p255, p257, p258)
				else
					v862(p255)
				end

				if p259 then
					p259(p260)
				end
			end
		})
	end
	local function v867(p261)
		local t64 = {}

		if type(p261) == "table" then
			for k, v in pairs(p261) do
				if v == true then
					table.insert(t64, k)
				elseif type(k) == "number" then
					table.insert(t64, v)
				end
			end
		end

		return t64
	end
	local function v871(p262, p263, p264)
		task.spawn(function()
			local v872

			while t60.alive do
				local ok, result = pcall(p263)

				if ok and type(result) == "string" and result ~= v872 then
					v872 = result
					pcall(function()
						p262:SetText(result)
					end)
				end

				task.wait(p264 or 0.5)
			end
		end)
	end
	local function v875(p265)
		local v876 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p265)
		local ok, result = pcall(function()
			return game:HttpGet(v876)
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
	local function v881(p266)
		pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, p266, LocalPlayer)
		end)
	end
	local function v882(p267)
		local t65 = {}
		local v884 = v875
		local v885 = p267 and "Asc" or "Desc"

		for _, v in ipairs(v884(v885)) do
			if v.id ~= game.JobId then
				if (v.playing or 0) < (v.maxPlayers or 0) then
					if p267 then
						if not ((v.playing or 0) > 0) then
							continue
						end
					end

					table.insert(t65, v)
				end
			end
		end

		if #t65 == 0 then
			return false
		end

		v881(p267 and t65[1].id or t65[math.random(1, #t65)].id)

		return true
	end
	local function v888()
		if #Players:GetPlayers() <= 1 then
			pcall(function()
				TeleportService:Teleport(game.PlaceId, LocalPlayer)
			end)
		else
			v881(game.JobId)
		end
	end
	local function v889()
		return type(setfpscap) == "function" and setfpscap or syn and type(syn.setfpscap) == "function" and syn.setfpscap or nil
	end
	local function v890()
		t60.alive = false
		t32.Unloaded = true
		table.clear(t62)

		for k in pairs(t33) do
			v381(k)
		end

		v673(false)
		v659(false)
		v716(false)
		v722(false)
		v817(false)
		v770(false)
		v776()
		v795(false)

		for k in pairs(t53) do
			v768(k)
		end

		for _, v in ipairs({
			"Coins",
			"Ping",
			"MatchGoals"
		}) do
			v813(v)
		end

		v750()
		v751()
		v755()
		v761()

		for _, v in ipairs(t61) do
			pcall(function()
				v:Disconnect()
			end)
		end

		table.clear(t61)
		pcall(function()
			Folder:Destroy()
		end)
	end
	local function v897(p268, p269, p270)
		local v898 = NX.card(p268, p269)
		local ok, result = pcall(p270, v898)

		if not ok then
			warn("[NEOX HUB] " .. p268 .. "/" .. p269 .. ": " .. tostring(result))
			pcall(function()
				v898:AddParagraph({
					Title = "This section hit an error",
					Content = tostring(result)
				})
			end)
		end
	end
	local function v901()
		if v454() then
			return true
		end

		v421("Shooting", "Your executor can't hook functions, shooting mods are off")

		return false
	end

	local t66 = {
		lastShot = 0,
		lastTrick = 0,
		lastSteal = 0,
		lastPoke = 0,
		lastSlide = 0,
		lastBlock = 0,
		lastDive = 0,
		accelSet = nil,
		turnSet = nil,
		controlConn = nil,
		switchConn = nil,
		replayConn = nil,
		idleConn = nil,
		fpsOn = false
	}

	local function v903(p271, p272)
		t66.lastShot = os.clock()
		t32.ForceShotUntil = os.clock() + 1.5

		local GameCamera = v374("GameCamera")
		local vector3 = v452(p271.Position, true) or Vector3.new(p272.x, p272.ground + 3, p272.z)

		if GameCamera and GameCamera.face then
			pcall(GameCamera.face, vector3)
			task.wait(0.08)
		end

		v455("Kick", "KickStrike", nil, t32.AutoShootHold)
	end
	local function v906()
		local attribute = LocalPlayer:GetAttribute("PokeReadyAt")

		return type(attribute) ~= "number" or workspace:GetServerTimeNow() >= attribute
	end
	local function v908()
		local v909 = v423()
		local ControllerManager = v909 and v909:FindFirstChild("ControllerManager")

		if not ControllerManager then
			return
		end

		local GroundController = ControllerManager:FindFirstChild("GroundController")

		if t32.AccelOn and GroundController and GroundController.AccelerationTime ~= t66.accelSet then
			t66.accelSet = GroundController.AccelerationTime / t32.Accel
			GroundController.AccelerationTime = t66.accelSet
			GroundController.DecelerationTime /= t32.Accel
		end

		if t32.TurnOn and ControllerManager.BaseTurnSpeed ~= t66.turnSet then
			t66.turnSet = ControllerManager.BaseTurnSpeed * t32.Turn
			ControllerManager.BaseTurnSpeed = t66.turnSet
		end
	end
	local function v912()
		local AccelOn = t32.AccelOn or t32.TurnOn

		if AccelOn and not t66.controlConn then
			t66.controlConn = v855(RunService.PreSimulation, v908)
		elseif not AccelOn and t66.controlConn then
			t66.controlConn:Disconnect()
			t66.controlConn = nil
		end
	end

	local t67 = {
		Yellow = Color3.fromRGB(255, 220, 60),
		Red = Color3.fromRGB(255, 70, 70),
		Blue = Color3.fromRGB(70, 150, 255),
		Green = Color3.fromRGB(80, 230, 120),
		Purple = Color3.fromRGB(170, 100, 255),
		Cyan = Color3.fromRGB(60, 230, 230),
		Orange = Color3.fromRGB(255, 150, 50),
		Pink = Color3.fromRGB(255, 110, 200),
		White = Color3.fromRGB(245, 245, 245)
	}
	local t68 = {
		"Yellow",
		"Red",
		"Blue",
		"Green",
		"Purple",
		"Cyan",
		"Orange",
		"Pink",
		"White"
	}

	local function v916()
		v897("Shooting", "Silent Aim", function(p273)
			p273:AddToggle("ShotAimbot", {
				Text = "Silent Aim",
				Callback = function(p274)
					t32.Aimbot = p274

					if p274 then
						v901()
					end
				end
			})
			p273:AddDropdown("AimMode", {
				Text = "Silent Aim Works On",
				Values = {
					"Shots Only",
					"Every Kick"
				},
				Callback = function(p275)
					t32.AimMode = p275
				end
			})
			p273:AddDropdown("AimSpot", {
				Text = "Aim Spot",
				Values = {
					"Away From Keeper",
					"Top Left",
					"Top Right",
					"Bottom Left",
					"Bottom Right",
					"Center",
					"Custom"
				},
				Callback = function(p276)
					t32.AimSpot = p276
				end
			})
			p273:AddSlider("AimWidth", {
				Text = "Custom Aim Width",
				Min = -100,
				Max = 100,
				Default = 70,
				Callback = function(p277)
					t32.AimWidth = p277
				end
			})
			p273:AddSlider("AimHeight", {
				Text = "Custom Aim Height",
				Min = 0,
				Max = 100,
				Default = 70,
				Callback = function(p278)
					t32.AimHeight = p278
				end
			})
			p273:AddSlider("AimRange", {
				Text = "Silent Aim Range",
				Min = 20,
				Max = 300,
				Default = 150,
				Callback = function(p279)
					t32.AimRange = p279
				end
			})
			p273:AddToggle("Humanize", {
				Text = "Humanize Shots",
				Callback = function(p280)
					t32.Humanize = p280
				end
			})
		end)
		v897("Shooting", "Curve", function(p281)
			p281:AddToggle("AutoCurve", {
				Text = "Auto Curve",
				Callback = function(p282)
					t32.Curve = p282

					if p282 then
						v901()
					end
				end
			})
			p281:AddDropdown("CurveDir", {
				Text = "Curve Direction",
				Values = {
					"Toward Corner",
					"Left",
					"Right"
				},
				Callback = function(p283)
					t32.CurveDir = p283
				end
			})
			p281:AddSlider("CurveStrength", {
				Text = "Curve Strength",
				Min = 5,
				Max = 70,
				Default = 35,
				Callback = function(p284)
					t32.CurveStrength = p284
				end
			})
		end)
		v897("Shooting", "Power", function(p285)
			p285:AddToggle("MaxPower", {
				Text = "Auto Max Power",
				Callback = function(p286)
					t32.MaxPower = p286

					if p286 then
						v901()
					end
				end
			})
			p285:AddSlider("ShotPower", {
				Text = "Shot Power",
				Min = 50,
				Max = 100,
				Default = 100,
				Callback = function(p287)
					t32.ShotPower = p287
				end
			})
			p285:AddToggle("Accuracy", {
				Text = "No Miss",
				Callback = function(p288)
					t32.Accuracy = p288

					if p288 then
						v901()
					end
				end
			})
		end)
		v897("Shooting", "Auto Shoot", function(p289)
			v863(p289, "AutoShoot", "Auto Shoot When Near Goal", 0.1, function()
				if not (os.clock() - t66.lastShot < 1.2) then
					if v446() == "Mine" then
						local v917 = v426()
						local v918, v919 = v450(v917 and v917.Position or Vector3.zero)

						if not v917 or not v918 or t32.AutoShootRange < v919 then
							return
						end

						v903(v917, v918)

						return
					end
				end
			end)

			local function v920(p290)
				t32.AutoShootRange = p290
			end

			p289:AddSlider("AutoShootRange", {
				Text = "Shoot Distance",
				Min = 15,
				Max = 250,
				Default = 70,
				Callback = v920
			})
			p289:AddSlider("AutoShootHold", {
				Text = "Charge Time",
				Min = 0.05,
				Max = 0.6,
				Default = 0.3,
				Rounding = 2,
				Callback = function(p291)
					t32.AutoShootHold = p291
				end
			})
			v863(p289, "AutoScore", "Auto Score", 0.12, function()
				local v921 = v426()

				if not v921 then
					return
				end

				t32.AutoScoreUntil = os.clock() + 2

				local v922 = v446()

				if v922 == "Mine" then
					if os.clock() - t66.lastShot > 1.2 then
						local v923 = v450(v921.Position)

						if v923 then
							v903(v921, v923)
						end
					end
				elseif v447(v922) then
					local v924 = v441()

					if v924 and (v422(v924) - v422(v921.Position)).Magnitude > 2.6 then
						v457(2.2)
					end
				end
			end, function(p292)
				if p292 then
					v901()
				else
					t32.AutoScoreUntil = 0
				end
			end)
		end)
		v897("Shooting", "Status", function(p293)
			v871(p293:AddParagraph({
				Title = "Live",
				Content = "Updating..."
			}), function()
				local v925 = v426()
				local v926, v927 = v450(v925 and v925.Position or Vector3.zero)
				local v928 = t37.solve and "Hooked" or "Not Hooked"
				local v929 = v925 and v926 and string.format("%d studs to goal", math.floor(v927)) or "No goal found"

				return string.format("Shooting: %s\nBall: %s\nGoal: %s", v928, v446(), v929)
			end)
		end)
		v897("Dribbling", "Ball Pickup", function(p294)
			v863(p294, "BallMagnet", "Auto Pickup", 0.15, function()
				if not v447(v446()) then
					return
				end

				local v930 = v426()
				local v931 = v441()

				if not v930 or not v931 then
					return
				end

				local Magnitude = (v422(v931) - v422(v930.Position)).Magnitude

				if Magnitude < 2.6 or t32.MagnetRange < Magnitude then
					return
				end

				if t32.MagnetLowOnly and v931.Y - v443(v931) > 3.5 then
					return
				end

				v457(2.2)
			end)
			p294:AddSlider("MagnetRange", {
				Text = "Pickup Range",
				Min = 10,
				Max = 300,
				Default = 60,
				Callback = function(p295)
					t32.MagnetRange = p295
				end
			})
			p294:AddToggle("MagnetLowOnly", {
				Text = "Only Grab Low Balls",
				Callback = function(p296)
					t32.MagnetLowOnly = p296
				end
			})
			p294:AddButton({
				Text = "Teleport To Ball",
				Func = function()
					if not v457(2.2) then
						v421("Ball", "Ball not found")
					end
				end
			})
		end)
		v897("Dribbling", "Ball Control", function(p297)
			p297:AddToggle("BallReach", {
				Text = "Ball Reach",
				Callback = function(p298)
					t32.ReachOn = p298
					v676(p298)
				end
			})
			p297:AddSlider("ReachDistance", {
				Text = "Reach Distance",
				Min = 0.5,
				Max = 7,
				Default = 2,
				Rounding = 1,
				Callback = function(p299)
					t32.Reach = p299

					if t32.ReachOn then
						v676(true)
					end
				end
			})
			p297:AddToggle("StickBall", {
				Text = "Stick To Ball",
				Callback = function(p300)
					v680(p300)
				end
			})
			p297:AddToggle("NoDribbleCd", {
				Text = "No Dribble Cooldown",
				Callback = function(p301)
					v684(p301)
				end
			})
			p297:AddToggle("NoSlowdown", {
				Text = "No Dribble Slowdown",
				Callback = function(p302)
					v688(p302)
				end
			})
		end)
		v897("Skills", "Auto Tricks", function(p303)
			v863(p303, "AutoTricks", "Auto Tricks", 0.1, function()
				if os.clock() - t66.lastTrick < t32.TrickCooldown or v446() ~= "Mine" then
					return
				end

				local v933 = v426()

				if not v933 then
					return
				end

				local v934, v935 = v449(v933.Position, false)

				if not v934 or t32.TrickRange < v935 then
					return
				end

				local v936 = v867(t32.TrickList)
				local v937 = #v936 > 0 and v936 or t47
				local v938 = v937[math.random(1, #v937)]
				local v939 = v424(v934)
				local s4 = "Left"

				if v939 then
					s4 = v422(v939.Position - v933.Position):Dot(v933.CFrame.RightVector) > 0 and "Left" or "Right"
				end

				if v730(v938, s4) then
					t66.lastTrick = os.clock()
				end
			end)
			p303:AddDropdown("TrickList", {
				Text = "Tricks To Use",
				Values = t47,
				Multi = true,
				Callback = function(p304)
					t32.TrickList = p304
				end
			})
			p303:AddSlider("TrickRange", {
				Text = "Tricks Range",
				Min = 4,
				Max = 30,
				Default = 12,
				Callback = function(p305)
					t32.TrickRange = p305
				end
			})
			p303:AddSlider("TrickCooldown", {
				Text = "Trick Cooldown",
				Min = 0.4,
				Max = 5,
				Default = 1.5,
				Rounding = 1,
				Callback = function(p306)
					t32.TrickCooldown = p306
				end
			})
		end)
		v897("Skills", "Do A Trick", function(p307)
			p307:AddDropdown("ManualTrick", {
				Text = "Trick",
				Values = t47,
				Callback = function(p308)
					t32.ManualTrick = p308
				end
			})
			p307:AddButton({
				Text = "Do Trick Left",
				Func = function()
					if not t32.ManualTrick then
						v421("Skills", "Pick a trick first")

						return
					end

					v730(t32.ManualTrick, "Left")
				end
			})
			p307:AddButton({
				Text = "Do Trick Right",
				Func = function()
					if not t32.ManualTrick then
						v421("Skills", "Pick a trick first")

						return
					end

					v730(t32.ManualTrick, "Right")
				end
			})
		end)
		v897("Defending", "Steal", function(p309)
			v863(p309, "AutoSteal", "Auto Steal", 0.2, function()
				if os.clock() - t66.lastSteal < 0.6 then
					return
				end

				local v941 = v448()
				local v942 = v426()
				local v943 = v441()

				if not v941 or not v942 or not v943 or not v906() then
					return
				end

				if t32.StealRange < (v422(v943) - v422(v942.Position)).Magnitude then
					return
				end

				t66.lastSteal = os.clock()

				local v944 = v422(v942.Position - v943)
				local v945 = v943 + (v944.Magnitude > 0.01 and v944.Unit or Vector3.new(1, 0, 0)) * 1.8

				v456(Vector3.new(v945.X, v942.Position.Y, v945.Z), v943)
				task.wait(0.06)
				v455("Poke", "Poke", Enum.KeyCode.Q, 0.06)
			end)
			p309:AddSlider("StealRange", {
				Text = "Steal Range",
				Min = 5,
				Max = 200,
				Default = 40,
				Callback = function(p310)
					t32.StealRange = p310
				end
			})
		end)
		v897("Defending", "Poke", function(p311)
			v863(p311, "AutoPoke", "Auto Poke", 0.05, function()
				if os.clock() - t66.lastPoke < 0.5 or not v906() then
					return
				end

				local v946 = v448()
				local v947 = v426()
				local v948 = v441()

				if not v946 or not v947 or not v948 then
					return
				end

				if t32.PokeRange < (v422(v948) - v422(v947.Position)).Magnitude then
					return
				end

				t66.lastPoke = os.clock()
				v455("Poke", "Poke", Enum.KeyCode.Q, 0.06)
			end)
			p311:AddSlider("PokeRange", {
				Text = "Poke Range",
				Min = 3,
				Max = 12,
				Default = 7,
				Rounding = 1,
				Callback = function(p312)
					t32.PokeRange = p312
				end
			})
		end)
		v897("Defending", "Tackle", function(p313)
			v863(p313, "AutoSlide", "Auto Slide Tackle", 0.05, function()
				local attribute = LocalPlayer:GetAttribute("SlideReadyAt")

				if os.clock() - t66.lastSlide < 1 then
					return
				end

				if type(attribute) == "number" then
					if workspace:GetServerTimeNow() < attribute then
						return
					end
				end

				local v950 = v448()
				local v951 = v426()
				local v952 = v441()

				if not v950 or not v951 or not v952 then
					return
				end

				local v953 = v422(v952 - v951.Position)

				if t32.SlideRange < v953.Magnitude or v953.Magnitude < 1 then
					return
				end

				t66.lastSlide = os.clock()
				v456(v951.Position, v952)
				v455("Mannequin", "Slide", Enum.KeyCode.X, 0.08)
			end)
			p313:AddSlider("SlideRange", {
				Text = "Slide Range",
				Min = 4,
				Max = 16,
				Default = 9,
				Callback = function(p314)
					t32.SlideRange = p314
				end
			})
		end)
		v897("Defending", "Guard", function(p315)
			v863(p315, "AutoGuard", "Auto Guard", 0.05, function()
				local v954 = v448()
				local v955 = v426()
				local v956 = v424(v954)

				if not v954 or not v955 or not v956 then
					return
				end

				local v957 = v451(v955.Position)

				if not v957 then
					return
				end

				local v958 = v422(Vector3.new(v957.x, 0, v957.z) - v956.Position)

				if v958.Magnitude < 0.5 then
					return
				end

				local v959 = v956.Position + v958.Unit * math.min(t32.GuardDistance, v958.Magnitude)
				local v960 = v422(Vector3.new(v959.X, v955.Position.Y, v959.Z) - v955.Position)

				if v960.Magnitude < 1 then
					return
				end

				v456(v955.Position + (v960.Magnitude > 8 and v960.Unit * 8 or v960), v956.Position)
			end)
			p315:AddSlider("GuardDistance", {
				Text = "Guard Distance",
				Min = 2,
				Max = 15,
				Default = 5,
				Rounding = 1,
				Callback = function(p316)
					t32.GuardDistance = p316
				end
			})
		end)
		v897("Goalkeeper", "Auto Save", function(p317)
			v863(p317, "AutoBlock", "Auto Save", 0, function()
				if os.clock() - t66.lastBlock < 0.12 then
					return
				end

				local v961 = v426()

				if not v961 then
					return
				end

				local v962 = v451(v961.Position)
				local v963, v964, v965 = v642(v962)

				if not v963 or t32.SaveWindow < v964 then
					return
				end

				t66.lastBlock = os.clock()

				local v966 = t32.SavePoint == "Intercept Early" and v965
				local v967 = v966 or v963
				local v968 = math.clamp(v967.Z, v962.z - v962.halfWidth + 1, v962.z + v962.halfWidth - 1)
				local vector3 = Vector3.new(v966 and v967.X or v962.x - v962.out * 2.2, v961.Position.Y, v968)

				v456(vector3, vector3 - Vector3.new(v962.out, 0, 0))

				local MannequinClient = v374("MannequinClient")

				if MannequinClient and MannequinClient.keeperJump and v963.Y - v962.ground > 6.5 then
					pcall(MannequinClient.keeperJump)
				end
			end)
			v863(p317, "AutoDive", "Auto Dive", 0, function()
				if os.clock() - t66.lastDive < 1.1 then
					return
				end

				local v971 = v423()
				local v972 = v426()
				local MannequinClient = v374("MannequinClient")

				if not v971 or not v972 or not MannequinClient or not MannequinClient.keeperDiveTo or v971:GetAttribute("Role") ~= "Goalkeeper" then
					return
				end

				local v974 = v451(v972.Position)
				local v975, v976 = v642(v974)

				if not v975 or t32.SaveWindow < v976 then
					return
				end

				local CurrentCamera = workspace.CurrentCamera and v422(workspace.CurrentCamera.CFrame.RightVector) or Vector3.new(1, 0, 0)

				if CurrentCamera.Magnitude < 0.001 then
					return
				end

				local v978 = v422(v975 - v972.Position):Dot(CurrentCamera.Unit)
				local v979 = v975.Y - v974.ground

				if math.abs(v978) < 2.2 and v979 < 6 then
					return
				end

				local v980

				if v979 > 5 then
					v980 = math.rad(40)
				elseif v979 > 2 then
					v980 = 0
				elseif t32.LowSave == "Smother" then
					v980 = math.rad(-75)
				else
					v980 = math.rad(-40)
				end

				if MannequinClient.keeperReady then
					local ok, result = pcall(MannequinClient.keeperReady)

					if not ok or result ~= true then
						return
					end
				end

				t66.lastDive = os.clock()

				local v983 = v978 >= 0 and 1 or -1

				pcall(MannequinClient.keeperDiveTo, Vector2.new(math.cos(v980) * v983, math.sin(v980)))
			end)
			p317:AddSlider("SaveWindow", {
				Text = "Reaction",
				Min = 0.15,
				Max = 1.5,
				Default = 0.6,
				Rounding = 2,
				Callback = function(p318)
					t32.SaveWindow = p318
				end
			})
			p317:AddSlider("MinShotSpeed", {
				Text = "Min Ball Speed",
				Min = 0,
				Max = 80,
				Default = 20,
				Callback = function(p319)
					t32.MinShotSpeed = p319
				end
			})
			p317:AddDropdown("LowSave", {
				Text = "Low Shots",
				Values = {
					"Low Dive",
					"Smother"
				},
				Callback = function(p320)
					t32.LowSave = p320
				end
			})
			p317:AddDropdown("SavePoint", {
				Text = "Save Point",
				Values = {
					"Goal Line",
					"Intercept Early"
				},
				Callback = function(p321)
					t32.SavePoint = p321
				end
			})
		end)
		v897("Goalkeeper", "Catching", function(p322)
			p322:AddToggle("AlwaysCatch", {
				Text = "Always Catch",
				Callback = function(p323)
					v704(p323)
				end
			})
			p322:AddToggle("CatchReachOn", {
				Text = "Catch Reach",
				Callback = function(p324)
					t32.CatchReachOn = p324
					v706(p324)
				end
			})
			p322:AddSlider("CatchReach", {
				Text = "Catch Reach Multiplier",
				Min = 1.2,
				Max = 6,
				Default = 3,
				Rounding = 1,
				Callback = function(p325)
					t32.CatchReach = p325

					if t32.CatchReachOn then
						v381("catchreach")
						v706(true)
					end
				end
			})
		end)
		v897("Goalkeeper", "Diving", function(p326)
			p326:AddToggle("DiveBoostOn", {
				Text = "Dive Boost",
				Callback = function(p327)
					t32.DiveBoostOn = p327
					v699(p327)
				end
			})
			p326:AddSlider("DiveBoost", {
				Text = "Dive Power",
				Min = 1.1,
				Max = 3,
				Default = 1.5,
				Rounding = 1,
				Callback = function(p328)
					t32.DiveBoost = p328

					if t32.DiveBoostOn then
						v381("dive")
						v699(true)
					end
				end
			})
		end)
		v897("Goalkeeper", "Keeper Tools", function(p329)
			p329:AddButton({
				Text = "Teleport To Own Goal",
				Func = function()
					local v984 = v426()
					local v985 = v984 and v451(v984.Position)

					if not v985 then
						v421("Goalkeeper", "Goal not found")

						return
					end

					local vector3 = Vector3.new(v985.x - v985.out * 2.5, v984.Position.Y, v985.z)

					v456(vector3, vector3 - Vector3.new(v985.out, 0, 0))
				end
			})
			v871(p329:AddParagraph({
				Title = "Live",
				Content = "Updating..."
			}), function()
				local v987 = v423()
				local v988 = v426()
				local attribute = v987 and v987:GetAttribute("Role") or "None"
				local v990, v991 = v642(v988 and v451(v988.Position))

				return string.format("Role: %s\nIncoming: %s", tostring(attribute), v990 and string.format("shot in %.2fs", v991) or "no shot")
			end, 0.3)
		end)
		v897("Movement", "Speed", function(p330)
			p330:AddToggle("CustomSpeed", {
				Text = "Speed Boost",
				Callback = function(p331)
					t32.CustomSpeed = p331
					v667(p331)
				end
			})

			local function v992()
				if t32.CustomSpeed then
					v381("speed")
					v667(true)
				end
			end

			p330:AddSlider("JogSpeed", {
				Text = "Jog Speed",
				Min = 10,
				Max = 60,
				Default = 19,
				Callback = function(p332)
					t32.Jog = p332
					v992()
				end
			})
			p330:AddSlider("SprintSpeed", {
				Text = "Sprint Speed",
				Min = 20,
				Max = 90,
				Default = 31,
				Callback = function(p333)
					t32.Sprint = p333
					v992()
				end
			})
			p330:AddToggle("AlwaysSprint", {
				Text = "Auto Sprint",
				Callback = function(p334)
					v673(p334)
				end
			})
		end)
		v897("Movement", "Handling", function(p335)
			p335:AddToggle("AccelOn", {
				Text = "Acceleration",
				Callback = function(p336)
					t32.AccelOn = p336
					t66.accelSet = nil
					v912()
				end
			})
			p335:AddSlider("Accel", {
				Text = "Acceleration Multiplier",
				Min = 1.1,
				Max = 5,
				Default = 2,
				Rounding = 1,
				Callback = function(p337)
					t32.Accel = p337
				end
			})
			p335:AddToggle("TurnOn", {
				Text = "Turn Speed",
				Callback = function(p338)
					t32.TurnOn = p338
					t66.turnSet = nil
					v692(p338)
					v912()
				end
			})
			p335:AddSlider("Turn", {
				Text = "Turn Multiplier",
				Min = 1.1,
				Max = 4,
				Default = 1.6,
				Rounding = 1,
				Callback = function(p339)
					t32.Turn = p339

					if t32.TurnOn then
						v381("turn")
						v692(true)
					end
				end
			})
		end)
		v897("Movement", "Slide", function(p340)
			p340:AddToggle("NoSlideCd", {
				Text = "No Slide Cooldown",
				Callback = function(p341)
					v695(p341)
				end
			})
			p340:AddToggle("SlideBoostOn", {
				Text = "Slide Boost",
				Callback = function(p342)
					t32.SlideBoostOn = p342
					v697(p342)
				end
			})
			p340:AddSlider("SlideBoost", {
				Text = "Slide Power",
				Min = 1.1,
				Max = 3,
				Default = 1.6,
				Rounding = 1,
				Callback = function(p343)
					t32.SlideBoost = p343

					if t32.SlideBoostOn then
						v381("slideboost")
						v697(true)
					end
				end
			})
		end)
		v897("Movement", "Collision", function(p344)
			v863(p344, "NoNets", "Walk Through Nets", 3, function()
				v716(true)
			end, function(p345)
				if not p345 then
					v716(false)
				end
			end)
			v863(p344, "NoBarriers", "Walk Through Barriers", 3, function()
				v722(true)
			end, function(p346)
				if not p346 then
					v722(false)
				end
			end)
		end)
		v897("Movement", "Teleport", function(p347)
			p347:AddButton({
				Text = "Teleport To Enemy Goal",
				Func = function()
					local v993 = v426()
					local v994 = v993 and v450(v993.Position)

					if not v994 then
						v421("Teleport", "Goal not found")

						return
					end

					local vector3 = Vector3.new(v994.x - v994.out * 22, v993.Position.Y, v994.z)

					v456(vector3, Vector3.new(v994.x, vector3.Y, v994.z))
				end
			})
			p347:AddButton({
				Text = "Teleport To Lobby",
				Func = function()
					local Lobby = workspace:FindFirstChild("Lobby")

					if not Lobby or not v426() then
						v421("Teleport", "Lobby not found")

						return
					end

					v456(Lobby:GetBoundingBox().Position + Vector3.new(0, 4, 0))
				end
			})
		end)
		v897("Ragdoll", "Ragdoll", function(p348)
			v863(p348, "AntiRagdoll", "Anti Ragdoll", 0.5, function()
				v659(true)
			end, function(p349)
				if not p349 then
					v659(false)
				end
			end)
			v863(p348, "InstantGetUp", "Instant Get Up", 0, function()
				local v997 = v651()

				if v997 and v997.active and t44[v997.mode] then
					if os.clock() - (v997.physicalAt or 0) > 0.12 then
						v664(v997)
					end
				end
			end)
			v863(p348, "FastGetUp", "Fast Get Up", 0.1, function()
				local v998 = v651()

				if v998 and v998.active and v998.mode == "GetUp" then
					v998.getUpRate = t32.GetUpRate
				end
			end, function(p350)
				t32.FastGetUpOn = p350
				v710(p350)
			end)
			p348:AddSlider("GetUpRate", {
				Text = "Get Up Speed",
				Min = 1.5,
				Max = 8,
				Default = 3,
				Rounding = 1,
				Callback = function(p351)
					t32.GetUpRate = p351

					if t32.FastGetUpOn then
						v381("getup")
						v710(true)
					end
				end
			})
			v871(p348:AddParagraph({
				Title = "Live",
				Content = "Updating..."
			}), function()
				local v999 = v423()
				local v1000 = v651()

				return string.format("Body: %s\nMode: %s", tostring(v999 and v999:GetAttribute("BodyState") or "None"), tostring(v1000 and v1000.mode or "Standing"))
			end, 0.3)
		end)
		v897("Visuals", "Ball", function(p352)
			v863(p352, "BallEsp", "Ball ESP", 0.25, function()
				local v1001 = v440()

				if not v1001 then
					return
				end

				if not Highlight or not Highlight.Parent then
					Highlight = Instance.new("Highlight")
					Highlight.Name = "NeoxBallEsp"
					Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					Highlight.FillTransparency = 0.35
					Highlight.OutlineTransparency = 0
					Highlight.Parent = Folder
				end

				Highlight.Adornee = v1001
				Highlight.FillColor = t32.BallColor
				Highlight.OutlineColor = Color3.new(1, 1, 1)
			end, function(p353)
				if not p353 then
					v750()
				end
			end)
			p352:AddDropdown("BallColor", {
				Text = "Ball Color",
				Values = t68,
				Callback = function(p354)
					t32.BallColor = t67[p354] or t32.BallColor
				end
			})
			v863(p352, "BallTag", "Ball Info Tag", 0.2, function()
				local v1002 = v440()
				local v1003 = v426()

				if not v1002 then
					return
				end

				if not BillboardGui or not BillboardGui.Parent then
					BillboardGui = Instance.new("BillboardGui")
					BillboardGui.Name = "NeoxBallTag"
					BillboardGui.AlwaysOnTop = true
					BillboardGui.Size = UDim2.fromOffset(220, 40)
					BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
					BillboardGui.Parent = Folder
					TextLabel = Instance.new("TextLabel")
					TextLabel.BackgroundTransparency = 1
					TextLabel.Size = UDim2.fromScale(1, 1)
					TextLabel.Font = Enum.Font.GothamBold
					TextLabel.TextSize = 14
					TextLabel.TextColor3 = Color3.new(1, 1, 1)
					TextLabel.TextStrokeTransparency = 0.4
					TextLabel.Parent = BillboardGui
				end

				BillboardGui.Adornee = v1002

				local v1004 = v445(v444())
				local playerFromCharacter = v1004

				playerFromCharacter = playerFromCharacter and Players:GetPlayerFromCharacter(v1004)

				local DisplayName = v1004 and (playerFromCharacter and playerFromCharacter.DisplayName or v1004.Name) or "Loose"
				local v1007 = v1003 and math.floor((v1002.Position - v1003.Position).Magnitude) or 0
				local v1008 = v442()

				TextLabel.Text = string.format("%s  |  %d studs  |  %d sps", DisplayName, v1007, math.floor(v1008 and v1008.vel.Magnitude or v1002.AssemblyLinearVelocity.Magnitude))
			end, function(p355)
				if not p355 then
					v751()
				end
			end)
			v863(p352, "BallPath", "Ball Path Prediction", 0.05, function()
				local v1009, v1010 = v458(3)

				if not v1009 or v1010.vel.Magnitude < 2 then
					v752()

					return
				end

				local n8 = 0
				local v1012 = v1009.n or #v1009.pos

				for i = 1, v1012, 6 do
					n8 += 1

					local Part = t51[n8]

					if not Part then
						Part = Instance.new("Part")
						Part.Name = "NeoxPathDot"
						Part.Shape = Enum.PartType.Ball
						Part.Size = Vector3.new(0.45, 0.45, 0.45)
						Part.Material = Enum.Material.Neon
						Part.Anchored = true
						Part.CanCollide = false
						Part.CanQuery = false
						Part.CanTouch = false
						Part.CastShadow = false
						Part.Parent = Folder
						t51[n8] = Part
					end

					Part.Color = t32.BallColor
					Part.Transparency = 0.15 + 0.6 * (i / v1012)
					Part.Position = v1009.pos[i]
				end

				for i = n8 + 1, #t51 do
					t51[i].Transparency = 1
				end
			end, function(p356)
				if not p356 then
					v755()
				end
			end)
		end)
		v897("Visuals", "Players", function(p357)
			v863(p357, "PlayerEsp", "Player ESP", 0.3, function()
				local v1016 = v426()
				local t69 = {}
				local v1018 = v444()

				for _, v in ipairs(v430()) do
					if v ~= v423() and v.Parent then
						t69[v] = true

						local v1021 = t52[v]

						if not v1021 then
							v1021 = {
								hl = Instance.new("Highlight")
							}
							v1021.hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							v1021.hl.FillTransparency = 0.6
							v1021.hl.Parent = Folder
							v1021.bb = Instance.new("BillboardGui")
							v1021.bb.AlwaysOnTop = true
							v1021.bb.Size = UDim2.fromOffset(200, 34)
							v1021.bb.StudsOffset = Vector3.new(0, 4, 0)
							v1021.bb.Parent = Folder
							v1021.label = Instance.new("TextLabel")
							v1021.label.BackgroundTransparency = 1
							v1021.label.Size = UDim2.fromScale(1, 1)
							v1021.label.Font = Enum.Font.GothamBold
							v1021.label.TextSize = 13
							v1021.label.TextStrokeTransparency = 0.4
							v1021.label.Parent = v1021.bb
							t52[v] = v1021
						end

						local v1022 = v759(v)
						local v1023 = v424(v)

						v1021.hl.Adornee = v
						v1021.hl.FillColor = v1022
						v1021.hl.OutlineColor = v1022
						v1021.bb.Adornee = v:FindFirstChild("Head") or v1023

						local playerFromCharacter = Players:GetPlayerFromCharacter(v)
						local DisplayName = playerFromCharacter and playerFromCharacter.DisplayName or v.Name
						local v1026 = v1016 and v1023 and math.floor((v1023.Position - v1016.Position).Magnitude) or 0
						local t70 = {}

						if v427(v) then
							table.insert(t70, "GK")
						end

						if v1018 ~= 0 and v428(v) == v1018 then
							table.insert(t70, "BALL")
						end

						v1021.label.Text = string.format("%s%s  %d", DisplayName, #t70 > 0 and " [" .. table.concat(t70, " ") .. "]" or "", v1026)
						v1021.label.TextColor3 = v1022
					end
				end

				for k, v in pairs(t52) do
					if not t69[k] then
						v.hl:Destroy()
						v.bb:Destroy()
						t52[k] = nil
					end
				end
			end, function(p358)
				if not p358 then
					v761()
				end
			end)
		end)
		v897("Visuals", "Camera", function(p359)
			v863(p359, "CustomFov", "Custom FOV", 0, function()
				if workspace.CurrentCamera then
					workspace.CurrentCamera.FieldOfView = t32.FOV
				end
			end, function(p360)
				if not p360 then
					if workspace.CurrentCamera then
						workspace.CurrentCamera.FieldOfView = 70
					end
				end
			end)
			p359:AddSlider("FovValue", {
				Text = "Field Of View",
				Min = 50,
				Max = 120,
				Default = 80,
				Callback = function(p361)
					t32.FOV = p361
				end
			})
		end)
		v897("World", "Lighting", function(p362)
			v863(p362, "FullBright", "Full Bright", 1, function()
				v764("bright", "Brightness", 2)
				v764("bright", "GlobalShadows", false)
				v764("bright", "Ambient", Color3.fromRGB(178, 178, 178))
				v764("bright", "OutdoorAmbient", Color3.fromRGB(178, 178, 178))
			end, function(p363)
				if not p363 then
					v381("bright")
				end
			end)
			v863(p362, "RemoveFog", "Remove Fog", 2, function()
				v770(true)
			end, function(p364)
				if not p364 then
					v770(false)
				end
			end)
			v863(p362, "ClockOn", "Custom Clock Time", 0.5, function()
				v764("clock", "ClockTime", t32.ClockTime)
				Lighting.ClockTime = t32.ClockTime
			end, function(p365)
				if not p365 then
					v381("clock")
				end
			end)
			p362:AddSlider("ClockTime", {
				Text = "Clock Time",
				Min = 0,
				Max = 24,
				Default = 14,
				Rounding = 1,
				Callback = function(p366)
					t32.ClockTime = p366
				end
			})
		end)
		v897("World", "Effects", function(p367)
			v863(p367, "ColorCorrection", "Color Correction", 0.5, function()
				local ColorCorrectionEffect = v766("ColorCorrectionEffect", "NeoxColor")

				ColorCorrectionEffect.Saturation = t32.Saturation
				ColorCorrectionEffect.Contrast = t32.Contrast
				ColorCorrectionEffect.Enabled = true
			end, function(p368)
				if not p368 then
					v768("NeoxColor")
				end
			end)
			p367:AddSlider("Saturation", {
				Text = "Saturation",
				Min = -1,
				Max = 1,
				Default = 0.3,
				Rounding = 2,
				Callback = function(p369)
					t32.Saturation = p369
				end
			})
			p367:AddSlider("Contrast", {
				Text = "Contrast",
				Min = -1,
				Max = 1,
				Default = 0.15,
				Rounding = 2,
				Callback = function(p370)
					t32.Contrast = p370
				end
			})
			v863(p367, "BloomOn", "Bloom", 0.5, function()
				local BloomEffect = v766("BloomEffect", "NeoxBloom")

				BloomEffect.Intensity = t32.Bloom
				BloomEffect.Size = 32
				BloomEffect.Threshold = 0.9
				BloomEffect.Enabled = true
			end, function(p371)
				if not p371 then
					v768("NeoxBloom")
				end
			end)
			p367:AddSlider("Bloom", {
				Text = "Bloom Intensity",
				Min = 0.1,
				Max = 3,
				Default = 0.6,
				Rounding = 1,
				Callback = function(p372)
					t32.Bloom = p372
				end
			})
			v863(p367, "SunRays", "Sun Rays", 0.5, function()
				local SunRaysEffect = v766("SunRaysEffect", "NeoxSunRays")

				SunRaysEffect.Intensity = 0.12
				SunRaysEffect.Spread = 0.8
				SunRaysEffect.Enabled = true
			end, function(p373)
				if not p373 then
					v768("NeoxSunRays")
				end
			end)
		end)
		v897("Cosmetics", "Unlocks", function(p374)
			p374:AddToggle("UnlockAll", {
				Text = "Unlock All Cosmetics And Emotes",
				Callback = function(p375)
					v817(p375)
				end
			})
		end)
		v897("Cosmetics", "Emotes", function(p376)
			p376:AddDropdown("EmotePick", {
				Text = "Emote",
				Values = v845(),
				Callback = function(p377)
					t32.Emote = p377
				end
			})

			local function v1033()
				v847(t32.Emote)
			end

			p376:AddButton({
				Text = "Play Emote",
				Func = v1033
			})
			p376:AddButton({
				Text = "Stop Emote",
				Func = function()
					local Emotes = v374("Emotes", "Playback")

					if Emotes and Emotes.stopOwn then
						pcall(Emotes.stopOwn, false)
					end
				end
			})
		end)
		v897("Spoofers", "Name", function(p378)
			p378:AddInput("SpoofName", {
				Text = "Fake Name",
				Placeholder = "Type a name",
				Callback = function(p379)
					t32.SpoofName = tostring(p379 or "")
				end
			})
			v863(p378, "NameSpoof", "Name Spoofer", 1, function()
				v795(true)
			end, function(p380)
				if not p380 then
					v795(false)
				end
			end)
		end)
		v897("Spoofers", "Stats", function(p381)
			v863(p381, "CoinsSpoof", "Coins Spoofer", 1, function()
				v812(LocalPlayer, "Coins", t32.SpoofCoins)
			end, function(p382)
				if not p382 then
					v813("Coins")
				end
			end)
			p381:AddInput("SpoofCoins", {
				Text = "Fake Coins",
				Placeholder = "999999",
				Numeric = true,
				Callback = function(p383)
					t32.SpoofCoins = tonumber(p383) or t32.SpoofCoins
				end
			})
			v863(p381, "PingSpoof", "Ping Spoofer", 1, function()
				v812(LocalPlayer, "Ping", t32.SpoofPing)
			end, function(p384)
				if not p384 then
					v813("Ping")
				end
			end)
			p381:AddSlider("SpoofPing", {
				Text = "Fake Ping",
				Min = 0,
				Max = 999,
				Default = 1,
				Callback = function(p385)
					t32.SpoofPing = p385
				end
			})
			v863(p381, "GoalsSpoof", "Match Goals Spoofer", 1, function()
				v812(LocalPlayer, "MatchGoals", t32.SpoofGoals)
				v812(LocalPlayer.Character, "MatchGoals", t32.SpoofGoals)
			end, function(p386)
				if not p386 then
					v813("MatchGoals")
				end
			end)
			p381:AddSlider("SpoofGoals", {
				Text = "Fake Match Goals",
				Min = 0,
				Max = 99,
				Default = 99,
				Callback = function(p387)
					t32.SpoofGoals = p387
				end
			})
		end)
		v897("Rewards", "Auto Rewards", function(p388)
			v863(p388, "AutoQuests", "Auto Claim Quests", 6, function()
				v823()
			end)
			v863(p388, "AutoMatchPack", "Auto Open Match Packs", 3, function()
				if type(LocalPlayer:GetAttribute("MatchPackReady")) == "number" then
					v384("MatchPackOpen")
					task.wait(8)
				end
			end)
			p388:AddToggle("AutoSwitch", {
				Text = "Auto Accept Team Switch",
				Callback = function(p389)
					if t66.switchConn then
						t66.switchConn:Disconnect()
						t66.switchConn = nil
					end

					local TeamSwitch = p389 and v383("TeamSwitch")

					if TeamSwitch then
						t66.switchConn = v855(TeamSwitch.OnClientEvent, function(p390, p391, p392, p393, p394)
							if p390 == "offer" and type(p394) == "number" then
								task.delay(0.4, function()
									if t60.alive then
										pcall(function()
											TeamSwitch:FireServer("yes", p394)
										end)
									end
								end)
							end
						end)
					end
				end
			})
		end)
		v897("Rewards", "Claim", function(p395)
			p395:AddButton({
				Text = "Claim Quests Now",
				Func = function()
					task.spawn(function()
						local v1036 = v823()

						v421("Quests", v1036 > 0 and "Claimed " .. v1036 .. " quests" or "Nothing to claim")
					end)
				end
			})
			p395:AddButton({
				Text = "Claim Group Coins",
				Func = function()
					v384("FreeCoins", "claim")
					v421("Free Coins", "Claim sent, you need to be in the group")
				end
			})
			p395:AddButton({
				Text = "Buy Daily Pack",
				Func = function()
					v384("DailyPackBuy")
				end
			})
		end)
		v897("Rewards", "Codes", function(p396)
			p396:AddInput("CodeText", {
				Text = "Code",
				Placeholder = "Type a code",
				Callback = function(p397)
					t32.Code = p397
				end
			})
			p396:AddButton({
				Text = "Redeem Code",
				Func = function()
					task.spawn(v831, t32.Code)
				end
			})
			p396:AddButton({
				Text = "Redeem All Known Codes",
				Func = function()
					task.spawn(function()
						for _, v in ipairs(t31) do
							v831(v)
							task.wait(1)
						end
					end)
				end
			})
		end)
		v897("Match", "Join", function(p398)
			p398:AddDropdown("JoinTeamPick", {
				Text = "Team",
				Values = {
					"Blue",
					"Red",
					"Smaller Team"
				},
				Callback = function(p399)
					t32.Team = p399
				end
			})
			p398:AddToggle("JoinKeeper", {
				Text = "Join As Goalkeeper",
				Callback = function(p400)
					t32.JoinKeeper = p400
				end
			})
			p398:AddButton({
				Text = "Join Team",
				Func = function()
					v842()
				end
			})
			v863(p398, "AutoJoin", "Auto Join Match", 4, function()
				local v1039 = v423()

				if not v1039 or v1039:GetAttribute("Team") ~= nil or LocalPlayer:GetAttribute("InTutorial") == true then
					return
				end

				v842()
			end)
			p398:AddButton({
				Text = "Return To Lobby",
				Func = function()
					v384("ReturnLobby")
				end
			})
		end)
		v897("Match", "Quality Of Life", function(p401)
			p401:AddToggle("SkipReplays", {
				Text = "Auto Skip Replays",
				Callback = function(p402)
					if t66.replayConn then
						t66.replayConn:Disconnect()
						t66.replayConn = nil
					end

					local InstantReplay = p402 and ReplicatedStorage:FindFirstChild("InstantReplay")

					if InstantReplay and InstantReplay:IsA("RemoteEvent") then
						t66.replayConn = v855(InstantReplay.OnClientEvent, function(p403, p404)
							if p403 == "play" and type(p404) == "table" and p404.id ~= nil then
								task.delay(0.3, function()
									if not t60.alive then
										return
									end

									pcall(function()
										InstantReplay:FireServer("skip", p404.id)
									end)
									task.wait(0.4)

									local InstantReplay2 = v374("InstantReplay")

									if InstantReplay2 and InstantReplay2.stopLocal then
										pcall(InstantReplay2.stopLocal)
									end
								end)
							end
						end)
					end
				end
			})
			v863(p401, "HidePing", "Hide High Ping Popup", 0.5, function()
				local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
				local GameUI = PlayerGui and PlayerGui:FindFirstChild("GameUI")
				local HighPing = GameUI and GameUI:FindFirstChild("HighPing")

				if HighPing and HighPing:IsA("GuiObject") and HighPing.Visible then
					HighPing.Visible = false
				end

				local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
				local HighPingMenu = PlayerScripts and PlayerScripts:FindFirstChild("HighPingMenu")

				if HighPingMenu and HighPingMenu:IsA("InputContext") and HighPingMenu.Enabled then
					HighPingMenu.Enabled = false
				end
			end)
		end)
		v897("Match", "Safety", function(p405)
			v863(p405, "AntiAfk", "Anti AFK", 20, function()
				v384("Afk", "active")
			end, function(p406)
				if t66.idleConn then
					t66.idleConn:Disconnect()
					t66.idleConn = nil
				end

				if p406 then
					t66.idleConn = v855(LocalPlayer.Idled, function()
						pcall(function()
							VirtualUser:CaptureController()
							VirtualUser:ClickButton2(Vector2.new())
						end)
					end)
				end
			end)
		end)
		v897("Match", "Status", function(p407)
			v871(p407:AddParagraph({
				Title = "Live",
				Content = "Updating..."
			}), function()
				local v1047 = v836()
				local v1048 = v423()
				local attribute = v1048 and v1048:GetAttribute("Team") or "Lobby"
				local v1050 = tonumber(LocalPlayer:GetAttribute("Coins")) or 0

				return string.format("Team: %s\nBlue %d - Red %d\nCoins: %d", tostring(attribute), v1047.Blue, v1047.Red, v1050)
			end, 1)
		end)
		v897("Performance", "FPS Boost", function(p408)
			p408:AddDropdown("FpsPreset", {
				Text = "FPS Boost Mode",
				Values = {
					"Balanced",
					"Performance",
					"Maximum"
				},
				Callback = function(p409)
					t32.FpsPreset = p409
				end
			})
			p408:AddButton({
				Text = "Apply FPS Boost",
				Func = function()
					if not t32.FpsPreset then
						v421("Performance", "Pick a mode first")

						return
					end

					v775(t32.FpsPreset)
					v421("Performance", t32.FpsPreset .. " boost applied")
				end
			})
			p408:AddButton({
				Text = "Undo FPS Boost",
				Func = function()
					v776()
				end
			})
			p408:AddToggle("UnlockFps", {
				Text = "Unlock FPS Cap",
				Callback = function(p410)
					t66.fpsOn = p410

					local v1051 = v889()

					if not v1051 then
						if p410 then
							v421("Performance", "Your executor can't change the FPS cap")
						end

						return
					end

					pcall(v1051, p410 and t32.FpsCap or 60)
				end
			})
			p408:AddSlider("FpsCap", {
				Text = "FPS Cap",
				Min = 60,
				Max = 1000,
				Default = 240,
				Callback = function(p411)
					t32.FpsCap = p411

					local v1052 = v889()

					if v1052 and t66.fpsOn then
						pcall(v1052, p411)
					end
				end
			})
		end)
		v897("Server", "Server", function(p412)
			p412:AddButton({
				Text = "Rejoin",
				Func = v888
			})
			p412:AddButton({
				Text = "Server Hop",
				Func = function()
					task.spawn(function()
						if not v882(false) then
							v421("Server", "No other server found")
						end
					end)
				end
			})
			p412:AddButton({
				Text = "Join Smallest Server",
				Func = function()
					task.spawn(function()
						if not v882(true) then
							v421("Server", "No other server found")
						end
					end)
				end
			})
		end)
	end

	table.insert(NX.unloadHooks, v890)
	v359:CreateWindow({
		OnUnlocked = v916
	})
end