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

local function v17()
	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local UserInputService = game:GetService("UserInputService")
	local HttpService = game:GetService("HttpService")
	local LocalPlayer = Players.LocalPlayer
	local ok, result = pcall(function()
		return getgenv()
	end)
	local _G_ = ok and type(result) == "table" and result or _G

	if type(_G_.NEOX_SAFA_Unload) == "function" then
		pcall(_G_.NEOX_SAFA_Unload)
	end

	local t2 = {
		TITLE = "NEOX HUB - Shoot Arrows For Animals",
		LOGO = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
		DIR = "NEOX HUB/Shoot Arrows For Animals",
		Registry = {},
		Toggles = {},
		pickers = {},
		connections = {},
		unloadHooks = {},
		alerts = true,
		alive = true
	}
	local v27 = typeof(readfile) == "function" and typeof(writefile) == "function"

	v27 = v27 and typeof(isfile) == "function" and typeof(isfolder) == "function" and typeof(makefolder) == "function"

	local function v28(p1)
		if not v27 then
			return
		end

		pcall(function()
			if not isfolder("NeoxHub") then
				makefolder("NeoxHub")
			end

			writefile("NeoxHub/WindUI.lua", p1)
		end)
	end
	local function v29(p2)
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

	if v27 then
		pcall(function()
			if isfile("NeoxHub/WindUI.lua") then
				lua = readfile("NeoxHub/WindUI.lua")
			end
		end)
	end

	local v34 = v29(lua)

	if v34 then
		task.spawn(function()
			task.wait(15)

			local ok2, result2 = pcall(function()
				return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
			end)

			if ok2 then
				if type(result2) == "string" and #result2 > 10000 and result2 ~= lua then
					v28(result2)
				end
			end
		end)
	else
		local v37

		for i = 1, 4 do
			local ok2, result2 = pcall(function()
				return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
			end)
			local v41 = ok2 and v29(result2) or nil

			if v41 then
				v34 = v41
				v28(result2)

				break
			else
				v37 = ok2 and "bad source" or result2

				if i < 4 then
					task.wait(2)
				end
			end
		end

		if not v34 then
			error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v37), 0)
		end
	end

	t2.WindUI = v34
	pcall(function()
		v34:AddTheme({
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

	local t3 = {
		{
			"Home",
			"house"
		},
		{
			"Farming",
			"target",
			"Main"
		},
		{
			"Animals",
			"paw-print",
			"Main"
		},
		{
			"Sell",
			"badge-dollar-sign",
			"Main"
		},
		{
			"Shop",
			"shopping-cart",
			"Main"
		},
		{
			"Upgrades",
			"trending-up",
			"Main"
		},
		{
			"Events",
			"party-popper",
			"Main"
		},
		{
			"Rewards",
			"gift",
			"Main"
		},
		{
			"Player",
			"user",
			"Character"
		},
		{
			"Teleport",
			"map-pin",
			"Character"
		},
		{
			"Visuals",
			"eye",
			"Looks"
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
	local t4 = {}
	local t5 = {}
	local t6 = {
		AutoShoot = true,
		AutoTrain = true,
		AutoSell = true
	}

	local function title(p3)
		local v47 = tostring(p3 or "")

		return t5[v47] or v47
	end

	t2.title = title

	local t7 = {}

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
		Farming = {
			{
				"Status",
				"activity",
				true
			},
			{
				"Auto Shoot",
				"target",
				true
			},
			{
				"Auto Train",
				"dumbbell",
				true
			},
			{
				"Train And Shoot Cycle",
				"repeat",
				true
			}
		},
		Animals = {
			{
				"Garden",
				"fence",
				true
			},
			{
				"Eggs",
				"egg",
				true
			},
			{
				"Instant",
				"zap",
				true
			}
		},
		Sell = {
			{
				"Overview",
				"coins",
				true
			},
			{
				"Backpack",
				"package",
				true
			},
			{
				"Garden",
				"fence",
				true
			},
			{
				"Auto Sell",
				"repeat",
				true
			}
		},
		Shop = { {
			"Bows",
			"crosshair",
			true
		} },
		Upgrades = { {
			"Upgrades",
			"trending-up",
			true
		} },
		Events = { {
			"Harvest Festival",
			"wheat",
			true
		} },
		Rewards = { {
			"Auto Claim",
			"gift",
			true
		} },
		Player = {
			{
				"Movement",
				"footprints",
				true
			},
			{
				"Protection",
				"shield",
				true
			}
		},
		Teleport = {
			{
				"Places",
				"map",
				true
			},
			{
				"Players",
				"user-round",
				true
			}
		},
		Visuals = {
			{
				"World",
				"sun",
				true
			},
			{
				"Alerts",
				"bell",
				true
			}
		},
		Performance = { {
			"Performance",
			"gauge",
			true
		} },
		Server = {
			{
				"Server",
				"server",
				true
			},
			{
				"Utility",
				"wrench",
				true
			}
		}
	}) do
		for i, v2 in ipairs(v) do
			t7[k .. "/" .. v2[1]] = {
				order = i * 10,
				icon = v2[2],
				opened = v2[3] == true
			}
		end
	end

	local t8 = {}

	t8.__index = t8
	t2.boxes = {}
	t2.extraOrder = 500

	local function v54(p4)
		if p4.obj then
			return p4.obj
		end

		local Server = t2.tabs[p4.tabName] or t2.tabs.Server
		local v56 = t7[p4.tabName .. "/" .. p4.header]

		if not v56 then
			t2.extraOrder += 10
			v56 = {
				order = t2.extraOrder,
				opened = false
			}
		end

		local function v57(p5)
			local ok2, result2 = pcall(function()
				return Server:Section({
					Title = p4.header,
					Icon = p5,
					Box = true,
					BoxBorder = true,
					Opened = v56.opened,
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

		local icon = v56.icon and v57(v56.icon) or v57(nil)

		if icon then
			pcall(function()
				icon.ElementFrame.LayoutOrder = v56.order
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
		t8[v] = function(p6, p7)
			local v63 = v54(p6)
			local v64 = v63[v](v63, p7)

			if v == "Button" then
				pcall(function()
					local ButtonIcon = v64.UIElements and v64.UIElements.ButtonIcon

					if ButtonIcon then
						ButtonIcon.Visible = false
					end
				end)
			end

			return v64
		end
	end

	t2.section = function(p8, p9)
		if not t2.tabs[p8] then
			p8 = "Server"
		end

		local v66 = p8 .. "/" .. p9
		local obj = t2.boxes[v66]

		if not obj then
			obj = setmetatable({
				tabName = p8,
				header = p9
			}, t8)
			t2.boxes[v66] = obj
		end

		return obj
	end

	local u68

	t2.tabs = {}
	t2.order = {}

	local t9 = {
		Options = {},
		Toggles = {},
		NX = t2
	}

	local function notify(p10, p11, p12, p13)
		if not t2.alive then
			return
		end

		local v71 = tostring(p11 or "")

		if v71 == "" or not t2.alerts and not p13 then
			return
		end

		pcall(function()
			v34:Notify({
				Title = tostring(p10 or "NEOX HUB"),
				Content = v71,
				Duration = tonumber(p12) or 4,
				Icon = "bell"
			})
		end)
	end

	t2.notify = notify
	t9.Notify = function(p14, p15, p16, p17)
		notify("NEOX HUB", p16, p17)
	end
	t9.T = function(p18, p19)
		return p19
	end

	local function v72(p20)
		local t10 = {}

		if type(p20) == "table" then
			for k, v in pairs(p20) do
				if type(k) == "number" then
					t10[tostring(v)] = true
				elseif v == true then
					t10[tostring(k)] = true
				end
			end
		end

		return t10
	end
	local function v76(p21, p22)
		local t11 = {}
		local v78 = p22 or {}

		for _, v in ipairs(v78) do
			if p21[v] then
				t11[#t11 + 1] = v
			end
		end

		for k, v in pairs(p21) do
			if v and not table.find(t11, k) then
				t11[#t11 + 1] = k
			end
		end

		return t11
	end
	local function v83(p23, p24)
		p23.Value = p24

		if p23.building or not p23.Callback then
			return
		end

		local ok2, result2 = pcall(p23.Callback, p24)

		if not ok2 then
			v4("[NEOX HUB] " .. tostring(p23.Idx) .. ": " .. tostring(result2))
		end
	end
	local function v86(p25, p26)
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

	local t12 = {}

	t12.__index = t12
	t12.SetValue = function(p27, p28)
		local Type = p27.Type

		if Type == "Toggle" then
			local v93 = p28 == true

			if not v86(p27, v93) then
				v93 = false
			end

			p27.building = true
			pcall(function()
				p27.element:Set(v93)
			end)
			p27.building = false

			if not (p27.Value == v93 and p27.Initialized) then
				p27.Initialized = true
				v83(p27, v93)
			end
		elseif Type == "Slider" then
			local v94 = math.clamp(tonumber(p28) or p27.Default, p27.Min, p27.Max)

			p27.building = true
			pcall(function()
				p27.element:Set(v94)
			end)
			p27.building = false
			v83(p27, v94)
		elseif Type ~= "Dropdown" then
			local v95 = tostring(p28 or "")

			p27.building = true
			pcall(function()
				p27.element:Set(v95)
			end)
			p27.building = false
			v83(p27, v95)
		elseif p27.Multi then
			local v96 = v72(p28)

			p27.building = true
			pcall(function()
				p27.element:Select(v76(v96, p27.Values))
			end)
			p27.building = false
			v83(p27, v96)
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
			v83(p27, p28)
		end
	end
	t12.SetValues = function(p29, p30)
		local values = type(p30) == "table" and p30

		p29.Values = values or {}
		p29.building = true
		pcall(function()
			p29.element:Refresh(p29.Values)
		end)

		if p29.Multi then
			pcall(function()
				local element = p29.element

				element:Select(v76(p29.Value or {}, p29.Values))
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
	t12.Refresh = t12.SetValues
	t12.AddGuard = function(p31, p32)
		table.insert(p31.Guards, p32)

		return p31
	end
	t12.OnChanged = function(p33, p34)
		local Callback = p33.Callback

		local function callback(p35)
			if Callback then
				Callback(p35)
			end

			p34(p35)
		end

		p33.Callback = callback

		return p33
	end
	t12.AddKeyPicker = function(p36, p37, p38)
		if p36.Type == "Toggle" then
			if not p36.picker then
				p36.picker = {
					text = p36.title .. " Key",
					default = type(p38) == "table" and p38.Default or nil,
					toggle = p36,
					key = tostring(p37 or p36.Idx .. "Key")
				}
				t2.pickers[#t2.pickers + 1] = p36.picker

				return p36
			end
		end

		return p36
	end
	t12.Hide = function(p39)
		p39.Blocked = true

		if p39.Value == true then
			p39.building = true
			pcall(function()
				p39.element:Set(false)
			end)
			p39.building = false
			v83(p39, false)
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

			if box.count <= 0 and box.obj and box.obj ~= t2.tabs[box.tabName] then
				pcall(function()
					box.obj:Destroy()
				end)
			end
		end

		if t2.Registry[p39.Idx] then
			t2.Registry[p39.Idx] = nil

			local v102 = table.find(t2.order, p39.Idx)

			if v102 then
				table.remove(t2.order, v102)
			end
		end

		if p39.picker then
			local v103 = table.find(t2.pickers, p39.picker)

			if v103 then
				table.remove(t2.pickers, v103)
			end

			p39.picker = nil
		end
	end

	local function v104(p40, p41, p42, p43, p44)
		local idx = tostring(p42)

		p40.Idx = idx
		p40.Type = p41
		p40.Default = p43
		p40.Guards = {}

		if t2.Registry[idx] then
			local n1 = 2

			while t2.Registry[idx .. "#" .. n1] do
				n1 += 1
			end

			idx ..= "#" .. n1
		end

		t2.Registry[idx] = {
			key = idx,
			kind = p41,
			obj = p40,
			default = p43,
			nosave = p44 == true,
			order = #t2.order + 1
		}
		t2.order[#t2.order + 1] = idx
		t9.Options[p40.Idx] = p40

		if p41 == "Toggle" then
			t9.Toggles[p40.Idx] = p40
		end

		return p40
	end

	local t13 = {}

	t13.__index = t13
	t13.AddToggle = function(p45, p46, p47)
		local v108 = p47 or {}
		local obj = setmetatable({
			Value = false,
			Callback = v108.Callback,
			building = true,
			title = title(v108.Text),
			Initialized = true
		}, t12)

		v104(obj, "Toggle", p46, false, v108.NoSave)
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
					if not v86(obj, true) then
						obj.building = true
						pcall(function()
							obj.element:Set(false)
						end)
						obj.building = false
						obj.Value = false

						return
					end
				end

				v83(obj, value)
			end
		})
		obj.building = false
		obj.box = p45.tab
		p45.tab.count = (p45.tab.count or 0) + 1

		if t6[obj.Idx] then
			obj:AddKeyPicker(obj.Idx .. "Key")
		end

		return obj
	end
	t13.AddCheckbox = t13.AddToggle
	t13.AddSlider = function(p49, p50, p51)
		local v111 = p51 or {}
		local v112 = tonumber(v111.Min) or 0
		local v113 = tonumber(v111.Max) or 100
		local v114 = math.clamp(tonumber(v111.Default) or v112, v112, v113)
		local v115 = tonumber(v111.Rounding) or 0
		local v116 = v115 > 0 and 10 ^ (-v115) or 1
		local obj = setmetatable({
			Value = v114,
			Min = v112,
			Max = v113,
			Callback = v111.Callback,
			building = true,
			title = title(v111.Text)
		}, t12)

		v104(obj, "Slider", p50, v114, v111.NoSave)
		obj.element = p49.tab:Slider({
			Title = obj.title,
			Step = v116,
			Value = {
				Min = v112,
				Max = v113,
				Default = v114
			},
			Callback = function(p52)
				local v118 = tonumber(p52) or v114
				local v119

				if v115 > 0 then
					local v120 = 10 ^ v115

					v119 = math.floor(v118 * v120 + 0.5) / v120
				else
					v119 = math.floor(v118 + 0.5)
				end

				v83(obj, v119)
			end
		})
		obj.building = false
		obj.box = p49.tab
		p49.tab.count = (p49.tab.count or 0) + 1

		return obj
	end
	t13.AddDropdown = function(p53, p54, p55)
		local v121 = p55
		local v122 = v121 or {}
		local Values = type(v122.Values) == "table" and v122.Values or {}
		local v124 = v122.Multi == true
		local v125 = v124 and {} or nil
		local obj = setmetatable({
			Value = v125,
			Values = Values,
			Multi = v124,
			Callback = v122.Callback,
			building = true,
			title = title(v122.Text)
		}, t12)

		v104(obj, "Dropdown", p54, v124 and v76(v125, Values) or v125, v122.NoSave)

		local tab = p53.tab
		local v128 = tab
		local Dropdown = tab.Dropdown
		local t14 = {
			Title = obj.title,
			Values = Values,
			Value = v124 and v76(v125, Values) or v125,
			Multi = v124,
			AllowNone = v124 or nil
		}
		local searchBarEnabled = v122.Searchable == true or #Values > 10

		t14.SearchBarEnabled = searchBarEnabled or nil
		t14.Callback = function(p56)
			if v124 then
				v83(obj, v72(p56))
			else
				if type(p56) == "table" then
					p56 = p56.Title or p56[1]
				end

				v83(obj, p56)
			end
		end
		obj.element = Dropdown(v128, t14)
		obj.building = false
		obj.box = p53.tab
		p53.tab.count = (p53.tab.count or 0) + 1

		return obj
	end
	t13.AddInput = function(p57, p58, p59)
		local v132 = p59 or {}
		local v133 = tostring(v132.Default or "")
		local obj = setmetatable({
			Value = v133,
			Callback = v132.Callback,
			building = true,
			title = title(v132.Text)
		}, t12)

		v104(obj, "Input", p58, v133, v132.NoSave)
		obj.element = p57.tab:Input({
			Title = obj.title,
			Value = v133,
			Placeholder = v132.Placeholder or v132.Numeric and "Number" or "",
			Callback = function(p60)
				local v135 = tostring(p60 or "")

				if v132.Numeric and v135 ~= "" and not tonumber(v135) then
					return
				end

				v83(obj, v135)
			end
		})
		obj.building = false
		obj.box = p57.tab
		p57.tab.count = (p57.tab.count or 0) + 1

		return obj
	end

	local function v136(p61, p62)
		local v137 = p62 or {}

		p61.tab.count = (p61.tab.count or 0) + 1

		local v138 = title(v137.Text)
		local Func = v137.Func or v137.Callback

		pcall(function()
			p61.tab:Button({
				Title = v138,
				Callback = function()
					if type(Func) ~= "function" then
						return
					end

					local ok2, result2 = pcall(Func)

					if not ok2 then
						v4("[NEOX HUB] " .. v138 .. ": " .. tostring(result2))
					end
				end
			})
		end)

		return setmetatable({}, {
			__index = {
				AddButton = function(p63, p64)
					return v136(p61, p64)
				end
			}
		})
	end

	t13.AddButton = function(p65, p66)
		return v136(p65, p66)
	end
	t13.AddParagraph = function(p67, p68)
		local v142 = p68 or {}
		local u143
		local u144 = tostring(v142.Content or v142.Desc or "")

		p67.tab.count = (p67.tab.count or 0) + 1
		pcall(function()
			u143 = p67.tab:Paragraph({
				Title = tostring(v142.Title or ""),
				Desc = u144
			})
		end)

		local function v145(p69)
			local v146 = tostring(p69)

			if not u143 or v146 == u144 then
				return
			end

			u144 = v146
			pcall(function()
				u143:SetDesc(v146)
			end)
		end

		return {
			SetText = function(p70, p71)
				v145(p71)
			end,
			SetDesc = function(p72, p73)
				v145(p73)
			end,
			SetTitle = function(p74, p75)
				if u143 then
					pcall(function()
						u143:SetTitle(tostring(p75))
					end)
				end
			end
		}
	end
	t13.AddLabel = function(p76, p77)
		return p76:AddParagraph({
			Title = tostring(p77 or "")
		})
	end
	t13.AddDivider = function()
	end

	local function v147(p78)
		local v148 = t4[tostring(p78)]

		if v148 then
			return v148[1], v148[2]
		end

		return "Server", title(p78)
	end

	t2.card = function(p79, p80)
		return setmetatable({
			tab = t2.section(p79, p80)
		}, t13)
	end

	local t15 = {}

	t15.__index = t15

	local function addLeftGroupbox(p81, p82)
		local v151, v152 = v147(p82)

		return t2.card(v151, v152)
	end

	t15.AddLeftGroupbox = addLeftGroupbox
	t15.AddRightGroupbox = t15.AddLeftGroupbox

	local t16 = {}

	t16.__index = t16
	t16.AddTabSection = function()
	end
	t16.AddTab = function()
		return setmetatable({}, t15)
	end
	t16.AddSettingsTab = function()
		return setmetatable({}, t15)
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
	local t17 = {
		Namecall = function()
			local Api = compat.Api

			if Api.HookMetamethod then
				if Api.GetNamecallMethod then
					local proxy = newproxy(true)

					getmetatable(proxy).__index = function()
						return "plain"
					end

					local v158 = Api.HookMetamethod(proxy, "__index", function()
						return "hooked"
					end)
					local v159 = type(v158) == "function" and proxy.probe == "hooked" and v158(proxy, "probe") == "plain"

					return v159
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

			local function v162()
				n2 += 1
			end

			local connection = BindableEvent.Event:Connect(v162)

			for _, v in ipairs(compat.Api.GetConnections(BindableEvent.Event)) do
				if v.Function == v162 then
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
			local v166 = t17[p84]

			if not v166 then
				return nil
			end

			local thread = coroutine.create(v166)
			local v168, v169 = coroutine.resume(thread)
			local v170 = v168 and coroutine.status(thread) == "dead" and v169 == true

			if coroutine.status(thread) == "suspended" then
				pcall(coroutine.close, thread)
			end

			rawset(p83, p84, v170)

			return v170
		end
	})
	compat.Has = function(p85)
		local v171 = type(p85) == "table" and p85

		v171 = v171 or { p85 }

		for _, v in ipairs(v171) do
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

		local u174 = p88

		pcall(function()
			local v175 = compat.Api.NewCClosure(p88)

			if type(v175) == "function" then
				u174 = v175
			end
		end)

		local ok2, result2 = pcall(compat.Api.HookMetamethod, p86, p87, u174)

		if not ok2 or type(result2) ~= "function" then
			return nil
		end

		local function v178()
			compat.Api.HookMetamethod(p86, p87, result2)
		end

		table.insert(compat.Restores, v178)

		local function v179()
			local v180 = table.find(compat.Restores, v178)

			if not v180 then
				return
			end

			table.remove(compat.Restores, v180)
			pcall(v178)
		end

		return result2, v179
	end
	compat.RestoreAll = function()
		for i = #compat.Restores, 1, -1 do
			pcall(compat.Restores[i])
		end

		table.clear(compat.Restores)
	end

	local function v182(p89)
		if type(p89) == "string" then
			return t9.Options[p89]
		end

		return p89
	end

	compat.NeedCap = function(p90, p91)
		local v183 = v182(p90)

		if type(v183) == "table" and v183.Hide then
			if not compat.Has(p91) then
				v183:Hide()
			end
		end
	end
	compat.Block = function(p92)
		local v184 = v182(p92)

		if type(v184) == "table" and v184.Hide then
			v184:Hide()
		end
	end
	t9.Compat = compat
	table.insert(t2.unloadHooks, compat.RestoreAll)
	t9.Every = function(p93, p94, p95)
		task.spawn(function()
			while t2.alive do
				pcall(p95)
				task.wait(p94)
			end
		end)
	end
	t9.OnUnload = function(p96, p97)
		table.insert(t2.unloadHooks, 1, p97)
	end
	t9.Unload = function()
		t2.unload()
	end
	t9.LoadAutoloadConfig = function()
	end

	local function connect(p98, p99)
		local connection = p98:Connect(p99)

		t2.connections[#t2.connections + 1] = connection

		return connection
	end

	t2.connect = connect
	t9.CreateWindow = function(p100, p101)
		pcall(function()
			if type(getthreadidentity) == "function" and type(setthreadidentity) == "function" then
				if getthreadidentity() < 3 then
					setthreadidentity(8)
				end
			end
		end)
		u68 = v34:CreateWindow({
			Title = t2.TITLE,
			Icon = t2.LOGO,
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
		t2.Window = u68
		pcall(function()
			u68:SetToggleKey(Enum.KeyCode.RightControl)
		end)
		pcall(function()
			v34:SetNotificationLower(true)
		end)

		local t18 = {}
		local v188, v189, v190 = ipairs(t3)
		local v191 = geniter(v188, v189, v190)
		local v192 = table.pack(v191())

		if v192[1] then
			local v193 = v192[3]
			local v194 = v193[3]
			local v195 = u68
			local ok2, result2

			if v194 then
				if t18[v194] == nil then
					ok2, result2 = pcall(function()
						return u68:Section({
							Title = v194,
							Opened = true
						})
					end)

					local v198 = ok2 and type(result2) == "table" and type(result2.Tab) == "function" and result2 or false

					t18[v194] = v198
				end

				local v199 = t18[v194] or u68

				v195 = v199
			end

			while true do
				local ok3, result3 = pcall(function()
					return v195:Tab({
						Title = v193[1],
						Icon = v193[2]
					})
				end)

				if not ok3 or type(result3) ~= "table" then
					ok3, result3 = pcall(function()
						return v195:Tab({
							Title = v193[1]
						})
					end)
				end

				if not ok3 or type(result3) ~= "table" then
					result3 = u68:Tab({
						Title = v193[1]
					})
				end

				t2.tabs[v193[1]] = result3

				local v202 = table.pack(v191())

				if not v202[1] then
					break
				end

				v193 = v202[3]
				v194 = v193[3]
				v195 = u68

				if v194 then
					if t18[v194] == nil then
						ok2, result2 = pcall(function()
							return u68:Section({
								Title = v194,
								Opened = true
							})
						end)
						t18[v194] = ok2 and type(result2) == "table" and type(result2.Tab) == "function" and result2 or false
					end

					v195 = t18[v194] or u68
				end
			end
		end

		pcall(function()
			u68:OnDestroy(function()
				t2.windowGone = true

				if t2.unload then
					t2.unload()
				end
			end)
		end)
		t9.Window = setmetatable({}, t16)

		if type(p101) == "table" and type(p101.OnUnlocked) == "function" then
			local u203 = false

			task.spawn(function()
				local ok2, result2 = pcall(p101.OnUnlocked)

				if not ok2 then
					v4("[NEOX HUB] " .. tostring(result2))
				end

				u203 = true
			end)

			local v206 = os.clock() + 3

			while true do
				if not u203 then
					if os.clock() < v206 then
						task.wait()

						continue
					end

					break
				end

				break
			end
		end

		t9:Finish()

		return t9.Window
	end

	local t19 = {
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

	t9.Finish = function()
		local function v208(p102, p103)
			notify(p102, p103, 3, true)
		end

		local t20 = {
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
				local v212 = ok2 and result2 or nil

				return v212
			end,
			dur = function(p105)
				local v213 = math.max(0, math.floor(p105))

				if v213 < 60 then
					return v213 .. "s"
				end

				if v213 < 3600 then
					return string.format("%dm %ds", v213 // 60, v213 % 60)
				end

				if v213 < 86400 then
					return string.format("%dh %dm", v213 // 3600, v213 % 3600 // 60)
				end

				return string.format("%dd %dh", v213 // 86400, v213 % 86400 // 3600)
			end
		}

		t20.isPremium = function()
			local neoxKeyType = t20.genv("NEOX_KEY_TYPE")

			return neoxKeyType == "lifetime" or neoxKeyType == "1month"
		end
		t20.keyType = function()
			local neoxKeyType = t20.genv("NEOX_KEY_TYPE")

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
		t20.timeLeft = function()
			if t20.genv("NEOX_KEY_IS_LIFETIME") then
				return "Never"
			end

			local neoxKeyExpiry = t20.genv("NEOX_KEY_EXPIRY")

			if type(neoxKeyExpiry) ~= "number" then
				return "Unknown"
			end

			local v217 = math.floor(neoxKeyExpiry - os.time())

			if v217 <= 0 then
				return "Expired"
			end

			return t20.dur(v217)
		end
		t20.expiresOn = function()
			if t20.genv("NEOX_KEY_IS_LIFETIME") then
				return "Never"
			end

			local neoxKeyExpiry = t20.genv("NEOX_KEY_EXPIRY")

			if type(neoxKeyExpiry) == "number" then
				return os.date("%Y-%m-%d %H:%M", neoxKeyExpiry)
			end

			return "Unknown"
		end
		t20.field = function(p106, p107, p108)
			return string.format("<font color=\"rgb(%d,%d,%d)\">%s:</font> %s", math.floor(p108.R * 255), math.floor(p108.G * 255), math.floor(p108.B * 255), p106, tostring(p107))
		end
		t20.copy = function(p109, p110, p111)
			local setclipboard_ = setclipboard or toclipboard

			if type(setclipboard_) == "function" and pcall(setclipboard_, p109) then
				v208("Copied", p110)
			else
				v208("NEOX HUB", p111 or p109)
			end
		end
		t20.put = function(p112, p113, p114)
			if p112 then
				if t20.cache[p113] ~= p114 then
					t20.cache[p113] = p114
					pcall(function()
						p112:SetDesc(p114)
					end)
				end
			end
		end
		t20.executor = "Unknown"
		pcall(function()
			if type(identifyexecutor) == "function" then
				local v220, v221 = identifyexecutor()

				if type(v220) == "string" and v220 ~= "" then
					t20.executor = type(v221) == "string" and v221 ~= "" and v220 .. " " .. v221 or v220
				end
			end
		end)

		local Home = t2.section("Home", "Membership")

		if t20.isPremium() then
			Home:Paragraph({
				Title = "NEOX HUB | PREMIUM ACTIVE",
				Desc = "Thank you for supporting NEOX HUB!\nNo ads, no key resets. Enjoy the match.",
				Image = t2.LOGO,
				ImageSize = 60
			})
		else
			Home:Paragraph({
				Title = "NEOX HUB | GO PREMIUM",
				Desc = "You are on the free 10 hour key.\n\n" .. "With Premium you get:\n" .. "  - No ads, no new key every 10 hours\n" .. "  - Play all night without your key running out\n" .. "  - Monthly or Lifetime (never expires)\n" .. "  - You support new features and fixes\n\n" .. "Get it at: " .. t20.PREMIUM_URL,
				Image = t2.LOGO,
				ImageSize = 60
			})
			Home:Button({
				Title = "Copy Premium Link",
				Callback = function()
					t20.copy("https://" .. t20.PREMIUM_URL, "Premium link copied! Paste it in your browser.", "Go to " .. t20.PREMIUM_URL)
				end
			})
		end

		local Home2 = t2.section("Home", "Account")

		connect(RunService.Heartbeat, function()
			t20.frames += 1

			local now = os.clock()

			if now - t20.fpsAt >= 1 then
				t20.fps = t20.frames
				t20.frames = 0
				t20.fpsAt = now
			end
		end)
		t20.sessionDesc = function()
			local field = t20.field
			local color3 = Color3.fromRGB(100, 230, 160)
			local color32 = Color3.fromRGB(120, 180, 255)
			local color33 = Color3.fromRGB(160, 165, 180)
			local color34 = Color3.fromRGB(255, 175, 90)
			local v230 = tostring(game.JobId)

			if #v230 > 18 then
				v230 = string.sub(v230, 1, 18) .. "..."
			end

			local neoxKeyUsageCount = t20.genv("NEOX_KEY_USAGE_COUNT")
			local neoxKeyDiscord = t20.genv("NEOX_KEY_DISCORD")
			local neoxActiveHwid = t20.genv("NEOX_ACTIVE_HWID")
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
			local Executor = field("Executor", t20.executor, color3)
			local Game = field("Game", "Shoot Arrows For Animals [" .. tostring(game.PlaceId) .. "]", color32)
			local Server = field("Server", v230, color33)
			local Players2 = field("Players", #Players:GetPlayers() .. "/" .. tostring(Players.MaxPlayers), color33)
			local sessionTime = field("Session time", t20.dur(os.clock() - t20.start), color34)
			local keyType = field("Key Type", t20.keyType(), color32)
			local timeLeft = field("Time Left", t20.timeLeft(), color34)
			local expiresOn = field("Expires On", t20.expiresOn(), color33)
			local Usage = field("Usage", type(neoxKeyUsageCount) == "number" and tostring(neoxKeyUsageCount) or "-", color33)
			local Discord = field("Discord", type(neoxKeyDiscord) == "string" and neoxKeyDiscord ~= "" and neoxKeyDiscord or "Not Linked", color32)
			local v248 = field
			local s3 = "HWID"
			local v250 = type(neoxActiveHwid) == "string" and #neoxActiveHwid >= 4 and "****" .. string.sub(neoxActiveHwid, -4) or "Unknown"

			return User .. "\n" .. Executor .. "\n" .. Game .. "\n" .. Server .. "\n" .. Players2 .. "\n" .. sessionTime .. "\n" .. keyType .. "\n" .. timeLeft .. "\n" .. expiresOn .. "\n" .. Usage .. "\n" .. Discord .. "\n" .. v248(s3, v250, color33) .. "\n" .. field("Ping", s1, color3) .. "\n" .. field("FPS", tostring(t20.fps), color3) .. "\n" .. field("Account Age", s2, color33)
		end
		t20.session = Home2:Paragraph({
			Title = "Session",
			Desc = t20.sessionDesc()
		})
		t2.section("Home", "Community"):Button({
			Title = "Copy Discord Invite",
			Callback = function()
				t20.copy(t20.DISCORD, "Discord invite has been copied to your clipboard.", "neoxsoftworks.eu/discord")
			end
		})
		task.spawn(function()
			while t2.alive do
				task.wait(1)

				if not t2.alive then
					break
				end

				if not u68 or not u68.Closed then
					pcall(function()
						t20.put(t20.session, "session", t20.sessionDesc())
					end)
				end
			end
		end)
		task.spawn(function()
			if t20.isPremium() then
				return
			end

			task.wait(20)

			local t21 = {}
			local now = os.clock()

			local function v253(p115, p116, p117)
				if t21[p115] then
					return
				end

				t21[p115] = true
				v208(p116, p117 .. "\nCopy the link in Home > Copy Premium Link.")
			end

			while t2.alive do
				local neoxKeyExpiry = t20.genv("NEOX_KEY_EXPIRY")
				local v255 = type(neoxKeyExpiry) == "number" and math.floor(neoxKeyExpiry - os.time()) or nil

				if v255 and v255 > 0 then
					if v255 <= 900 then
						v253("15m", "Key Expiring Soon", "Your free key ends in about " .. math.max(1, math.floor(v255 / 60)) .. " minutes. Premium never stops your session.")
					elseif v255 <= 3600 then
						v253("60m", "Key Ends In 1 Hour", "Your free key has about 1 hour left. With Premium you never need a new key.")
					end
				end

				if os.clock() - now >= 1800 then
					v253("play", "Nice Session!", "You've been playing for 30+ minutes. Premium keeps it going all night with no key resets.")
				end

				task.wait(30)
			end
		end)

		local Settings = t2.card("Settings", "Appearance")
		local t22 = {}

		pcall(function()
			local t23 = {}

			for k, v in pairs(v34:GetThemes()) do
				local v261 = type(k) == "string" and k

				v261 = v261 or type(v) == "string" and v
				v261 = v261 or type(v) == "table" and v.Name or nil

				if not (type(v261) ~= "string" or t23[v261]) then
					t23[v261] = true
					table.insert(t22, v261)
				end
			end
		end)
		table.sort(t22)

		local v262 = table.find(t22, "NEOX")

		if v262 then
			table.remove(t22, v262)
		end

		table.insert(t22, 1, "NEOX")
		Settings:AddDropdown("NX_Theme", {
			Text = "Theme",
			Values = t22,
			Default = 1,
			Callback = function(p118)
				pcall(function()
					v34:SetTheme(p118)
				end)
			end
		})
		Settings:AddToggle("NX_SeeThrough", {
			Text = "See-Through Window",
			Default = false,
			Callback = function(p119)
				pcall(function()
					u68:ToggleTransparency(p119)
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
					u68:SetUIScale(p120)
				end)
			end
		})

		local Settings2 = t2.card("Settings", "Menu")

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
				local v264 = Enum.KeyCode[tostring(p121)]

				if v264 then
					pcall(function()
						u68:SetToggleKey(v264)
					end)
				end
			end
		})
		Settings2:AddToggle("NX_HideAlerts", {
			Text = "Hide Pop-up Alerts",
			Default = false,
			Callback = function(p122)
				t2.alerts = not p122
			end
		})

		if #t2.pickers > 0 then
			local Settings3 = t2.card("Settings", "Keybinds")

			for _, picker in ipairs(t2.pickers) do
				local v268 = table.clone(t19)
				local default = type(picker.default) == "string" and picker.default ~= "" and picker.default or "None"

				if not table.find(v268, default) then
					table.insert(v268, 2, default)
				end

				picker.bound = default ~= "None" and default or nil
				Settings3:AddDropdown(picker.key, {
					Text = picker.text,
					Values = v268,
					Default = default,
					Callback = function(p123)
						local bound = p123 and p123 ~= "None" and p123

						picker.bound = bound or nil
					end
				})
			end

			connect(UserInputService.InputBegan, function(p124, p125)
				if not p125 and t2.alive then
					if p124.UserInputType == Enum.UserInputType.Keyboard then
						local Name = p124.KeyCode.Name

						for _, picker in ipairs(t2.pickers) do
							if picker.bound == Name and picker.toggle and not picker.toggle.Blocked then
								picker.toggle:SetValue(not picker.toggle.Value)
							end
						end

						return
					end
				end
			end)
		end

		local Settings3 = t2.card("Settings", "About")

		Settings3.tab:Paragraph({
			Title = t2.TITLE,
			Desc = "Toggle the window with the key selected above (default: RightControl).",
			Image = t2.LOGO,
			ImageSize = 40
		})
		Settings3.tab:Button({
			Title = "Unload NEOX HUB",
			Callback = function()
				t2.unload()
			end
		})

		local t24 = {
			current = nil,
			savedAt = nil,
			savedText = nil,
			selected = nil,
			typed = "",
			importText = "",
			autoSave = false,
			resetArmed = 0,
			building = true,
			PROFILES = t2.DIR .. "/profiles",
			AUTOLOAD = t2.DIR .. "/autoload.txt"
		}

		t24.canFiles = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
		t24.ensureFolders = function()
			if type(makefolder) ~= "function" then
				return false
			end

			for _, v in ipairs({
				"NEOX HUB",
				t2.DIR,
				t24.PROFILES
			}) do
				pcall(function()
					if type(isfolder) ~= "function" or not isfolder(v) then
						makefolder(v)
					end
				end)
			end

			return true
		end
		t24.clean = function(p126)
			return (string.gsub(string.gsub(string.gsub(tostring(p126 or ""), "[^%w%-_ ]", ""), "^%s+", ""), "%s+$", ""))
		end
		t24.path = function(p127)
			return t24.PROFILES .. "/" .. p127 .. ".json"
		end
		t24.list = function()
			local t25 = {}

			if type(listfiles) ~= "function" then
				return t25
			end

			local ok2, result2 = pcall(listfiles, t24.PROFILES)

			if not ok2 or type(result2) ~= "table" then
				return t25
			end

			for _, v in ipairs(result2) do
				local v283 = string.match(tostring(v), "([^/\\]+)%.json$")

				if v283 then
					table.insert(t25, v283)
				end
			end

			table.sort(t25)

			return t25
		end

		local function v284(p128)
			local Value = p128.obj.Value

			if p128.kind == "Color" then
				local ok2, result2 = pcall(function()
					return Value:ToHex()
				end)
				local v288 = ok2 and result2 or nil

				return v288
			end

			if p128.kind ~= "Dropdown" or not p128.obj.Multi then
				local kind = type(Value)

				if kind ~= "boolean" and kind ~= "number" then
					if kind ~= "string" then
						return nil
					end
				end

				return Value
			end

			local t26 = {}
			local v291 = type(Value) == "table" and Value or {}

			for k, v in pairs(v291) do
				if v then
					t26[#t26 + 1] = tostring(k)
				end
			end

			table.sort(t26)

			return t26
		end

		t24.payload = function()
			local t27 = {}

			for _, v in ipairs(t2.order) do
				local v297 = t2.Registry[v]
				local v298 = not v297.nosave and v284(v297) or nil

				if v298 ~= nil then
					t27[v] = {
						kind = v297.kind,
						value = v298
					}
				end
			end

			return t27
		end

		local t28 = {
			Input = 1,
			Dropdown = 2,
			Slider = 3,
			Color = 4,
			Toggle = 5
		}

		t24.apply = function(p129)
			if type(p129) ~= "table" then
				return 0
			end

			local t29 = {}

			for k, v in pairs(p129) do
				local v303 = t2.Registry[k]

				if v303 and not v303.nosave and type(v) == "table" and v.value ~= nil then
					table.insert(t29, {
						entry = v303,
						value = v.value
					})
				end
			end

			table.sort(t29, function(p130, p131)
				local v304 = t28[p130.entry.kind] or 6
				local v305 = t28[p131.entry.kind] or 6

				if v304 == v305 then
					return p130.entry.order < p131.entry.order
				end

				return v304 < v305
			end)

			local n3 = 0

			for _, v in ipairs(t29) do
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
		t24.encode = function(p132)
			local function v309()
				return HttpService:JSONEncode(p132)
			end

			local ok2, result2 = pcall(v309)
			local v312 = ok2 and result2 or nil

			return v312
		end
		t24.decode = function(p133)
			local ok2, result2 = pcall(function()
				return HttpService:JSONDecode(p133)
			end)
			local v315 = ok2 and result2 or nil

			return v315
		end
		t24.ago = function(p134)
			if not p134 then
				return "never"
			end

			local v316 = math.max(0, math.floor(os.clock() - p134))

			if v316 < 60 then
				return v316 .. "s ago"
			end

			if v316 < 3600 then
				return math.floor(v316 / 60) .. "m ago"
			end

			return math.floor(v316 / 3600) .. "h ago"
		end
		t24.autoName = function()
			if not t24.canFiles then
				return nil
			end

			local ok2, result2 = pcall(isfile, t24.AUTOLOAD)

			if not ok2 or not result2 then
				return nil
			end

			local ok3, result3 = pcall(readfile, t24.AUTOLOAD)
			local v321 = ok3 and t24.clean(result3) or ""

			return v321 ~= "" and v321 or nil
		end
		t24.status = function()
			if not t24.statusRef then
				return
			end

			local v323 = "Current: " .. (t24.current or "none loaded")
			local v324 = "Last saved: " .. t24.ago(t24.savedAt)
			local autoLoad = t24.autoName() or "off"
			local t30 = {
				v323,
				v324,
				"Auto load: " .. autoLoad
			}

			if not t24.canFiles then
				t30 = {
					"Your executor cannot save files.",
					"Use Export / Import with the clipboard instead."
				}
			end

			pcall(function()
				t24.statusRef:SetDesc(table.concat(t30, "\n"))
			end)
		end
		t24.refresh = function(p135)
			if not t24.drop then
				return
			end

			local v326 = t24.list()

			pcall(function()
				t24.drop:Refresh(v326)
			end)

			if p135 and table.find(v326, p135) then
				t24.selected = p135
				pcall(function()
					t24.drop:Select(p135)
				end)
			end
		end
		t24.save = function(p136, p137)
			local v327 = t24.clean(p136)

			if v327 == "" then
				v208("Config", "Type a config name first.")

				return false
			end

			local v328 = t24.encode(t24.payload())

			if t24.canFiles and v328 and t24.ensureFolders() then
				if pcall(writefile, t24.path(v327), v328) then
					local now = os.clock()

					t24.current = v327
					t24.savedAt = now
					t24.savedText = v328

					if not p137 then
						v208("Config Saved", "Saved as \"" .. v327 .. "\".")
					end

					t24.refresh(v327)
					t24.status()

					return true
				end
			end

			v208("Save Failed", t24.canFiles and "Could not write the config file." or "Your executor does not support saving files.")

			return false
		end
		t24.load = function(p138, p139)
			local v330 = t24.clean(p138)
			local ok2, result2 = pcall(readfile, t24.path(v330))
			local v333 = ok2 and t24.decode(result2) or nil

			if type(v333) ~= "table" then
				if not p139 then
					v208("Load Failed", "Could not read \"" .. v330 .. "\".")
				end

				return false
			end

			local v334 = t24.apply(v333)

			t24.current = v330
			t24.savedText = t24.encode(t24.payload())

			if not p139 then
				v208("Config Loaded", "\"" .. v330 .. "\": applied " .. v334 .. " settings.")
			end

			t24.status()

			return true, v334
		end

		local function v335()
			if t24.selected then
				return true
			end

			v208("Config", "Pick a config in Select Config first.")

			return false
		end

		t24.statusRef = t2.section("Config", "Status"):Paragraph({
			Title = "Profile Status",
			Desc = ""
		})

		local Config = t2.section("Config", "My Configs")

		t24.drop = Config:Dropdown({
			Title = "Select Config",
			Values = t24.list(),
			Value = nil,
			Callback = function(p140)
				local v337 = type(p140) == "table" and p140[1]
				local v338 = v337 or p140

				t24.selected = v338 and t24.clean(v338) or nil
			end
		})
		Config:Input({
			Title = "Config Name",
			Value = "",
			Placeholder = "e.g. Main",
			Callback = function(p141)
				t24.typed = tostring(p141 or "")
			end
		})
		Config:Button({
			Title = "Save As New / Update",
			Callback = function()
				local selected = t24.clean(t24.typed)

				if selected == "" then
					selected = t24.selected or ""
				end

				t24.save(selected)
			end
		})
		Config:Button({
			Title = "Load Selected",
			Callback = function()
				if v335() then
					t24.load(t24.selected)
				end
			end
		})
		Config:Button({
			Title = "Overwrite Selected",
			Callback = function()
				if v335() then
					t24.save(t24.selected)
				end
			end
		})
		Config:Button({
			Title = "Rename Selected",
			Callback = function()
				if not v335() then
					return
				end

				local selected = t24.selected
				local v341 = t24.clean(t24.typed)

				if v341 == "" or v341 == selected then
					v208("Config", "Type the new name in Config Name first.")

					return
				end

				local ok2, result2 = pcall(readfile, t24.path(selected))

				if ok2 and type(result2) == "string" then
					if pcall(writefile, t24.path(v341), result2) then
						if type(delfile) == "function" then
							pcall(delfile, t24.path(selected))
						end

						if t24.autoName() == selected then
							pcall(writefile, t24.AUTOLOAD, v341)
						end

						if t24.current == selected then
							t24.current = v341
						end

						v208("Config", "Renamed to \"" .. v341 .. "\".")
						t24.refresh(v341)
						t24.status()

						return
					end
				end

				v208("Rename Failed", "Could not rename that config.")
			end
		})
		Config:Button({
			Title = "Delete Selected",
			Callback = function()
				if not v335() then
					return
				end

				local selected = t24.selected
				local ok2, result2 = pcall(isfile, t24.path(selected))

				if not t24.canFiles or type(delfile) ~= "function" or not ok2 or not result2 then
					v208("Delete Failed", "Could not delete that config.")

					return
				end

				pcall(delfile, t24.path(selected))

				if t24.autoName() == selected then
					pcall(delfile, t24.AUTOLOAD)
				end

				if t24.current == selected then
					t24.current = nil
				end

				v208("Config", "Deleted \"" .. selected .. "\".")
				t24.selected = nil
				t24.refresh()
				t24.status()
			end
		})

		local Config2 = t2.section("Config", "Automatic")

		Config2:Toggle({
			Title = "Auto Load Selected Config On Start",
			Value = t24.autoName() ~= nil,
			Callback = function(p142)
				if t24.building then
					return
				end

				if p142 and t24.autoName() and not t24.selected and not t24.current then
					return
				end

				if p142 then
					local selected = t24.selected or t24.current

					if not selected then
						v208("Config", "Pick or save a config first, then turn this on.")

						return
					end

					t24.ensureFolders()
					pcall(writefile, t24.AUTOLOAD, selected)
					v208("Config", "\"" .. selected .. "\" will load when the script starts.")
				elseif t24.canFiles and type(delfile) == "function" then
					pcall(delfile, t24.AUTOLOAD)
				end

				t24.status()
			end
		})
		Config2:Toggle({
			Title = "Auto Save Current Config",
			Value = false,
			Callback = function(p143)
				if t24.building then
					return
				end

				t24.autoSave = p143 == true

				if t24.autoSave and not t24.current then
					v208("Config", "Load or save a config first; auto save keeps that one up to date.")
				end
			end
		})

		local Config3 = t2.section("Config", "Clipboard")

		Config3:Button({
			Title = "Export Settings To Clipboard",
			Callback = function()
				local v350 = t24.encode(t24.payload())
				local setclipboard_ = setclipboard or toclipboard

				if not v350 or type(setclipboard_) ~= "function" or not pcall(setclipboard_, v350) then
					v208("Export Failed", "Your executor does not support the clipboard.")

					return
				end

				v208("Exported", "Settings copied to clipboard.")
			end
		})
		Config3:Input({
			Title = "Paste Settings",
			Value = "",
			Placeholder = "Paste exported settings here",
			Callback = function(p144)
				local v352 = p144

				t24.importText = tostring(v352 or "")
			end
		})
		Config3:Button({
			Title = "Import Pasted Settings",
			Callback = function()
				local v353 = string.match(tostring(t24.importText or ""), "^%s*(.-)%s*$")

				if v353 == "" then
					v208("Import Failed", "Paste exported settings into the box first.")

					return
				end

				local v354 = t24.decode(v353)

				if type(v354) ~= "table" then
					v208("Import Failed", "That is not valid exported settings.")

					return
				end

				local v355 = t24.apply(v354)

				if v355 == 0 then
					v208("Import Failed", "Nothing in there matched this script.")

					return
				end

				v208("Imported", "Applied " .. v355 .. " settings. Save them as a config to keep them.")
			end
		})
		t2.section("Config", "Reset"):Button({
			Title = "Reset All Settings To Default",
			Callback = function()
				if os.clock() - t24.resetArmed > 4 then
					t24.resetArmed = os.clock()
					v208("Reset", "Tap again within 4 seconds to reset every setting to default.")

					return
				end

				t24.resetArmed = 0

				local t31 = {}

				for _, v in ipairs(t2.order) do
					local v359 = t2.Registry[v]

					if not (v359.default == nil or v359.nosave) then
						local default = v359.default

						if v359.kind == "Color" then
							local ok2, result2 = pcall(function()
								return default:ToHex()
							end)

							default = ok2 and result2 or nil
						end

						if default ~= nil then
							t31[v] = {
								kind = v359.kind,
								value = default
							}
						end
					end
				end

				local v363 = t24.apply(t31)

				t24.current = nil
				t24.status()
				v208("Reset", "Reset " .. v363 .. " settings to default.")
			end
		})
		t24.building = false
		t24.status()
		task.spawn(function()
			while t2.alive do
				task.wait(60)

				if not t2.alive then
					break
				end

				if not t24.autoSave then
					t24.status()

					continue
				end

				if not t24.current or not t24.canFiles then
					t24.status()

					continue
				end

				local exitTo

				repeat
					local v365 = t24.encode(t24.payload())

					if v365 and v365 ~= t24.savedText then
						t24.save(t24.current, true)
					end

					exitTo = nil

					while true do
						t24.status()

						if not t2.alive then
							break
						end

						task.wait(60)

						if not t2.alive then
							break
						end

						if not t24.autoSave or not t24.current or not t24.canFiles then
							continue
						end

						exitTo = 1

						break
					end
				until exitTo ~= 1

				return
			end
		end)
		pcall(function()
			u68:SelectTab(1)
		end)
		v208(t2.TITLE, "Loaded Successfully! Press RightControl to hide or show the menu.")
		task.delay(1, function()
			if not t2.alive then
				return
			end

			local v366 = t24.autoName()

			if not v366 then
				return
			end

			local v367, v368 = t24.load(v366, true)

			if v367 then
				t24.refresh(v366)
				v208("Config Auto-Loaded", "\"" .. v366 .. "\": applied " .. tostring(v368) .. " settings.")
			end
		end)
	end
	t2.unload = function()
		if not t2.alive then
			return
		end

		for _, v in ipairs(t2.order) do
			local v371 = t2.Registry[v]

			if v371.kind == "Toggle" and v371.obj.Value == true and v371.default ~= true then
				pcall(function()
					v371.obj:SetValue(false)
				end)
			end
		end

		for _, unloadHook in ipairs(t2.unloadHooks) do
			pcall(unloadHook)
		end

		t2.alive = false

		for _, connection in ipairs(t2.connections) do
			pcall(function()
				connection:Disconnect()
			end)
		end

		table.clear(t2.connections)

		if not t2.windowGone then
			t2.windowGone = true
			pcall(function()
				u68:Destroy()
			end)
		end

		if _G_.NEOX_SAFA_Unload == t2.unload then
			_G_.NEOX_SAFA_Unload = nil
		end
	end
	_G_.NEOX_SAFA_Unload = t2.unload

	return t9
end

local v376 = v17()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")
local GuiService = game:GetService("GuiService")
local NX = v376.NX
local LocalPlayer = Players.LocalPlayer
local t32 = {
	alive = true,
	markers = {},
	fxHidden = {},
	noclipParts = {},
	blocked = {},
	tried = {},
	phase = "shoot",
	phaseSince = os.clock(),
	cycleShots = 0,
	holding = false,
	lastComplete = 0,
	stats = {
		shots = 0,
		caught = 0,
		sold = 0,
		placed = 0,
		upgrades = 0,
		bows = 0,
		claims = 0,
		taps = 0,
		hatched = 0,
		crafted = 0,
		lucky = 0,
		arrows = 0,
		secret = 0
	}
}
local t33 = {
	autoShoot = false,
	aimArea = false,
	areaPick = nil,
	autoLucky = false,
	autoTrain = false,
	autoTap = false,
	cycleShots = 10,
	cycleTrain = 60,
	trainToArea = false,
	autoPlace = false,
	autoHatch = false,
	autoSecret = false,
	autoSell = false,
	sellAt = 5,
	keepFull = false,
	sellMutated = false,
	autoSellRarity = false,
	sellRarities = {},
	invPick = {},
	gardenPick = {},
	bowPick = nil,
	autoBow = false,
	autoBench = false,
	autoFence = false,
	autoCraft = false,
	autoFestClaim = false,
	autoArrow = false,
	autoDaily = false,
	autoGifts = false,
	autoSpin = false,
	autoOffline = false,
	autoIndex = false,
	autoFree = false,
	rareAlerts = false,
	alertRarity = nil,
	walkSpeed = 20,
	jumpPower = 50,
	flySpeed = 60,
	infJump = false,
	antiAfk = false,
	autoReconnect = false,
	placePick = nil,
	playerPick = nil
}

local function v390(p145)
	return t33[p145] == true
end
local function v391(p146)
	local v392 = t32.blocked[p146]

	return v392 ~= nil and os.clock() < v392
end

local t34 = {}
local t35 = {}

local function v395(p147, ...)
	local ok, result, result2, result3 = pcall(p147, ...)

	if ok then
		return result, result2, result3
	end

	return nil
end
local function v400(p148, p149)
	local connection = p148:Connect(function(...)
		pcall(p149, ...)
	end)

	table.insert(t34, connection)

	return connection
end
local function v402(p150, p151, p152)
	if t35[p150] then
		return
	end

	local t36 = {}

	t35[p150] = t36
	task.spawn(function()
		while t32.alive and t35[p150] == t36 do
			pcall(p152)

			if t35[p150] ~= t36 then
				break
			end

			if p151 and p151 > 0 then
				task.wait(p151)
			else
				task.wait()
			end
		end
	end)
end
local function v404(p153)
	t35[p153] = nil
end
local function v405(p154, p155)
	NX.notify(p154, p155, 4)
end
local function v406()
	return LocalPlayer.Character
end
local function v407()
	local v408 = v406()

	return v408 and v408:FindFirstChild("HumanoidRootPart")
end
local function v409()
	local v410 = v406()

	return v410 and v410:FindFirstChildOfClass("Humanoid")
end
local function v411(p156)
	local v412 = v407()

	if not v412 then
		return false
	end

	if t32.holding then
		v412.Anchored = false
		t32.holding = false
	end

	if v412.Anchored then
		return false
	end

	local cFrame = typeof(p156) == "CFrame" and p156 or CFrame.new(p156)

	v412.AssemblyLinearVelocity = Vector3.zero
	v412.CFrame = cFrame

	return true
end
local function v414(p157, p158)
	local v415 = t32.tried[p157]

	if v415 then
		if os.clock() < v415 then
			return true
		end
	end

	if p158 then
		t32.tried[p157] = os.clock() + p158
	end

	return false
end

local t37

t37 = {
	cache = {},
	pending = {},
	req = function(p159)
		if not p159 then
			return nil
		end

		local v417 = t37.cache[p159]

		if v417 ~= nil then
			local v418 = v417 or nil

			return v418
		end

		if not p159:IsA("ModuleScript") or t37.pending[p159] then
			return nil
		end

		t37.pending[p159] = true

		local u419 = false
		local u420 = false

		task.spawn(function()
			local ok, result = pcall(require, p159)

			u420 = ok and type(result) == "table" and result or false
			u419 = true
		end)

		local now = os.clock()

		while not u419 and os.clock() - now < 2 do
			task.wait()
		end

		t37.pending[p159] = nil
		t37.cache[p159] = u419 and u420 or false

		local v424 = t37.cache[p159] or nil

		return v424
	end
}

local t38 = {
	shared = function(p160)
		local Shared = ReplicatedStorage:FindFirstChild("Shared")

		return t37.req(Shared and Shared:FindFirstChild(p160))
	end,
	config = function(p161)
		local Shared = ReplicatedStorage:FindFirstChild("Shared")
		local Configs = Shared and Shared:FindFirstChild("Configs")

		return t37.req(Configs and Configs:FindFirstChild(p161))
	end,
	client = function(p162)
		local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
		local Client = PlayerScripts and PlayerScripts:FindFirstChild("Client")

		return t37.req(Client and Client:FindFirstChild(p162))
	end
}

t38.bridge = function()
	return t38.client("UIBridge")
end
t38.remote = function(p163, p164)
	local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local v432 = Remotes and Remotes:FindFirstChild(p163)

	return v432 and v432:FindFirstChild(p164)
end
t38.invoke = function(p165, p166, ...)
	local v433 = t38.remote(p165, p166)

	if not v433 or not v433:IsA("RemoteFunction") then
		return {
			Ok = false,
			Reason = "Missing"
		}
	end

	local ok, result = pcall(v433.InvokeServer, v433, ...)

	if not ok then
		return {
			Ok = false,
			Reason = "Network"
		}
	end

	if type(result) == "table" then
		if result.Ok == nil then
			result.Ok = true
		end

		return result
	end

	return {
		Ok = result ~= false and result ~= nil,
		Value = result
	}
end
t38.fire = function(p167, p168, ...)
	local v436 = t38.remote(p167, p168)

	if v436 and v436:IsA("RemoteEvent") then
		pcall(v436.FireServer, v436, ...)

		return true
	end

	return false
end

do
	t38.short = function(p169)
		local v437 = tonumber(p169) or 0
		local NumberFormat = t38.shared("NumberFormat")
		local Abbreviate = NumberFormat and NumberFormat.Abbreviate and v395(NumberFormat.Abbreviate, v437)

		if type(Abbreviate) == "string" then
			return Abbreviate
		end

		return tostring(math.floor(v437))
	end
end

t38.reason = function(p170)
	local t39 = {
		TooFar = "You are too far away.",
		Money = "Not enough money.",
		NotEnough = "Not enough materials.",
		Closed = "That is closed right now.",
		Full = "No room left.",
		Nothing = "Nothing to do.",
		Busy = "You are busy right now.",
		Cooldown = "Wait a moment.",
		Slow = "Too fast, slowing down.",
		TooFast = "Too fast, slowing down.",
		Training = "You are training.",
		Missing = "The game feature was not found.",
		Network = "Connection problem.",
		Owned = "You already own it.",
		Soon = "Coming soon.",
		Wait = "Not ready yet.",
		Protected = "That animal is protected.",
		Locked = "That animal is locked.",
		Talk = "Talk to the Fletcher Turkey first.",
		NoLucky = "No Lucky Shots saved."
	}
	local Reason = type(p170) == "table" and p170.Reason or nil

	return t39[tostring(Reason)] or Reason and tostring(Reason) or "The game refused it."
end

local t40 = {}

t40.scan = function()
	if t40.scanAt and os.clock() - t40.scanAt < 5 then
		return t40.scanned
	end

	t40.scanAt = os.clock()

	local getconnections_2 = getconnections or get_signal_cons
	local getupvalues_ = getupvalues or debug and rawget(debug, "getupvalues")
	local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local Data = Remotes

	Data = Data and Remotes:FindFirstChild("Data")

	if type(getconnections_2) ~= "function" or type(getupvalues_) ~= "function" or not Data then
		return t40.scanned
	end

	local ok, result = pcall(getconnections_2, Data.OnClientEvent)
	local v449 = ok and type(result) == "table" and result or {}

	for _, v in ipairs(v449) do
		local Function = v.Function

		if type(Function) ~= "function" then
			continue
		end

		local ok2, result2 = pcall(getupvalues_, Function)
		local v455, v456, v457 = pairs(ok2 and type(result2) == "table" and result2 or {})
		local v458 = geniter(v455, v456, v457)
		local v459 = table.pack(v458())

		if not v459[1] then
			continue
		end

		local v460 = v459[3]

		while true do
			if type(v460) == "table" and (type(v460.Animals) == "table" or v460.Money ~= nil) then
				t40.scanned = v460

				return v460
			else
				local v461 = table.pack(v458())

				if not v461[1] then
					break
				end

				v460 = v461[3]
			end
		end
	end

	return t40.scanned
end
t40.raw = function()
	local v462 = t38.bridge()
	local Data = v462 and v462.Data and v395(v462.Data)

	if type(Data) == "table" then
		return Data
	end

	local DataController = t38.client("DataController")
	local Data2 = DataController and DataController.Data and v395(DataController.Data)

	if type(Data2) == "table" then
		return Data2
	end

	return t40.scan()
end
t40.get = function(p171)
	local v466 = t40.raw()

	return v466 and v466[p171]
end
t40.ready = function()
	return t40.raw() ~= nil
end
t40.attr = function(p172)
	return tonumber(LocalPlayer:GetAttribute(p172)) or 0
end

do
	t40.money = function()
		return tonumber(LocalPlayer:GetAttribute("Money")) or tonumber(t40.get("Money")) or 0
	end
end

t40.level = function()
	local v467 = tonumber(LocalPlayer:GetAttribute("Level"))

	if v467 then
		return math.max(1, v467)
	end

	local v468 = t38.bridge()

	return v468 and v468.Level and tonumber(v395(v468.Level)) or 1
end

do
	t40.stand = function()
		local v469 = tonumber(LocalPlayer:GetAttribute("Stand"))

		if v469 then
			return v469
		end

		local v470 = t38.bridge()

		return v470 and v470.Stand and tonumber(v395(v470.Stand)) or 0
	end
end

t40.fenceLevel = function()
	local v471 = t38.bridge()

	return v471 and v471.FenceLevel and tonumber(v395(v471.FenceLevel)) or tonumber(t40.get("FenceLevel")) or 0
end

do
	t40.slots = function()
		local v472 = t38.bridge()
		local v473 = v472 and v472.SlotsFor and tonumber(v395(v472.SlotsFor, t40.fenceLevel()))

		if v473 then
			return v473
		end

		local Plot = t38.config("Plot")

		return Plot and Plot.SlotsFor and tonumber(v395(Plot.SlotsFor, t40.fenceLevel())) or 10
	end
end

do
	t40.maxBackpack = function()
		local AnimalOdds = t38.shared("AnimalOdds")

		return AnimalOdds and tonumber(AnimalOdds.MAX_BACKPACK) or 500
	end
end

t40.lucky = function()
	return tonumber(t40.get("LuckyShots")) or 0
end
t40.plot = function()
	local attribute = LocalPlayer:GetAttribute("PlotIndex")
	local Plots = workspace:FindFirstChild("Plots")

	if not attribute or not Plots then
		return nil
	end

	local v478 = Plots:FindFirstChild(tostring(attribute))

	if v478 then
		return v478
	end

	for _, child in ipairs(Plots:GetChildren()) do
		if child:GetAttribute("PlotIndex") == attribute then
			return child
		end
	end

	return nil
end

do
	t40.plotPos = function()
		local v481 = t40.plot()

		if v481 then
			return v481:IsA("BasePart") and v481.Position or v481:GetPivot().Position
		end

		return nil
	end
end

t40.ownFromRaw = function()
	local v482 = t40.raw()
	local Animals = v482 and v482.Animals
	local t41 = {}

	if type(Animals) ~= "table" then
		return t41
	end

	local Animals2 = t38.config("Animals")
	local BestIncome = t40.attr("BestIncome")

	for k, Animal in pairs(Animals) do
		if type(Animal) == "table" then
			local Key = Animal.Key or Animal.Kind

			Key = Key or Animal.ModelName

			local Get = Animals2 and Animals2.Get and v395(Animals2.Get, Key)
			local v491 = Animals2 and Animals2.IncomeOf and tonumber(v395(Animals2.IncomeOf, Animal, BestIncome)) or 0
			local insert = table.insert
			local v493 = t41

			insert(v493, {
				Id = k,
				Key = Key,
				Mutation = Animal.Mutation,
				Size = Animal.Size or 1,
				Placed = Animal.Placed == true,
				OfBest = Animal.OfBest,
				Raw = Animal,
				Info = {
					DisplayName = type(Get) == "table" and (Get.DisplayName or Get.Name) or Key,
					Rarity = type(Get) == "table" and Get.Rarity or "Common"
				},
				Income = v491
			})
		end
	end

	table.sort(t41, function(p173, p174)
		return p173.Income > p174.Income
	end)

	return t41
end

do
	t40.animals = function()
		local v494 = t38.bridge()
		local OwnedAnimals = v494 and v494.OwnedAnimals and v395(v494.OwnedAnimals)

		if type(OwnedAnimals) == "table" then
			return OwnedAnimals
		end

		return t40.ownFromRaw()
	end
end

do
	t40.split = function()
		local t42 = {}
		local t43 = {}

		for _, v in ipairs(t40.animals()) do
			if v.Placed then
				table.insert(t42, v)
			else
				table.insert(t43, v)
			end
		end

		return t42, t43
	end
end

do
	t40.income = function(p175)
		return tonumber(p175.Income) or 0
	end
end

t40.sellPrice = function(p176)
	local v500 = t38.bridge()
	local SellPrice = v500 and v500.SellPrice

	if SellPrice then
		SellPrice = tonumber(v395(v500.SellPrice, p176.Raw or p176))
	end

	if SellPrice then
		return SellPrice
	end

	local Economy = t38.config("Economy")

	return t40.income(p176) * (Economy and tonumber(Economy.SellMultiplier) or 19.5)
end

local function rarity(p177)
	local Info = p177.Info

	if Info then
		Info = tostring(p177.Info.Rarity or "?")
	end

	return Info or "?"
end

t40.rarity = rarity
t40.name = function(p178)
	if p178.Info and p178.Info.DisplayName then
		return tostring(p178.Info.DisplayName)
	end

	return (tostring(p178.Key or "?"):gsub("(%l)(%u)", "%1 %2"))
end

do
	local function rarityList()
		local Rarities = t38.config("Rarities")
		local t44 = {}
		local List = Rarities and Rarities.List

		List = List or {}

		for _, v in ipairs(List) do
			if type(v) == "table" and v.Key then
				table.insert(t44, v.Key)
			end
		end

		return t44
	end

	t40.rarityList = rarityList
end

do
	t40.rarityRank = function(p179)
		local Rarities = t38.config("Rarities")

		return Rarities and Rarities.IndexOf and tonumber(v395(Rarities.IndexOf, p179)) or 0
	end
end

t40.mutated = function(p180)
	local Mutation = p180.Mutation

	return type(Mutation) == "string" and Mutation ~= "" and Mutation ~= "None" and Mutation ~= "Normal"
end
t40.protected = function(p181)
	local v513 = t38.bridge()

	if not v513 then
		local Raw = p181.Raw or p181

		if Raw.Bought ~= true and Raw.Protected ~= true and Raw.OfBest == nil and Raw.Locked ~= true then
			if not ((tonumber(Raw.Paid) or 0) > 0) then
				local AnimalOdds = t38.shared("AnimalOdds")

				if AnimalOdds then
					if AnimalOdds.IsProtected and v395(AnimalOdds.IsProtected, Raw) == true or AnimalOdds.IsLocked and v395(AnimalOdds.IsLocked, Raw) == true then
						return true
					end
				end

				return false
			end
		end

		return true
	end

	if v513.IsProtected and v395(v513.IsProtected, p181) == true then
		return true
	end

	if v513.IsLocked then
		if v395(v513.IsLocked, p181) == true then
			return true
		end
	end

	if v513.IsBought then
		if v395(v513.IsBought, p181.Raw or p181) == true then
			return true
		end
	end

	return false
end
t40.worstPlaced = function(p182)
	local v516

	for _, v in ipairs(p182) do
		local v519 = t40.income(v)

		if not v516 or v519 < v516 then
			v516 = v519
		end
	end

	return v516
end
t40.maxPower = function()
	local v520 = tonumber(LocalPlayer:GetAttribute("Power"))

	if not v520 then
		v520 = tonumber(LocalPlayer:GetAttribute("MaxPower"))

		if not v520 then
			local v521 = t38.bridge()

			return v521 and v521.MaxPower and tonumber(v395(v521.MaxPower)) or 0
		end
	end

	return v520
end
t40.power = function()
	local v522 = t38.bridge()
	local EffectivePower = v522 and v522.EffectivePower

	return EffectivePower and tonumber(v395(v522.EffectivePower)) or t40.maxPower()
end
t40.areas = function()
	local Areas = t38.config("Areas")
	local t45 = {}

	if not Areas or type(Areas.List) ~= "table" then
		return t45
	end

	local v526 = Areas.UnlockedCount and tonumber(v395(Areas.UnlockedCount)) or #Areas.List

	for i = 1, math.min(v526, #Areas.List) do
		local v528 = Areas.List[i]

		if type(v528) == "table" then
			table.insert(t45, {
				i = i,
				name = tostring(v528.DisplayName or v528.Name or v528.Key or i),
				start = tonumber(v528.StartDistance or v528.Start),
				finish = tonumber(v528.EndDistance)
			})
		end
	end

	return t45
end
t40.areaNames = function()
	local t46 = {}

	for _, v in ipairs(t40.areas()) do
		table.insert(t46, v.name)
	end

	return t46
end
t40.reach = function()
	local v532 = tonumber(LocalPlayer:GetAttribute("Reach"))

	if v532 then
		return v532
	end

	local v533 = t38.bridge()

	return v533 and v533.Reach and tonumber(v395(v533.Reach)) or 1
end

do
	t40.areaName = function(p183)
		local Areas = t38.config("Areas")
		local List = Areas and Areas.List and Areas.List[p183]
		local v536 = type(List) == "table"

		if v536 then
			v536 = tostring(List.DisplayName or List.Name or List.Key)
		end

		return v536 or "?"
	end
end

t40.xpNeed = function()
	local Levels = t38.config("Levels")
	local XpForLevel = Levels and Levels.XpForLevel

	return XpForLevel and tonumber(v395(Levels.XpForLevel, t40.level())) or 0
end

local t47

t47 = {
	part = function(p184, p185)
		local v540 = workspace:FindFirstChild(p184)

		if not v540 then
			return nil
		end

		local v541 = v540:FindFirstChild(p185, true)

		if v541 then
			if v541:IsA("BasePart") then
				return v541.Position
			end
		end

		local ok, result = pcall(function()
			return v540:GetPivot().Position
		end)
		local v544 = ok and result or nil

		return v544
	end,
	offset = function(p186)
		local v545 = t40.plotPos()

		if v545 then
			if typeof(p186) == "Vector3" then
				return v545 + p186
			end
		end

		return nil
	end,
	training = function()
		local Stands = t38.config("Stands")

		return t47.offset(Stands and Stands.SpotOffset or Vector3.new(-16.4, 0.5, -30.8)) or t47.part("TrainingSpotLocal", "Spot")
	end
}
t47.benchButton = function()
	local Stands = t38.config("Stands")
	local TrainingSpotLocal = t47.part("TrainingSpotLocal", "UpgradeButton")

	if not TrainingSpotLocal then
		TrainingSpotLocal = t47.offset(Stands and Stands.UpgradeButtonOffset or Vector3.new(-16.4, 0.65, -39.3))
	end

	return TrainingSpotLocal
end

do
	t47.fenceSign = function()
		return t47.part("PlotUpgradeSign", "Face")
	end
end

t47.bowShop = function()
	return t47.part("LocalBowShop", "ActivationCircle")
end
t47.sell = function()
	return t47.part("SellPlace", "ActivationCircle")
end
t47.plot = function()
	local Plot = t38.config("Plot")

	return t47.offset(Plot and Plot.EntranceOffset or Vector3.new(0, 3.5, -27.5))
end
t47.spin = function()
	local SpinWheel = workspace:FindFirstChild("SpinWheel")

	return SpinWheel and SpinWheel:GetPivot().Position or nil
end
t47.fest = function()
	local HarvestWorkshop = workspace:FindFirstChild("HarvestWorkshop")

	if HarvestWorkshop then
		t47.festCache = HarvestWorkshop
	end

	local festCache = HarvestWorkshop or t47.festCache

	if not festCache then
		return nil
	end

	local FletcherTurkey = festCache:FindFirstChild("FletcherTurkey", true)

	FletcherTurkey = FletcherTurkey or festCache

	local ok, result = pcall(function()
		return FletcherTurkey:GetPivot().Position
	end)
	local v556 = ok and result or nil

	return v556
end
t47.lineCF = function()
	local StarterArea = workspace:FindFirstChild("StarterArea")
	local CrossLine = StarterArea and StarterArea:FindFirstChild("CrossLine")

	if not StarterArea or not CrossLine then
		return nil
	end

	local v559 = v407()
	local v560 = v409()
	local HipHeight = v560 and v560.HipHeight or 2
	local vector3 = Vector3.new(StarterArea.Position.X, StarterArea.Position.Y + StarterArea.Size.Y / 2 + (HipHeight + (v559 and v559.Size.Y / 2 or 1) + 0.1), CrossLine.Position.Z + 3.5)

	return CFrame.lookAt(vector3, vector3 + Vector3.new(0, 0, -10))
end

local t48 = {
	active = function()
		return LocalPlayer:GetAttribute("Training") == true
	end
}

t48.stop = function()
	if not t48.active() then
		return
	end

	t38.invoke("Training", "Stop")

	local now = os.clock()

	while t48.active() and os.clock() - now < 3 do
		task.wait(0.1)
	end

	task.wait(0.3)
end
t48.start = function()
	if t48.active() then
		return true
	end

	local v565 = t47.training()

	if not v565 or not v407() then
		t48.note = "Training spot not found"
		task.wait(1)

		return false
	end

	v411(CFrame.new(v565 + Vector3.new(0, 3.5, 12)))
	task.wait(0.25)
	v411(CFrame.new(v565 + Vector3.new(0, 3.5, 0)))

	local now = os.clock()

	while not t48.active() and os.clock() - now < 2.5 do
		task.wait(0.1)
	end

	if not t48.active() then
		local Training = t38.invoke("Training", "Start")

		if not Training.Ok then
			t48.note = "Training: " .. t38.reason(Training)
		end

		task.wait(0.4)
	end

	return t48.active()
end

do
	t48.onBonus = function(p187)
		if not v390("autoTap") or p187 == nil or not t48.active() then
			return
		end

		task.delay(0.3 + math.random() * 0.4, function()
			if t38.invoke("Training", "TapBonus", p187).Ok then
				local stats = t32.stats

				stats.taps += 1
			end
		end)
	end
end

local function v569(p188, p189)
	local v570 = p189()
	local v571 = tostring(v570.Reason)

	if v570.Ok or not p188 or v571 ~= "TooFar" and v571 ~= "Far" and v571 ~= "Distance" then
		return v570
	end

	if t48.active() then
		t48.stop()
	end

	if not v411(CFrame.new(p188 + Vector3.new(0, 3.5, 4))) then
		return v570
	end

	task.wait(0.4)

	return p189()
end

local t49 = {
	talked = false,
	mod = function()
		return t38.shared("Harvest")
	end,
	cfg = function()
		return t38.config("HarvestFestival")
	end,
	data = function()
		local Harvest = t40.get("Harvest")

		return type(Harvest) == "table" and Harvest or {}
	end
}

do
	t49.open = function()
		local v574 = t49.mod()

		if not v574 then
			return false
		end

		local IsEligible = v574.IsEligible and v395(v574.IsEligible, LocalPlayer)
		local IsOpen = v574.IsOpen and v395(v574.IsOpen)

		return IsEligible ~= false and IsOpen == true
	end
end

t49.count = function(p190, ...)
	local v577 = t49.mod()
	local v578 = v577 and v577[p190]

	return v578 and tonumber(v395(v578, t49.data(), ...)) or 0
end
t49.call = function(...)
	local v579 = table.pack(...)

	local function v580()
		if not t49.talked then
			t38.invoke("Harvest", "Action", "Talked")
			t49.talked = true
		end

		return t38.invoke("Harvest", "Action", table.unpack(v579, 1, v579.n))
	end

	local v581 = v580()

	if not v581.Ok and (v581.Reason == "Talk" or v581.Reason == "TooFar") then
		local v582 = t47.fest()

		if v582 then
			if t48.active() then
				t48.stop()
			end

			v411(CFrame.new(v582 + Vector3.new(0, 3.5, 6)))
			task.wait(0.4)
			t49.talked = false
			v581 = v580()
		end
	end

	return v581
end
t49.craft = function()
	if t49.open() then
		if not v414("craft", nil) then
			local v583 = t49.cfg()
			local TotalMaterials = t49.count("TotalMaterials")
			local v585
			local ipairs_ = ipairs
			local Arrows = v583 and v583.Arrows or {}

			for _, Arrow in ipairs_(Arrows) do
				if type(Arrow) == "table" then
					if (tonumber(Arrow.Materials) or math.huge) <= TotalMaterials then
						v585 = Arrow
					end
				end
			end

			if not v585 then
				return false
			end

			local Craft = t49.call("Craft", v585.Key)

			v414("craft", Craft.Ok and 4 or 20)

			if Craft.Ok then
				local stats = t32.stats

				stats.crafted += 1
			else
				t49.note = t38.reason(Craft)
			end

			return true
		end
	end

	return false
end
t49.claim = function()
	if v414("festclaim", nil) or t49.count("RewardsPending") < 1 then
		return false
	end

	local Claim = t49.call("Claim")
	local v593 = v414
	local s4 = "festclaim"
	local v595 = Claim.Ok and 3

	v593(s4, v595 or 30)

	if Claim.Ok then
		local stats = t32.stats

		stats.claims += 1
	else
		t49.note = t38.reason(Claim)
	end

	return true
end

do
	t49.useArrow = function()
		if not t49.open() then
			return false
		end

		local v597 = t49.cfg()
		local Arrows = v597 and v597.Arrows or {}

		for i = #Arrows, 1, -1 do
			local v600 = Arrows[i]

			if not (t49.count("ArrowCount", v600.Key) > 0) then
				continue
			end

			if not t38.invoke("Harvest", "UseArrow", v600.Key).Ok then
				return false
			end

			local stats = t32.stats

			stats.arrows += 1

			return true
		end

		return false
	end
end

local t50

t50 = {
	hold = function(p191)
		local v603 = v407()

		if not v603 then
			return false
		end

		if not t32.holding or (v603.Position - p191.Position).Magnitude > 1 then
			v603.Anchored = false
			v603.AssemblyLinearVelocity = Vector3.zero
			v603.CFrame = p191
		end

		v603.Anchored = true
		t32.holding = true

		return true
	end,
	release = function()
		local v604 = v407()

		if t32.holding and v604 then
			v604.Anchored = false
		end

		t32.holding = false
	end,
	meterPeak = function()
		local MeterMath = t38.shared("MeterMath")
		local Period = MeterMath and MeterMath.Period

		Period = Period and tonumber(v395(MeterMath.Period))

		return Period and Period / 2 or 1.0717
	end,
	meterAt = function(p192)
		local MeterMath = t38.shared("MeterMath")

		return MeterMath and MeterMath.Position and tonumber(v395(MeterMath.Position, p192)) or 1
	end,
	flightTime = function(p193)
		local v608 = tonumber(p193.FlightTime) or tonumber(p193.Flight)

		if v608 then
			return v608
		end

		local v609 = tonumber(p193.Distance or p193.ForwardDistance) or 60
		local LongFlight = t38.shared("LongFlight")

		if LongFlight and LongFlight.IsLong and v395(LongFlight.IsLong, v609) == true then
			local v611 = tonumber(v395(LongFlight.Time, v609))

			if v611 then
				return v611
			end
		end

		local ShotFX = ReplicatedStorage:FindFirstChild("ShotFX")
		local v613 = t37.req(ShotFX and ShotFX:FindFirstChild("Odds"))

		return v613 and v613.FlightTime and tonumber(v395(v613.FlightTime, v609)) or 2.5
	end,
	blocked = function()
		return workspace:GetAttribute("ArenaShotBlock") == true or LocalPlayer:GetAttribute("InArena") ~= nil or LocalPlayer:GetAttribute("InObby") == true
	end,
	finish = function()
		for i = 1, 3 do
			if t38.invoke("Shot", "Complete", {
				Skipped = false
			}).Ok ~= false then
				return true
			end

			task.wait(1)
		end

		t38.invoke("Shot", "Cancel")

		return false
	end,
	once = function()
		if t50.blocked() then
			t50.note = "Waiting for the event to finish"
			t50.release()
			task.wait(1)

			return true
		end

		local v615 = t47.lineCF()

		if not v615 then
			t50.note = "Shooting line not found"
			task.wait(1)

			return false
		end

		if not t50.hold(v615) then
			t50.note = "Waiting for your character"
			task.wait(0.5)

			return false
		end

		local _, v617 = t40.split()

		if t40.maxBackpack() <= #v617 then
			t50.note = "Backpack full, sell animals to keep shooting"
			task.wait(1)

			return true
		end

		local v618 = t32.lastComplete + 0.45 - os.clock()

		if v618 > 0 then
			task.wait(v618)
		end

		t50.note = "Shooting (perfect power)"
		t38.fire("Shot", "Begin")
		task.wait(0.1)
		t38.fire("Shot", "MeterStarted")

		local now = os.clock()
		local v620 = false

		if v390("autoLucky") and t40.lucky() > 0 then
			v620 = t38.invoke("Shot", "UseLucky", true).Ok == true

			if v620 then
				local stats = t32.stats

				stats.lucky += 1
			end
		end

		if not v620 and v390("autoArrow") then
			t49.useArrow()
		end

		local v622 = t50.meterPeak()

		while os.clock() - now < v622 + 0.015 do
			task.wait()
		end

		local meterLive = t32.meterLive and t50.meterAt(os.clock() - now) or t50.meterAt(v622)

		if v620 then
			meterLive = 1
		end

		local Shot = t38.invoke("Shot", "Start", meterLive, v620)

		if not Shot.Ok or not Shot.Landing and not Shot.LandingPosition then
			if Shot.Reason ~= "Cooldown" and Shot.Reason ~= "Slow" and Shot.Reason ~= "Busy" then
				t32.meterLive = not t32.meterLive
			end

			if Shot.Reason == "Training" then
				t48.stop()
			end

			t38.invoke("Shot", "Cancel")
			t38.fire("Shot", "Ended", v615)
			t50.note = "Shot refused: " .. t38.reason(Shot)
			t32.lastComplete = os.clock()
			task.wait(1.2)

			return false
		end

		local stats = t32.stats

		stats.shots += 1

		local Animal = type(Shot.Animal) == "table" and Shot.Animal or Shot

		t32.lastCatch = {
			Key = Animal.Key or Animal.Kind or Animal.ModelName,
			Info = {
				DisplayName = Animal.DisplayName or Animal.Name,
				Rarity = Animal.Rarity
			},
			Mutation = Animal.Mutation
		}
		t32.lastDistance = tonumber(Shot.Distance or Shot.ForwardDistance)
		t50.note = "Arrow flying (" .. t40.name(t32.lastCatch) .. ")"
		task.wait(math.clamp(t50.flightTime(Shot), 0.5, 8) + 0.6)

		if t50.finish() then
			local stats2 = t32.stats

			stats2.caught += 1
		end

		t32.lastComplete = os.clock()
		t38.fire("Shot", "Ended", v615)
		t32.cycleShots += 1
		task.wait(0.1)

		return true
	end
}

local t51

t51 = {
	set = false,
	find = function(p194)
		for _, v in ipairs(t40.areas()) do
			if v.name == p194 then
				return v
			end
		end

		return nil
	end,
	apply = function()
		local areaPick = v390("aimArea") and t33.areaPick and t51.find(t33.areaPick)

		if not areaPick or not areaPick.start then
			if not t51.set then
				return false
			end

			local Player = t38.invoke("Player", "SetShotPower", 0)

			t51.set = false

			return Player.Ok
		end

		local Economy = t38.config("Economy")
		local v634 = math.max(1, math.floor((areaPick.finish and (areaPick.start + areaPick.finish) / 2 or areaPick.start + 20) - (Economy and Economy.Shot and tonumber(Economy.Shot.MeterBonusStuds) or 21)))

		if t40.maxPower() <= v634 then
			v634 = 0
		end

		local Player = t38.invoke("Player", "SetShotPower", v634)

		t51.set = Player.Ok == true and v634 ~= 0

		return Player.Ok
	end
}

local t52

t52 = {
	betterWaiting = function()
		local v637, v638 = t40.split()

		if #v638 == 0 then
			return false
		end

		if t40.slots() > #v637 then
			return true
		end

		local v639 = t40.worstPlaced(v637) or 0

		for _, v in ipairs(v638) do
			if v639 < t40.income(v) then
				return true
			end
		end

		return false
	end,
	placeBest = function()
		local Plot = t38.invoke("Plot", "EquipBest")

		if Plot.Ok then
			local stats = t32.stats

			stats.placed += math.max(1, tonumber(Plot.Changed) or 1)
		end

		return Plot
	end,
	autoPlace = function()
		if v414("place", nil) or not t52.betterWaiting() then
			return false
		end

		local v644 = t52.placeBest()

		v414("place", v644.Ok and 4 or 20)

		return v644.Ok
	end,
	eggs = function()
		local t53 = {}

		local function v646(p195)
			local v647, v648, v649 = ipairs(p195 and p195:GetChildren() or {})
			local v650 = geniter(v647, v648, v649)
			local v651 = table.pack(v650())

			if v651[1] then
				local v652 = v651[3]

				while true do
					if not v652:IsA("Tool") then
						local v653 = table.pack(v650())

						if not v653[1] then
							break
						end

						v652 = v653[3]

						continue
					end

					if v652:GetAttribute("EggKey") then
						table.insert(t53, v652)

						local v654 = table.pack(v650())

						if v654[1] then
							v652 = v654[3]

							continue
						end
					else
						local v655 = table.pack(v650())

						if v655[1] then
							v652 = v655[3]

							continue
						end
					end

					break
				end
			end
		end

		v646(LocalPlayer:FindFirstChildOfClass("Backpack"))
		v646(v406())

		return t53
	end
}

do
	t52.hatch = function(p196)
		local v656 = t40.plot()
		local v657 = v409()

		if not v656 or not v657 or not p196 then
			return {
				Ok = false,
				Reason = "Missing"
			}
		end

		if p196.Parent ~= v406() then
			pcall(function()
				v657:EquipTool(p196)
			end)
			task.wait(0.35)
		end

		local Plot = t38.config("Plot")
		local v659 = (Plot and tonumber(Plot.FenceInnerMargin) or 3) + 4
		local Size = v656:IsA("BasePart") and v656.Size or Vector3.new(45, 1, 45)
		local v661 = Size.X / 2 - v659
		local v662 = Size.Z / 2 - v659
		local v663 = t40.plotPos() + Vector3.new((math.random() * 2 - 1) * v661, Size.Y / 2, (math.random() * 2 - 1) * v662)
		local attribute = p196:GetAttribute("EggKey")
		local v665 = v569(t47.plot(), function()
			return t38.invoke("Shop", "PlaceEgg", attribute, v663)
		end)

		pcall(function()
			v657:UnequipTools()
		end)

		if v665.Ok then
			local stats = t32.stats

			stats.hatched += 1
		end

		return v665
	end
end

t52.autoHatch = function()
	if v414("hatch", nil) then
		return false
	end

	local v667 = t52.eggs()[1]

	if not v667 then
		v414("hatch", 5)

		return false
	end

	local v668 = t52.hatch(v667)

	v414("hatch", v668.Ok and 8 or 30)

	if not v668.Ok then
		t52.note = "Egg: " .. t38.reason(v668)
	end

	return true
end

do
	t52.secretModel = function()
		local v669 = t40.plot()

		return v669 and v669:FindFirstChild("SecretEgg")
	end
end

t52.secretReady = function()
	local v670 = t52.secretModel()

	return v670 ~= nil and v670:GetAttribute("State") == "Ready"
end
t52.secret = function()
	if v414("secret", nil) or not t52.secretReady() then
		return false
	end

	if t48.active() then
		t48.stop()
	end

	t50.release()

	local SecretEgg = t38.invoke("SecretEgg", "Hatch")

	v414("secret", SecretEgg.Ok and 10 or 20)

	if SecretEgg.Ok then
		local stats = t32.stats

		stats.secret += 1
		task.wait(2)
	else
		t52.note = "Secret OP Egg: " .. t38.reason(SecretEgg)
	end

	return true
end

local t54 = {
	protected = function(p197)
		if t40.protected(p197) then
			return true
		end

		if t40.mutated(p197) and not t33.sellMutated then
			return true
		end

		return false
	end,
	label = function(p198)
		local v674 = t40.rarity(p198)

		if t40.mutated(p198) then
			v674 ..= ", " .. tostring(p198.Mutation)
		end

		return string.format("%s [%s] $%s/s  #%s", t40.name(p198), v674, t38.short(t40.income(p198)), tostring(p198.Id):sub(-4))
	end
}

do
	t54.lists = function()
		local v675, v676 = t40.split()

		local function v677(p199)
			table.sort(p199, function(p200, p201)
				return t40.income(p200) < t40.income(p201)
			end)

			local t55 = {}
			local t56 = {}

			for _, v in ipairs(p199) do
				if not t40.protected(v) then
					local v682 = t54.label(v)

					if not t56[v682] then
						t56[v682] = v.Id
						table.insert(t55, v682)
					end
				end
			end

			return t55, t56
		end

		local v683, v684 = v677(v676)
		local v685, v686 = v677(v675)

		return v683, v684, v685, v686
	end
end

t54.value = function(p202)
	local n4 = 0

	for _, v in ipairs(p202) do
		if not t40.protected(v) then
			n4 += t40.sellPrice(v)
		end
	end

	return n4
end
t54.run = function(p203)
	if #p203 == 0 then
		return false, "Nothing to sell."
	end

	local n5 = 0
	local v691

	for _, v in ipairs(p203) do
		local Plot = t38.invoke("Plot", "Sell", v)

		if Plot.Ok then
			n5 += 1
		else
			v691 = Plot
		end

		task.wait(0.15)
	end

	local stats = t32.stats

	stats.sold += n5

	if n5 > 0 then
		return true, "Sold " .. n5 .. " animal" .. (n5 == 1 and "" or "s") .. "."
	end

	return false, t38.reason(v691)
end
t54.all = function()
	local _, v697 = t40.split()
	local n6 = 0

	for _, v in ipairs(v697) do
		if not t40.protected(v) then
			n6 += 1
		end
	end

	local Plot = t38.invoke("Plot", "SellAll")

	if not Plot.Ok then
		return false, t38.reason(Plot)
	end

	local stats = t32.stats

	stats.sold += tonumber(Plot.Count) or tonumber(Plot.Sold) or n6

	return true, "Sold your backpack animals."
end
t54.weakIds = function()
	local v703, v704 = t40.split()
	local t57 = {}
	local v706 = t40.worstPlaced(v703)

	if t40.slots() > #v703 or not v706 then
		return t57
	end

	local v707, v708, v709 = ipairs(v704)
	local v710 = geniter(v707, v708, v709)
	local v711 = table.pack(v710())

	if v711[1] then
		local v712 = v711[3]

		while true do
			if not t54.protected(v712) and t40.income(v712) < v706 then
				table.insert(t57, v712.Id)
			end

			local v713 = table.pack(v710())

			if not v713[1] then
				break
			end

			v712 = v713[3]
		end
	end

	return t57
end

do
	t54.rarityIds = function()
		local sellRarities = t33.sellRarities or {}
		local t58 = {}

		if next(sellRarities) == nil then
			return t58
		end

		local _, v717 = t40.split()

		for _, v in ipairs(v717) do
			if sellRarities[t40.rarity(v)] and not t54.protected(v) then
				table.insert(t58, v.Id)
			end
		end

		return t58
	end
end

t54.roomIds = function()
	local _, v721 = t40.split()
	local t59 = {}

	if t40.maxBackpack() - 20 > #v721 then
		return t59
	end

	local t60 = {}

	for _, v in ipairs(v721) do
		if not t54.protected(v) then
			table.insert(t60, v)
		end
	end

	table.sort(t60, function(p204, p205)
		return t40.income(p204) < t40.income(p205)
	end)

	for i = 1, math.min(#t60, 50) do
		table.insert(t59, t60[i].Id)
	end

	return t59
end

local function auto(p206, p207, p208)
	if not v414(p206, nil) then
		if not (math.max(1, p208 or t33.sellAt or 5) > #p207) then
			local v728 = t54.run(p207)

			v414(p206, v728 and 3 or 30)

			return v728
		end
	end

	return false
end

t54.auto = auto

local t61

t61 = {
	cfg = function()
		return t38.config("Bows")
	end,
	released = function(p209)
		local Release = p209.Release

		if not Release or Release == "Base" then
			return true
		end

		if workspace:GetAttribute("Unlocked_" .. tostring(Release)) == true then
			return true
		end

		local Releases = t38.config("Releases")

		return Releases and Releases.IsUnlocked and v395(Releases.IsUnlocked, Release) == true or false
	end,
	owned = function(p210)
		local OwnedBows = t40.get("OwnedBows")

		if p210 == 1 then
			return true
		end

		return type(OwnedBows) == "table" and (OwnedBows[tostring(p210)] == true or OwnedBows[p210] == true)
	end,
	equipped = function()
		return tonumber(t40.get("Bow")) or 1
	end,
	rows = function()
		local v733 = t61.cfg()
		local t62 = {}
		local v735 = t61.equipped()
		local List = v733 and v733.List or {}

		for i, v in ipairs(List) do
			if type(v) == "table" and t61.released(v) then
				local v739 = t61.owned(i)
				local v740 = v735 == i and "  [Equipped]" or v739 and "  [Owned]" or ""

				table.insert(t62, {
					i = i,
					bow = v,
					owned = v739,
					label = string.format("%s (%s) $%s%s", tostring(v.Name), tostring(v.Rarity or "?"), t38.short(v.Price), v740),
					name = tostring(v.Name)
				})
			end
		end

		return t62
	end
}

do
	t61.indexFor = function(p211)
		if type(p211) ~= "string" then
			return nil
		end

		local match = p211:match("^(.-) %(")

		for _, v in ipairs(t61.rows()) do
			if v.name == match then
				return v.i
			end
		end

		return nil
	end
end

t61.call = function(p212, p213)
	local function v744()
		return t38.invoke("Shop", p212, p213)
	end

	return v569(t47.bowShop(), v744)
end
t61.auto = function()
	if v414("bow", nil) then
		return false
	end

	local v745
	local v746

	for _, v in ipairs(t61.rows()) do
		if v.owned then
			v745 = v
		else
			v746 = v746 or v
		end
	end

	if v746 then
		local v749 = t40.money()

		if (tonumber(v746.bow.Price) or math.huge) <= v749 then
			local BuyBow = t61.call("BuyBow", v746.i)

			v414("bow", BuyBow.Ok and 1 or 20)

			if BuyBow.Ok then
				local stats = t32.stats

				stats.bows += 1
				t61.call("EquipBow", v746.i)
			else
				t61.note = t38.reason(BuyBow)
			end

			return true
		end
	end

	if not v745 or t61.equipped() == v745.i then
		v414("bow", 3)

		return false
	end

	local v752 = v414
	local s5 = "bow"
	local v754 = t61.call("EquipBow", v745.i).Ok and 2

	v752(s5, v754 or 20)

	return true
end

local t63

t63 = {
	benchNext = function()
		local Stands = t38.config("Stands")

		if not Stands then
			return nil, nil, "?"
		end

		local v757 = t40.stand()
		local v758
		local v759

		if Stands.NextState then
			v758, v759 = v395(Stands.NextState, v757)
		end

		local Get = Stands.Get and v395(Stands.Get, v757)

		return type(v759) == "table" and v759 or nil, type(Get) == "table" and Get or nil, v758
	end,
	bench = function()
		local v761, _, v763 = t63.benchNext()

		if v761 and v763 ~= "Soon" and v763 ~= "Max" and not v414("bench", nil) then
			if not (t40.money() < (tonumber(v761.Price) or math.huge)) then
				local v764 = v569(t47.benchButton(), function()
					return t38.invoke("Training", "Upgrade")
				end)

				v414("bench", v764.Ok and 1 or 20)

				if v764.Ok then
					local stats = t32.stats

					stats.upgrades += 1
				else
					t63.note = "Bench: " .. t38.reason(v764)
				end

				return true
			end
		end

		return false
	end,
	fenceNext = function()
		local Plot = t38.config("Plot")
		local Upgrades = Plot and Plot.Fence and Plot.Fence.Upgrades and Plot.Fence.Upgrades[t40.fenceLevel() + 1]

		return type(Upgrades) == "table" and Upgrades or nil
	end
}
t63.fence = function()
	local v768 = t63.fenceNext()

	if v768 and not v414("fence", nil) then
		if not (t40.money() < (tonumber(v768.Price) or math.huge)) then
			local v769 = v569(t47.fenceSign(), function()
				return t38.invoke("Plot", "UpgradeFence")
			end)

			v414("fence", v769.Ok and 1 or 20)

			if v769.Ok then
				local stats = t32.stats

				stats.upgrades += 1
			else
				t63.note = "Fence: " .. t38.reason(v769)
			end

			return true
		end
	end

	return false
end

local t64 = {
	data = function()
		local Rewards = t40.get("Rewards")

		return type(Rewards) == "table" and Rewards or {}
	end,
	claim = function(p214, ...)
		local Rewards = t38.invoke("Rewards", p214, ...)

		if Rewards.Ok then
			local stats = t32.stats

			stats.claims += 1
		end

		return Rewards.Ok == true
	end
}

do
	t64.dailyReady = function()
		local v775 = tonumber(t64.data().DailyNext) or 0

		return v775 <= workspace:GetServerTimeNow()
	end
end

t64.daily = function()
	if t64.dailyReady() then
		return t64.claim("DailyClaim")
	end

	return false
end
t64.gifts = function()
	local Rewards = t38.config("Rewards")
	local Tiers = Rewards and Rewards.Gifts and Rewards.Gifts.Tiers or {
		1,
		2,
		3
	}
	local v778 = false
	local n7 = 1
	local v780 = #Tiers
	local v781, v782

	if n7 <= v780 then
		v781 = n7

		while true do
			if t64.claim("GiftClaim", v781) then
				v778 = true
			end

			task.wait(0.3)
			v782 += nil

			if not (nil <= 0) then
				if v782 <= nil then
					v781 = v782

					continue
				end
			elseif v782 >= nil then
				v781 = v782

				continue
			end

			break
		end
	end

	return v778
end
t64.spinsReady = function()
	local v783 = t64.data()
	local v784 = (tonumber(v783.Spins) or 0) > 0

	if not v784 then
		v784 = (tonumber(v783.SpinFreeAt) or 0) <= workspace:GetServerTimeNow()
	end

	return v784
end
t64.spin = function()
	if t64.spinsReady() then
		return t64.claim("SpinRequest")
	end

	return false
end
t64.index = function()
	return t64.claim("IndexClaimAll")
end
t64.free = function()
	if t64.data().FreeClaimed == true then
		return false
	end

	return t64.claim("FreeClaim")
end
t64.offline = function()
	local Offline = t38.invoke("Offline", "Claim")

	if Offline.Ok then
		local stats = t32.stats

		stats.claims += 1
	end

	return Offline.Ok == true
end

local t65 = {}
local t66 = {
	LABELS = {
		secret = "Hatching the Secret OP Egg",
		craft = "Crafting harvest arrows",
		festclaim = "Claiming the Fletcher Turkey reward",
		hatch = "Hatching an egg",
		bench = "Upgrading the bench",
		fence = "Upgrading the fence",
		bow = "Buying a better bow",
		farm = "Farming"
	},
	farm = function()
		local v789 = v409()

		if not v789 or v789.Health <= 0 or not t40.ready() then
			t65.note = "Waiting for your character"
			task.wait(0.5)

			return true
		end

		local v790 = v390("autoShoot")
		local v791 = v390("autoTrain")
		local phase

		if v790 and v791 then
			local v793, v794, now

			if t32.phase ~= "shoot" then
				if t32.phase == "train" then
					if t33.trainToArea then
						v794 = t40.reach()

						local trainReach = t32.trainReach or v794
						local v797 = v794 > trainReach or v794 >= #t40.areas()

						v793 = v797
					else
						local v798 = os.clock() - t32.phaseSince
						local cycleTrain = t33.cycleTrain or 60

						v793 = v798 >= cycleTrain
					end

					if v793 then
						now = os.clock()
						t32.phase = "shoot"
						t32.phaseSince = now
						t32.cycleShots = 0
					end
				end
			elseif (t33.cycleShots or 10) <= t32.cycleShots then
				local now2 = os.clock()

				t32.phase = "train"
				t32.phaseSince = now2
				t32.cycleShots = 0
				t32.trainReach = t40.reach()
			elseif t32.phase == "train" then
				if t33.trainToArea then
					v794 = t40.reach()
					v793 = v794 > (t32.trainReach or v794) or v794 >= #t40.areas()
				else
					v793 = os.clock() - t32.phaseSince >= (t33.cycleTrain or 60)
				end

				if v793 then
					now = os.clock()
					t32.phase = "shoot"
					t32.phaseSince = now
					t32.cycleShots = 0
				end
			end

			phase = t32.phase
		elseif v790 then
			phase = "shoot"
		else
			if not v791 then
				return false
			end

			phase = "train"
		end

		if phase == "train" and t40.stand() < 1 then
			if not v790 then
				t65.note = "Buy a bench first (Auto Upgrade Bench can do it)"
				task.wait(1)

				return true
			end

			local now = os.clock()

			t32.phase = "shoot"
			t32.phaseSince = now
			t32.cycleShots = 0
			phase = "shoot"
		end

		if phase == "shoot" then
			if not t48.active() then
				t50.once()
				t65.note = t50.note

				return true
			end

			t65.note = "Stopping training to shoot"
			t48.stop()

			return true
		end

		if t32.holding then
			t50.release()
		end

		if t48.active() then
			t32.trainedByUs = true

			local v802 = v790 and not t33.trainToArea

			if v802 then
				v802 = math.max(0, (t33.cycleTrain or 60) - (os.clock() - t32.phaseSince))
			end

			v802 = v802 or nil

			local s6 = ""

			if v802 then
				s6 = " (" .. math.floor(v802) .. "s left)"
			elseif v790 then
				if t33.trainToArea then
					s6 = " until " .. t40.areaName(t40.reach() + 1) .. " is in reach"
				end
			end

			t65.note = "Training" .. s6
			task.wait(0.25)

			return true
		else
			t65.note = "Starting bench press"

			if t48.start() then
				t32.trainedByUs = true
			else
				t65.note = t48.note or "Waiting to start training"
				task.wait(0.5)
			end
		end

		return true
	end
}
local t67 = {
	"farm",
	t66.farm
}

t66.JOBS = {
	{
		"secret",
		function()
			return v390("autoSecret") and t52.secret()
		end
	},
	{
		"craft",
		function()
			return v390("autoCraft") and t49.craft()
		end
	},
	{
		"festclaim",
		function()
			return v390("autoFestClaim") and t49.claim()
		end
	},
	{
		"hatch",
		function()
			return v390("autoHatch") and t52.autoHatch()
		end
	},
	{
		"bench",
		function()
			return v390("autoBench") and t63.bench()
		end
	},
	{
		"fence",
		function()
			return v390("autoFence") and t63.fence()
		end
	},
	{
		"bow",
		function()
			return v390("autoBow") and t61.auto()
		end
	},
	t67
}
t66.tick = function()
	if t32.manual then
		task.wait(0.1)

		return
	end

	for _, job in ipairs(t66.JOBS) do
		if not v391("job" .. job[1]) then
			t32.job = job[1]

			local ok, result = pcall(job[2])

			if not ok then
				t32.blocked["job" .. job[1]] = os.clock() + 5

				continue
			end

			if result then
				return
			end
		end
	end

	t32.job = nil
	t65.note = "Nothing to do right now"

	if t32.holding then
		t50.release()
	end

	task.wait(0.3)
end
t66.KEYS = {
	"autoShoot",
	"autoTrain",
	"autoSecret",
	"autoCraft",
	"autoFestClaim",
	"autoHatch",
	"autoBench",
	"autoFence",
	"autoBow"
}
t66.any = function()
	for _, key in ipairs(t66.KEYS) do
		if v390(key) then
			return true
		end
	end

	return false
end
t66.refresh = function()
	if t66.any() then
		v402("Brain", 0, t66.tick)
	else
		v404("Brain")
		t32.job = nil
		t65.note = nil
		task.spawn(function()
			task.wait(0.1)
			t50.release()

			if t32.trainedByUs and t48.active() then
				t48.stop()
			end

			t32.trainedByUs = false
		end)
	end
end
t66.status = function()
	if not t66.any() then
		return "Off"
	end

	if t32.manual then
		return "Running your button action"
	end

	if not (t32.job ~= "farm" and t32.job) then
		return t65.note or "Starting"
	end

	return t66.LABELS[t32.job] or t32.job
end
t66.manual = function(p215)
	task.spawn(function()
		t32.manual = true

		local now = os.clock()

		while t35.Brain and t32.job and t32.job ~= "farm" and os.clock() - now < 3 do
			task.wait(0.05)
		end

		local ok, result = pcall(p215)

		if not ok then
			v405("NEOX HUB", tostring(result))
		end

		t32.manual = nil
	end)
end

local t68

t68 = {
	tick = function()
		if v390("autoPlace") then
			t52.autoPlace()
		end

		if v390("autoSell") then
			t54.auto("sellweak", t54.weakIds())
		end

		if v390("autoSellRarity") then
			t54.auto("sellrarity", t54.rarityIds())
		end

		if v390("keepFull") then
			t54.auto("sellroom", t54.roomIds(), 1)
		end

		if v390("autoDaily") and not v414("daily", nil) then
			t64.daily()
			v414("daily", 30)
		end

		if v390("autoGifts") and not v414("gifts", nil) then
			t64.gifts()
			v414("gifts", 45)
		end

		if v390("autoSpin") and not v414("spin", nil) then
			local v815 = v414
			local s7 = "spin"

			v815(s7, t64.spin() and 4 or 30)
		end

		if v390("autoIndex") and not v414("index", nil) then
			t64.index()
			v414("index", 30)
		end

		if v390("autoOffline") and not v414("offline", nil) then
			t64.offline()
			v414("offline", 60)
		end

		if v390("autoFree") and not v414("free", nil) then
			v414("free", t64.free() and 60 or 300)
		end
	end,
	KEYS = {
		"autoPlace",
		"autoSell",
		"autoSellRarity",
		"keepFull",
		"autoDaily",
		"autoGifts",
		"autoSpin",
		"autoIndex",
		"autoOffline",
		"autoFree"
	},
	any = function()
		for _, key in ipairs(t68.KEYS) do
			if v390(key) then
				return true
			end
		end

		return false
	end,
	refresh = function()
		if t68.any() then
			v402("Maint", 2, t68.tick)
		else
			v404("Maint")
		end
	end
}

local function v819()
	t66.refresh()
	t68.refresh()
end

local t69 = {
	known = nil
}

do
	t69.check = function()
		local known = {}
		local t70 = {}
		local v823 = t40.animals()

		for _, v in ipairs(v823) do
			known[v.Id] = true

			if t69.known and not t69.known[v.Id] then
				table.insert(t70, v)
			end
		end

		if #v823 == 0 and t69.known == nil then
			return
		end

		t69.known = known

		if not t33.rareAlerts then
			return
		end

		local alertRarity = t33.alertRarity and t40.rarityRank(t33.alertRarity) or 0

		if alertRarity <= 0 then
			alertRarity = 5
		end

		for _, v in ipairs(t70) do
			if alertRarity <= t40.rarityRank(t40.rarity(v)) then
				NX.notify("Rare Catch!", t40.name(v) .. " [" .. t40.rarity(v) .. (t40.mutated(v) and ", " .. tostring(v.Mutation) or "") .. "] $" .. t38.short(t40.income(v)) .. "/s", 8, true)
			end
		end
	end
end

do
	local t71

	t71 = {
		stop = function()
			if t71.bv then
				t71.bv:Destroy()
				t71.bv = nil
			end

			if t71.bg then
				t71.bg:Destroy()
				t71.bg = nil
			end

			local v830 = v409()

			if v830 then
				v830.PlatformStand = false
			end
		end,
		step = function()
			local v831 = v407()
			local v832 = v409()

			if not v831 then
				return
			end

			if not t71.bv or t71.bv.Parent ~= v831 then
				t71.stop()
				t71.bv = Instance.new("BodyVelocity")
				t71.bv.MaxForce = Vector3.new(1000000, 1000000, 1000000)
				t71.bv.Velocity = Vector3.zero
				t71.bv.Parent = v831
				t71.bg = Instance.new("BodyGyro")
				t71.bg.MaxTorque = Vector3.new(1000000, 1000000, 1000000)
				t71.bg.P = 9000
				t71.bg.Parent = v831
			end

			if v832 then
				v832.PlatformStand = true
			end

			local vector3 = Vector3.zero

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
				vector3 += Vector3.new(0, 1, 0)
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
				vector3 -= Vector3.new(0, 1, 0)
			end

			if v832 and v832.MoveDirection.Magnitude > 0 and vector3.Magnitude == 0 then
				vector3 = v832.MoveDirection
			end

			t71.bv.Velocity = vector3.Magnitude > 0 and vector3.Unit * t33.flySpeed or Vector3.zero
			t71.bg.CFrame = workspace.CurrentCamera.CFrame
		end
	}

	local t72

	t72 = {
		folder = function()
			if not t72.root or not t72.root.Parent then
				local Folder = Instance.new("Folder")

				Folder.Name = "NeoxSafaEsp"
				Folder.Parent = workspace.CurrentCamera or workspace
				t72.root = Folder
			end

			return t72.root
		end,
		set = function(p216, p217, p218, p219, p220, p221)
			local v836 = p216 .. ":" .. p217
			local v837 = t32.markers[v836]

			if not v837 then
				v837 = {
					group = p216,
					part = Instance.new("Part")
				}
				v837.part.Anchored = true
				v837.part.CanCollide = false
				v837.part.CanQuery = false
				v837.part.CanTouch = false
				v837.part.Transparency = 1
				v837.part.Size = Vector3.new(0.2, 0.2, 0.2)
				v837.part.Parent = t72.folder()
				v837.bb = Instance.new("BillboardGui")
				v837.bb.AlwaysOnTop = true
				v837.bb.Size = UDim2.fromOffset(200, 28)
				v837.bb.StudsOffset = Vector3.new(0, 2.5, 0)
				v837.bb.Adornee = v837.part
				v837.bb.Parent = t72.folder()
				v837.label = Instance.new("TextLabel")
				v837.label.BackgroundTransparency = 1
				v837.label.Size = UDim2.fromScale(1, 1)
				v837.label.Font = Enum.Font.GothamBold
				v837.label.TextSize = 13
				v837.label.TextStrokeTransparency = 0.4
				v837.label.Parent = v837.bb
				t32.markers[v836] = v837
			end

			v837.seen = true

			if p218 then
				v837.part.CFrame = CFrame.new(p218)
			end

			if p221 then
				if not v837.hl then
					v837.hl = Instance.new("Highlight")
					v837.hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					v837.hl.FillTransparency = 0.65
					v837.hl.Parent = t72.folder()
				end

				v837.hl.Adornee = p221
				v837.hl.FillColor = p220
				v837.hl.OutlineColor = p220
			end

			v837.label.Text = p219
			v837.label.TextColor3 = p220
		end
	}
	t72.sweep = function(p222)
		for k, marker in pairs(t32.markers) do
			if marker.group == p222 then
				if marker.seen then
					marker.seen = false
				else
					marker.part:Destroy()
					marker.bb:Destroy()

					if marker.hl then
						marker.hl:Destroy()
					end

					t32.markers[k] = nil
				end
			end
		end
	end
	t72.clear = function(p223)
		for k, marker in pairs(t32.markers) do
			if p223 == nil or marker.group == p223 then
				marker.part:Destroy()
				marker.bb:Destroy()

				if marker.hl then
					marker.hl:Destroy()
				end

				t32.markers[k] = nil
			end
		end
	end

	local function v842(p224)
		if p224 then
			if not t32.lightSaved then
				t32.lightSaved = {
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
					t32.atmo = t32.atmo or {}

					if t32.atmo[child] == nil then
						t32.atmo[child] = child.Density
					end

					child.Density = 0
				end
			end
		elseif t32.lightSaved then
			for k, v in pairs(t32.lightSaved) do
				pcall(function()
					Lighting[k] = v
				end)
			end

			t32.lightSaved = nil

			local pairs_ = pairs
			local atmo = t32.atmo or {}

			for k, v in pairs_(atmo) do
				if k.Parent then
					k.Density = v
				end
			end

			t32.atmo = nil
		end
	end
	local function v851(p225)
		if p225 then
			for _, descendant in ipairs(workspace:GetDescendants()) do
				if (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Beam") or descendant:IsA("Smoke") or descendant:IsA("Fire") or descendant:IsA("Sparkles")) and descendant.Enabled then
					t32.fxHidden[descendant] = true
					descendant.Enabled = false
				end
			end
		else
			for k in pairs(t32.fxHidden) do
				if k.Parent then
					pcall(function()
						k.Enabled = true
					end)
				end
			end

			table.clear(t32.fxHidden)
		end
	end
	local function v855(p226)
		local v856 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p226)
		local ok, result = pcall(function()
			return game:HttpGet(v856)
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
	local function v861(p227)
		pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, p227, LocalPlayer)
		end)
	end
	local function v862(p228)
		local t73 = {}
		local v864 = v855
		local v865 = p228 and "Asc" or "Desc"

		for _, v in ipairs(v864(v865)) do
			if v.id ~= game.JobId then
				if (v.playing or 0) < (v.maxPlayers or 0) then
					if p228 then
						if not ((v.playing or 0) > 0) then
							continue
						end
					end

					table.insert(t73, v)
				end
			end
		end

		if #t73 == 0 then
			return false
		end

		v861(p228 and t73[1].id or t73[math.random(1, #t73)].id)

		return true
	end
	local function v868()
		if #Players:GetPlayers() <= 1 then
			pcall(function()
				TeleportService:Teleport(game.PlaceId, LocalPlayer)
			end)
		else
			v861(game.JobId)
		end
	end
	local function v869(p229)
		if type(setfpscap) == "function" then
			pcall(setfpscap, p229)

			return true
		end

		return false
	end
	local function v870()
		t32.alive = false
		table.clear(t35)
		t50.release()

		if t51.set then
			task.spawn(t38.invoke, "Player", "SetShotPower", 0)
		end

		if t32.trainedByUs and t48.active() then
			task.spawn(t38.invoke, "Training", "Stop")
		end

		for k in pairs(t33) do
			if type(t33[k]) == "boolean" then
				t33[k] = false
			end
		end

		v842(false)
		v851(false)
		t71.stop()
		t72.clear()

		if t72.root then
			pcall(function()
				t72.root:Destroy()
			end)
		end

		for k in pairs(t32.noclipParts) do
			if k.Parent then
				k.CanCollide = true
			end
		end

		local v873 = v409()

		if v873 and t32.walkSet then
			v873.WalkSpeed = 20
		end

		if v873 and t32.jumpSet then
			v873.JumpPower = 50
		end

		pcall(function()
			RunService:Set3dRenderingEnabled(true)
		end)

		for _, v in ipairs(t34) do
			pcall(function()
				v:Disconnect()
			end)
		end

		table.clear(t34)
	end
	local function v876(p230, p231, p232)
		local v877 = NX.card(p230, p231)
		local ok, result = pcall(p232, v877)

		if not ok then
			pcall(function()
				v877:AddParagraph({
					Title = "This section hit an error",
					Content = tostring(result)
				})
			end)
		end
	end
	local function v880(p233, p234, p235, p236, p237, p238)
		return p233:AddToggle(p234, {
			Text = p235,
			Callback = function(p239)
				if p238 then
					p238(p239)
				end

				if p239 then
					v402(p234, p236, p237)
				else
					v404(p234)
				end
			end
		})
	end
	local function v881(p240, p241, p242)
		task.spawn(function()
			local v882
			local u883 = false
			local u884

			while t32.alive do
				if not u883 then
					u883 = true
					task.spawn(function()
						local ok, result = pcall(p241)

						if not ok then
							result = "Info unavailable right now"
						end

						u884 = result
						u883 = false
					end)
				end

				local v887 = u884

				if type(v887) == "string" and v887 ~= v882 then
					v882 = v887
					pcall(function()
						p240:SetText(v887)
					end)
				end

				task.wait(p242 or 0.5)
			end
		end)
	end
	local function v888(p243)
		local v889 = tonumber(p243)

		if v889 and v889 == v889 then
			return tostring(math.floor(v889))
		end

		return "0"
	end
	local function v890(p244)
		local function v891(p245)
			t33[p244] = p245
		end

		return v891
	end
	local function v892()
		local t74 = {}

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer then
				table.insert(t74, player.DisplayName)
			end
		end

		table.sort(t74)

		return t74
	end
	local function v896(p246)
		for _, player in ipairs(Players:GetPlayers()) do
			if player.DisplayName == p246 or player.Name == p246 then
				return player
			end
		end

		return nil
	end

	local t75 = {
		"Shooting Line",
		"My Plot",
		"Bench",
		"Bow Shop",
		"Sell Shop",
		"Fence Sign",
		"Spin Wheel",
		"Harvest Workshop"
	}

	local function v900(p247)
		if p247 == "Shooting Line" then
			local v901 = t47.lineCF()

			return v901 and v901.Position
		end

		if p247 == "My Plot" then
			return t47.plot()
		end

		if p247 == "Bench" then
			local v902 = t47.training()

			return v902 and v902 + Vector3.new(0, 3.5, 12)
		end

		if p247 == "Bow Shop" then
			local v903 = t47.bowShop()

			return v903 and v903 + Vector3.new(0, 3.5, 4)
		end

		if p247 == "Sell Shop" then
			local v904 = t47.sell()

			return v904 and v904 + Vector3.new(0, 3.5, 4)
		end

		if p247 == "Fence Sign" then
			local v905 = t47.fenceSign()

			return v905 and v905 + Vector3.new(0, 3.5, 4)
		end

		if p247 == "Spin Wheel" then
			local v906 = t47.spin()

			return v906 and v906 + Vector3.new(0, 3.5, 10)
		end

		if p247 ~= "Harvest Workshop" then
			return nil
		end

		local v907 = t47.fest()

		return v907 and v907 + Vector3.new(0, 3.5, 6)
	end
	local function v908(p248)
		if p248 then
			return t40.name(p248) .. " [" .. t40.rarity(p248) .. (t40.mutated(p248) and ", " .. tostring(p248.Mutation) or "") .. "] $" .. t38.short(t40.income(p248)) .. "/s"
		end

		return "None"
	end
	local function v909()
		local AreaPick
		local SellRarities
		local AlertRarity

		local function v913(p249, p250, p251, p252)
			return p249:AddToggle(p250, {
				Text = p251,
				Callback = function(p253)
					t33[p252] = p253

					if p252 == "autoShoot" or p252 == "autoTrain" then
						t32.phase = v390("autoShoot") and "shoot" or "train"
						t32.phaseSince = os.clock()
						t32.cycleShots = 0
					end

					if p252 == "autoTrain" and not p253 and t32.trainedByUs and not v390("autoShoot") then
						task.spawn(t48.stop)
						t32.trainedByUs = false
					end

					if not (p252 ~= "autoShoot" or p253) then
						task.spawn(t50.release)
					end

					v819()
				end
			})
		end
		local function v914(p254, p255, p256, p257)
			local _

			return p254:AddToggle(p255, {
				Text = p256,
				Callback = function(p258)
					t33[p257] = p258
					v819()
				end
			})
		end

		v876("Farming", "Status", function(p259)
			v881(p259:AddParagraph({
				Title = "Your Stats",
				Content = "Updating..."
			}), function()
				if not t40.ready() then
					return "Waiting for the game to load your data..."
				end

				local v919, v920 = t40.split()
				local v921 = t40.xpNeed()
				local v922 = t61.cfg()
				local List = v922 and v922.List and v922.List[t61.equipped()]
				local lastCatch = t32.lastCatch
				local v925 = t38.short(t40.money())
				local v926 = t38.short(t40.attr("IncomeRate"))
				local v927 = v888(t40.level())
				local v928 = t38.short(t40.attr("Xp"))
				local v929 = v921 > 0 and " / " .. t38.short(v921) or ""
				local v930 = t38.short(t40.power())
				local v931 = t40.areaName(t40.reach())
				local v932 = type(List) == "table" and tostring(List.Name) or "?"
				local v933 = v888(t40.lucky())
				local v934 = v888(#v919)
				local v935 = v888(t40.slots())
				local v936 = v888(#v920)
				local v937 = v888(t40.maxBackpack())
				local v938 = lastCatch

				if v938 then
					v938 = t40.name(lastCatch) .. " [" .. t40.rarity(lastCatch) .. "]" .. (t32.lastDistance and " " .. t38.short(t32.lastDistance) .. " studs" or "")
				end

				return "Money: $" .. v925 .. "  |  Income: $" .. v926 .. "/s" .. "\nLevel: " .. v927 .. "  |  XP: " .. v928 .. v929 .. "\nShot Power: " .. v930 .. " studs  |  Reach: " .. v931 .. "\nBow: " .. v932 .. "  |  Lucky Shots: " .. v933 .. "\nGarden: " .. v934 .. "/" .. v935 .. "  |  Backpack: " .. v936 .. "/" .. v937 .. "\nLast Catch: " .. (v938 or "-") .. "\nDoing: " .. t66.status()
			end, 0.5)
			v881(p259:AddParagraph({
				Title = "Session",
				Content = "Updating..."
			}), function()
				local stats = t32.stats

				return "Shots: " .. v888(stats.shots) .. "  |  Animals Caught: " .. v888(stats.caught) .. "  |  Lucky Shots Used: " .. v888(stats.lucky) .. "\nPlaced: " .. v888(stats.placed) .. "  |  Sold: " .. v888(stats.sold) .. "  |  Eggs Hatched: " .. v888(stats.hatched + stats.secret) .. "\nUpgrades: " .. v888(stats.upgrades) .. "  |  Bows Bought: " .. v888(stats.bows) .. "  |  x2 Taps: " .. v888(stats.taps) .. "\nArrows Crafted: " .. v888(stats.crafted) .. "  |  Rewards Claimed: " .. v888(stats.claims)
			end, 1)
			p259:AddButton({
				Text = "Reset Session Stats",
				Func = function()
					for k in pairs(t32.stats) do
						t32.stats[k] = 0
					end
				end
			})
		end)
		v876("Farming", "Auto Shoot", function(p260)
			v913(p260, "AutoShoot", "Instant Auto Shoot (Perfect Power)", "autoShoot")
			AreaPick = p260:AddDropdown("AreaPick", {
				Text = "Target Area",
				Values = {},
				Callback = function(p261)
					t33.areaPick = p261

					if v390("aimArea") then
						task.spawn(t51.apply)
					end
				end
			})
			p260:AddToggle("AimArea", {
				Text = "Shoot At Target Area",
				Callback = function(p262)
					t33.aimArea = p262
					task.spawn(t51.apply)
				end
			})
			p260:AddToggle("AutoLucky", {
				Text = "Auto Use Saved Lucky Shots",
				Callback = v890("autoLucky")
			})
		end)
		v876("Farming", "Auto Train", function(p263)
			v913(p263, "AutoTrain", "Auto Train (Bench Press)", "autoTrain")
			p263:AddToggle("AutoTap", {
				Text = "Auto Tap x2 Training Bonus",
				Callback = v890("autoTap")
			})
		end)
		v876("Farming", "Train And Shoot Cycle", function(p264)
			p264:AddParagraph({
				Title = "How It Works",
				Content = "When Auto Shoot and Auto Train are both on, the hub shoots for a while, trains for a while, then repeats. Training gives XP, XP gives levels, and levels make your arrows reach further areas."
			})
			p264:AddSlider("CycleShots", {
				Text = "Shots Before Training",
				Min = 1,
				Max = 50,
				Default = 10,
				Rounding = 0,
				Callback = v890("cycleShots")
			})
			p264:AddSlider("CycleTrain", {
				Text = "Training Time (Seconds)",
				Min = 10,
				Max = 600,
				Default = 60,
				Rounding = 0,
				Callback = v890("cycleTrain")
			})
			p264:AddToggle("TrainToArea", {
				Text = "Train Until Next Area Is In Reach",
				Callback = v890("trainToArea")
			})
		end)
		v876("Animals", "Garden", function(p265)
			v881(p265:AddParagraph({
				Title = "Garden",
				Content = "Updating..."
			}), function()
				local v941, v942 = t40.split()
				local v943
				local v944

				for _, v in ipairs(v941) do
					local v947 = t40.income(v)

					if not v944 or v944 < v947 then
						v943 = v
						v944 = v947
					end
				end

				local v948 = t40.worstPlaced(v941)

				return "Placed: " .. v888(#v941) .. "/" .. v888(t40.slots()) .. "  |  In Backpack: " .. v888(#v942) .. "\nBest Animal: " .. v908(v943) .. "\nWeakest Placed: " .. (v948 and "$" .. t38.short(v948) .. "/s" or "None") .. "\nBetter Animal Waiting: " .. (t52.betterWaiting() and "Yes" or "No") .. "\nReady To Sell: " .. v888(#t54.weakIds())
			end, 1)
			v914(p265, "AutoPlace", "Auto Place Best Animals", "autoPlace")
		end)
		v876("Animals", "Eggs", function(p266)
			v881(p266:AddParagraph({
				Title = "Eggs",
				Content = "Updating..."
			}), function()
				local t76 = {}

				for _, v in ipairs(t52.eggs()) do
					local v952 = tostring(v:GetAttribute("EggKey"))

					t76[v952] = (t76[v952] or 0) + 1
				end

				local t77 = {}

				for k, v in pairs(t76) do
					table.insert(t77, k .. " x" .. v)
				end

				table.sort(t77)

				local v956 = t52.secretModel()

				return "Eggs: " .. (#t77 > 0 and table.concat(t77, ", ") or "None") .. "\nSecret OP Egg: " .. (t52.secretReady() and "READY" or v956 and "Not ready yet" or "Not on your plot") .. (t52.note and "\nLast Message: " .. t52.note or "")
			end, 1)
			v913(p266, "AutoSecret", "Auto Hatch Secret OP Egg", "autoSecret")
			v913(p266, "AutoHatch", "Auto Hatch Eggs", "autoHatch")
		end)
		v876("Animals", "Instant", function(p267)
			p267:AddButton({
				Text = "Place Best Animals Now",
				Func = function()
					task.spawn(function()
						local v957 = t52.placeBest()

						v405("Animals", v957.Ok and "Placed your best animals." or t38.reason(v957))
					end)
				end
			})
			p267:AddButton({
				Text = "Hatch All Eggs Now",
				Func = function()
					t66.manual(function()
						local v958 = t52.eggs()

						if #v958 == 0 then
							v405("Eggs", "You have no eggs.")

							return
						end

						local n8 = 0

						for _, v in ipairs(v958) do
							local v962 = t52.hatch(v)

							if not v962.Ok then
								v405("Eggs", t38.reason(v962))

								break
							end

							n8 += 1
							task.wait(1)
						end

						if n8 > 0 then
							v405("Eggs", "Hatching " .. n8 .. " egg" .. (n8 == 1 and "" or "s") .. ".")
						end
					end)
				end
			})
		end)

		local InvPick
		local GardenPick
		local t78 = {}
		local t79 = {}

		local function v967()
			local v968, v969, v970, v971 = t54.lists()

			t78 = v969
			t79 = v971
			t33.invPick = {}
			t33.gardenPick = {}
			pcall(function()
				InvPick:SetValues(v968)
			end)
			pcall(function()
				GardenPick:SetValues(v970)
			end)
		end
		local function v972(p268, p269)
			local t80 = {}
			local v974 = p268 or {}

			for k, v in pairs(v974) do
				if v and p269[k] then
					table.insert(t80, p269[k])
				end
			end

			return t80
		end

		task.spawn(function()
			local v977

			while t32.alive do
				task.wait(4)

				local v978, v979 = t40.split()
				local v980 = #v978 .. ":" .. #v979

				if v980 ~= v977 then
					if next(t33.invPick or {}) == nil then
						if next(t33.gardenPick or {}) == nil then
							v977 = v980
							pcall(v967)
						end
					end
				end
			end
		end)
		v876("Sell", "Overview", function(p270)
			v881(p270:AddParagraph({
				Title = "Animals",
				Content = "Updating..."
			}), function()
				local v981, v982 = t40.split()

				return "Backpack: " .. v888(#v982) .. "/" .. v888(t40.maxBackpack()) .. " animals (worth $" .. t38.short(t54.value(v982)) .. ")" .. "\nGarden: " .. v888(#v981) .. " animals (worth $" .. t38.short(t54.value(v981)) .. ")" .. "\nSold This Session: " .. v888(t32.stats.sold)
			end, 1)
			p270:AddButton({
				Text = "Refresh Animal Lists",
				Func = v967
			})
		end)
		v876("Sell", "Backpack", function(p271)
			InvPick = p271:AddDropdown("InvPick", {
				Text = "Backpack Animals",
				Values = {},
				Multi = true,
				Callback = v890("invPick")
			})
			p271:AddButton({
				Text = "Sell Selected",
				Func = function()
					local v983 = v972(t33.invPick, t78)

					if #v983 ~= 0 then
						task.spawn(function()
							local _, v985 = t54.run(v983)

							v405("Sell", v985)
							v967()
						end)

						return
					end

					v405("Sell", "Pick animals from the list first.")
				end
			})
			p271:AddButton({
				Text = "Sell All Backpack",
				Func = function()
					task.spawn(function()
						local _, v987 = t54.all()

						v405("Sell", v987)
						v967()
					end)
				end
			})
		end)
		v876("Sell", "Garden", function(p272)
			GardenPick = p272:AddDropdown("GardenPick", {
				Text = "Garden Animals",
				Values = {},
				Multi = true,
				Callback = v890("gardenPick")
			})
			p272:AddButton({
				Text = "Sell Selected",
				Func = function()
					local v988 = v972(t33.gardenPick, t79)

					if #v988 == 0 then
						v405("Sell", "Pick animals from the list first.")

						return
					end

					task.spawn(function()
						local _, v990 = t54.run(v988)

						v405("Sell", v990)
						v967()
					end)
				end
			})
		end)
		v876("Sell", "Auto Sell", function(p273)
			p273:AddParagraph({
				Title = "How It Works",
				Content = "Weaker animals are backpack animals that earn less than your weakest placed animal. They are only sold when your garden is full. Locked, bought and protected animals are never sold, and mutated animals are kept unless you allow them below."
			})
			v914(p273, "AutoSell", "Auto Sell Weaker Animals", "autoSell")
			p273:AddSlider("SellAt", {
				Text = "Sell When This Many Are Ready",
				Min = 1,
				Max = 30,
				Default = 5,
				Rounding = 0,
				Callback = v890("sellAt")
			})
			SellRarities = p273:AddDropdown("SellRarities", {
				Text = "Always Sell These Rarities",
				Values = {},
				Multi = true,
				Callback = v890("sellRarities")
			})
			v914(p273, "AutoSellRarity", "Auto Sell Chosen Rarities", "autoSellRarity")
			v914(p273, "KeepFull", "Never Let Backpack Fill Up", "keepFull")
			p273:AddToggle("SellMutated", {
				Text = "Also Sell Mutated Animals",
				Callback = v890("sellMutated")
			})
		end)

		local BowPick

		local function v992()
			local t81 = {}

			for _, v in ipairs(t61.rows()) do
				table.insert(t81, v.label)
			end

			t33.bowPick = nil
			pcall(function()
				BowPick:SetValues(t81)
			end)
		end

		v876("Shop", "Bows", function(p274)
			v881(p274:AddParagraph({
				Title = "Bows",
				Content = "Updating..."
			}), function()
				local v996
				local v997

				for _, v in ipairs(t61.rows()) do
					if v.i == t61.equipped() then
						v996 = v
					end

					if not v.owned and not v997 then
						v997 = v
					end
				end

				return "Equipped: " .. (v996 and v996.name .. " (" .. tostring(v996.bow.Rarity) .. ")" or "?") .. "\nNext Bow: " .. (v997 and v997.name .. " for $" .. t38.short(v997.bow.Price) or "All bows owned") .. "\nMoney: $" .. t38.short(t40.money()) .. (t61.note and "\nLast Message: " .. t61.note or "")
			end, 1)
			BowPick = p274:AddDropdown("BowPick", {
				Text = "Bow",
				Values = {},
				Callback = v890("bowPick")
			})

			local function v1000()
				local v1001 = t61.indexFor(t33.bowPick)

				if not v1001 then
					v405("Shop", "Pick a bow first.")

					return
				end

				t66.manual(function()
					local BuyBow = t61.call("BuyBow", v1001)

					if BuyBow.Ok then
						local stats = t32.stats

						stats.bows += 1
					end

					v405("Shop", BuyBow.Ok and "Bow bought!" or t38.reason(BuyBow))
					v992()
				end)
			end

			p274:AddButton({
				Text = "Buy Selected Bow",
				Func = v1000
			})
			p274:AddButton({
				Text = "Equip Selected Bow",
				Func = function()
					local v1004 = t61.indexFor(t33.bowPick)

					if not v1004 then
						v405("Shop", "Pick a bow first.")

						return
					end

					t66.manual(function()
						local EquipBow = t61.call("EquipBow", v1004)

						v405("Shop", EquipBow.Ok and "Bow equipped." or t38.reason(EquipBow))
						v992()
					end)
				end
			})
			v913(p274, "AutoBow", "Auto Buy And Equip Best Bow", "autoBow")
		end)
		v876("Upgrades", "Upgrades", function(p275)
			v881(p275:AddParagraph({
				Title = "Next Upgrades",
				Content = "Updating..."
			}), function()
				local v1006, v1007, v1008 = t63.benchNext()
				local v1009 = t63.fenceNext()
				local v1010 = v1008 == "Max" and "Maxed" or v1008 == "Soon" and "Coming soon" or v1006 and tostring(v1006.Name) .. " ($" .. t38.short(v1006.Price) .. ")" or "Maxed"
				local v1011 = v1007 and tostring(v1007.Name) .. " (" .. t38.short(v1007.XpPerRep) .. " XP per rep)" or "None"
				local v1012 = v888(t40.slots())
				local v1013 = v1009 and v888(v1009.Slots) .. " slots ($" .. t38.short(v1009.Price) .. ")" or "Maxed"
				local v1014 = t38.short(t40.money())
				local v1015 = t63.note and "\nLast Message: " .. t63.note

				return "Bench: " .. v1011 .. "  ->  " .. v1010 .. "\nFence: " .. v1012 .. " slots  ->  " .. v1013 .. "\nMoney: $" .. v1014 .. (v1015 or "")
			end, 1)
			v913(p275, "AutoBench", "Auto Upgrade Bench", "autoBench")
			v913(p275, "AutoFence", "Auto Upgrade Fence", "autoFence")
		end)
		v876("Events", "Harvest Festival", function(p276)
			v881(p276:AddParagraph({
				Title = "Harvest Festival",
				Content = "Updating..."
			}), function()
				if not t49.mod() then
					return "This event is not in the game right now."
				end

				local v1016 = t49.open() and "OPEN" or "Closed"
				local v1017 = v888(t49.count("TotalMaterials"))
				local v1018 = v888(t49.count("TotalArrows"))

				return "Festival: " .. v1016 .. "\nMaterials: " .. v1017 .. "  |  Arrows: " .. v1018 .. "\nRewards Ready: " .. v888(t49.count("RewardsPending")) .. (t49.note and "\nLast Message: " .. t49.note or "")
			end, 1)
			v913(p276, "AutoCraft", "Auto Craft Harvest Arrows", "autoCraft")
			v913(p276, "AutoFestClaim", "Auto Claim Fletcher Rewards", "autoFestClaim")
			p276:AddToggle("AutoArrow", {
				Text = "Auto Use Harvest Arrows On Shots",
				Callback = v890("autoArrow")
			})
		end)
		v876("Rewards", "Auto Claim", function(p277)
			v881(p277:AddParagraph({
				Title = "Rewards",
				Content = "Updating..."
			}), function()
				local v1019 = t64.data()

				return "Daily Reward: " .. (t64.dailyReady() and "Ready" or "Claimed") .. "\nSpins: " .. v888(v1019.Spins) .. (t64.spinsReady() and "  (spin ready)" or "") .. "\nFree Gift: " .. (v1019.FreeClaimed == true and "Claimed" or "Not claimed")
			end, 2)
			v914(p277, "AutoDaily", "Auto Claim Daily Reward", "autoDaily")
			v914(p277, "AutoGifts", "Auto Claim Playtime Gifts", "autoGifts")
			v914(p277, "AutoSpin", "Auto Spin The Wheel", "autoSpin")
			v914(p277, "AutoIndex", "Auto Claim Index Rewards", "autoIndex")
			v914(p277, "AutoOffline", "Auto Collect Offline Earnings", "autoOffline")
			v914(p277, "AutoFree", "Auto Claim Free Gift", "autoFree")
			p277:AddButton({
				Text = "Claim Everything Now",
				Func = function()
					task.spawn(function()
						local claims = t32.stats.claims

						t64.daily()
						t64.gifts()
						t64.index()
						t64.offline()
						t64.free()
						v405("Rewards", "Claimed " .. v888(t32.stats.claims - claims) .. " rewards.")
					end)
				end
			})
		end)
		v876("Player", "Movement", function(p278)
			v880(p278, "WalkOn", "Walk Speed", 0.1, function()
				local v1021 = v409()

				if v1021 and v1021.WalkSpeed > 0 then
					v1021.WalkSpeed = t33.walkSpeed
					t32.walkSet = true
				end
			end, function(p279)
				local v1022 = v409()

				if not p279 and v1022 and t32.walkSet then
					v1022.WalkSpeed = 20
					t32.walkSet = false
				end
			end)
			p278:AddSlider("WalkSpeed", {
				Text = "Walk Speed Value",
				Min = 20,
				Max = 150,
				Default = 20,
				Callback = v890("walkSpeed")
			})
			v880(p278, "JumpOn", "Jump Power", 0.2, function()
				local v1023 = v409()

				if v1023 then
					v1023.UseJumpPower = true
					v1023.JumpPower = t33.jumpPower
					t32.jumpSet = true
				end
			end, function(p280)
				local v1024 = v409()

				if not p280 and v1024 and t32.jumpSet then
					v1024.JumpPower = 50
					t32.jumpSet = false
				end
			end)
			p278:AddSlider("JumpPower", {
				Text = "Jump Power Value",
				Min = 50,
				Max = 200,
				Default = 50,
				Callback = v890("jumpPower")
			})
			p278:AddToggle("InfJump", {
				Text = "Infinite Jump",
				Callback = v890("infJump")
			})
			v880(p278, "Fly", "Fly", 0, t71.step, function(p281)
				if not p281 then
					t71.stop()
				end
			end)
			p278:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Min = 20,
				Max = 250,
				Default = 60,
				Callback = v890("flySpeed")
			})
			v880(p278, "Noclip", "Noclip", 0, function()
				local v1025 = v406()
				local descendants = v1025

				descendants = descendants and v1025:GetDescendants() or {}

				for _, descendant in ipairs(descendants) do
					if descendant:IsA("BasePart") and descendant.CanCollide then
						t32.noclipParts[descendant] = true
						descendant.CanCollide = false
					end
				end
			end, function(p282)
				if not p282 then
					for k in pairs(t32.noclipParts) do
						if k.Parent then
							k.CanCollide = true
						end
					end

					table.clear(t32.noclipParts)
				end
			end)
		end)
		v876("Player", "Protection", function(p283)
			p283:AddToggle("AntiAfk", {
				Text = "Anti AFK",
				Callback = v890("antiAfk")
			})
			p283:AddToggle("AutoReconnect", {
				Text = "Auto Reconnect On Kick",
				Callback = v890("autoReconnect")
			})
		end)
		v876("Teleport", "Places", function(p284)
			p284:AddDropdown("PlacePick", {
				Text = "Place",
				Values = t75,
				Callback = v890("placePick")
			})
			p284:AddButton({
				Text = "Teleport To Place",
				Func = function()
					if not t33.placePick then
						v405("Teleport", "Pick a place first.")

						return
					end

					local v1030 = v900(t33.placePick)

					if v1030 then
						v411(CFrame.new(v1030))
					else
						v405("Teleport", "That place isn't loaded right now.")
					end
				end
			})
		end)
		v876("Teleport", "Players", function(p285)
			local PlayerPick = p285:AddDropdown("PlayerPick", {
				Text = "Player",
				Values = v892(),
				Callback = v890("playerPick")
			})

			p285:AddButton({
				Text = "Refresh Players",
				Func = function()
					pcall(function()
						PlayerPick:SetValues(v892())
					end)
				end
			})
			p285:AddButton({
				Text = "Teleport To Player",
				Func = function()
					local playerPick = t33.playerPick and v896(t33.playerPick)
					local HumanoidRootPart = playerPick and playerPick.Character and playerPick.Character:FindFirstChild("HumanoidRootPart")

					if HumanoidRootPart then
						v411(HumanoidRootPart.CFrame * CFrame.new(0, 0, 4))
					else
						v405("Teleport", "Pick a player first.")
					end
				end
			})
		end)
		v876("Visuals", "World", function(p286)
			v880(p286, "FullBright", "Full Bright", 1, function()
				v842(true)
			end, function(p287)
				if not p287 then
					v842(false)
				end
			end)
			p286:AddToggle("NoEffects", {
				Text = "Remove Particles",
				Callback = v851
			})
		end)
		v876("Visuals", "Alerts", function(p288)
			p288:AddToggle("RareAlerts", {
				Text = "Rare Catch Alerts",
				Callback = v890("rareAlerts")
			})
			AlertRarity = p288:AddDropdown("AlertRarity", {
				Text = "Alert From Rarity",
				Values = {},
				Callback = v890("alertRarity")
			})
		end)
		v876("Performance", "Performance", function(p289)
			p289:AddToggle("FpsCapOn", {
				Text = "FPS Cap",
				Callback = function(p290)
					t33.fpsCapOn = p290

					if not v869(p290 and (t33.fps or 240) or 0) and p290 then
						v405("Performance", "Your executor does not support FPS cap.")
					end
				end
			})
			p289:AddSlider("FpsValue", {
				Text = "Max FPS",
				Min = 15,
				Max = 360,
				Default = 240,
				Callback = function(p291)
					t33.fps = p291

					if t33.fpsCapOn then
						v869(p291)
					end
				end
			})
			p289:AddToggle("NoRender", {
				Text = "No Rendering",
				Callback = function(p292)
					pcall(function()
						RunService:Set3dRenderingEnabled(not p292)
					end)
				end
			})
		end)
		v876("Server", "Server", function(p293)
			p293:AddButton({
				Text = "Rejoin",
				Func = v868
			})
			p293:AddButton({
				Text = "Server Hop",
				Func = function()
					task.spawn(function()
						if not v862(false) then
							v405("Server", "No other server found.")
						end
					end)
				end
			})
			p293:AddButton({
				Text = "Join Smallest Server",
				Func = function()
					task.spawn(function()
						if not v862(true) then
							v405("Server", "No other server found.")
						end
					end)
				end
			})
		end)
		v876("Server", "Utility", function(p294)
			p294:AddButton({
				Text = "Copy Job Id",
				Func = function()
					if type(setclipboard) == "function" then
						pcall(setclipboard, game.JobId)
						v405("Server", "Job Id copied.")
					end
				end
			})
		end)
		task.spawn(function()
			task.wait(0.5)

			local function v1034(p295, p296)
				if p295 and type(p296) == "table" and #p296 > 0 then
					pcall(function()
						p295:SetValues(p296)
					end)
				end
			end

			for i = 1, 30 do
				local v1036 = t40.areaNames()
				local v1037 = t40.rarityList()

				v1034(AreaPick, v1036)
				v1034(SellRarities, v1037)
				v1034(AlertRarity, v1037)
				pcall(v992)
				pcall(v967)

				if #v1036 > 0 and #v1037 > 0 and t40.ready() then
					break
				end

				task.wait(2)
			end

			if not t40.ready() then
				NX.notify("NEOX HUB", "Can't read your game data yet. Auto Shoot and Auto Train still work, but stats and animal lists will stay empty until the game sends your data.", 10, true)
			end
		end)
	end
	local function v1038()
		local ok, result = pcall(v909)

		if not ok then
			NX.notify("NEOX HUB", "Menu error: " .. tostring(result), 20, true)
		end
	end

	task.spawn(function()
		for i = 1, 60 do
			local Training = t38.remote("Training", "Bonus")

			if not Training or not Training:IsA("RemoteEvent") then
				task.wait(1)

				continue
			end

			v400(Training.OnClientEvent, t48.onBonus)

			return
		end
	end)
	task.spawn(function()
		while t32.alive do
			pcall(t69.check)
			task.wait(1.5)
		end
	end)
	v400(UserInputService.JumpRequest, function()
		if t33.infJump then
			local v1043 = v409()

			if v1043 then
				v1043:ChangeState(Enum.HumanoidStateType.Jumping)
			end
		end
	end)
	v400(LocalPlayer.Idled, function()
		if t33.antiAfk then
			pcall(function()
				VirtualUser:CaptureController()
				VirtualUser:ClickButton2(Vector2.new())
			end)
		end
	end)
	v400(GuiService.ErrorMessageChanged, function()
		if t33.autoReconnect then
			task.delay(4, v868)
		end
	end)
	v400(LocalPlayer.CharacterAdded, function()
		t32.holding = false
	end)
	table.insert(NX.unloadHooks, v870)
	v376:CreateWindow({
		OnUnlocked = v1038
	})
end