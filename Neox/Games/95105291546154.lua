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

	if type(_G_.NEOX_HMR_Unload) == "function" then
		pcall(_G_.NEOX_HMR_Unload)
	end

	local t1 = {
		TITLE = "NEOX HUB - 100 Miles Down the River",
		LOGO = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
		DIR = "NEOX HUB/100 Miles Down the River",
		Registry = {},
		Toggles = {},
		pickers = {},
		connections = {},
		unloadHooks = {},
		alerts = true,
		alive = true
	}
	local v14 = typeof(readfile) == "function" and typeof(writefile) == "function" and typeof(isfile) == "function" and typeof(isfolder) == "function"

	v14 = v14 and typeof(makefolder) == "function"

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
	pcall(function()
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
	end)

	local t2 = {
		{
			"Home",
			"house"
		},
		{
			"Farming",
			"axe",
			"Main"
		},
		{
			"Combat",
			"swords",
			"Main"
		},
		{
			"Raft",
			"sailboat",
			"Main"
		},
		{
			"Camping",
			"tent",
			"Main"
		},
		{
			"Explore",
			"compass",
			"Main"
		},
		{
			"Survival",
			"heart-pulse",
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
			"Alerts",
			"bell",
			"Looks"
		},
		{
			"Lobby",
			"door-open",
			"Tools"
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
		KillAura = true,
		FarmWood = true,
		FarmEmbers = true,
		AutoPaddle = true,
		AutoCook = true
	}

	local function title(p3)
		local v34 = tostring(p3 or "")

		return t4[v34] or v34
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
		Farming = {
			{
				"Overview",
				"activity",
				true
			},
			{
				"Auto Farm",
				"axe",
				true
			},
			{
				"Fishing",
				"fish",
				true
			}
		},
		Combat = {
			{
				"Kill Aura",
				"swords",
				true
			},
			{
				"Hunting",
				"crosshair",
				true
			},
			{
				"Weapons",
				"axe",
				true
			},
			{
				"Danger",
				"triangle-alert",
				true
			}
		},
		Raft = {
			{
				"Boarding",
				"anchor",
				true
			},
			{
				"Paddling",
				"sailboat",
				true
			},
			{
				"Raft Care",
				"hammer",
				true
			},
			{
				"Engine",
				"fuel",
				true
			},
			{
				"Upgrades",
				"wrench",
				true
			}
		},
		Camping = {
			{
				"Status",
				"activity",
				true
			},
			{
				"Campfire",
				"flame",
				true
			},
			{
				"Cooking",
				"cooking-pot",
				true
			},
			{
				"Trader",
				"store",
				true
			},
			{
				"Night",
				"moon",
				true
			}
		},
		Explore = {
			{
				"Lore",
				"book-open",
				true
			},
			{
				"Pets",
				"paw-print",
				true
			},
			{
				"River Folk",
				"users",
				true
			},
			{
				"Sparks",
				"sparkles",
				true
			},
			{
				"Beacon",
				"flame",
				true
			}
		},
		Survival = {
			{
				"Vitals",
				"activity",
				true
			},
			{
				"Food",
				"drumstick",
				true
			},
			{
				"Healing",
				"heart-pulse",
				true
			},
			{
				"Protection",
				"shield",
				true
			},
			{
				"Revive",
				"hand-heart",
				true
			}
		},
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
				"Raft",
				"sailboat",
				true
			},
			{
				"Places",
				"map-pin",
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
				"ESP",
				"scan-eye",
				true
			},
			{
				"World",
				"sun",
				true
			}
		},
		Alerts = { {
			"Alerts",
			"bell",
			true
		} },
		Lobby = {
			{
				"Game Over",
				"flag",
				true
			},
			{
				"Play",
				"play",
				true
			},
			{
				"Classes",
				"graduation-cap",
				true
			},
			{
				"Rewards",
				"gift",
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

	local function v41(p4)
		if p4.obj then
			return p4.obj
		end

		local Server = t1.tabs[p4.tabName] or t1.tabs.Server
		local v43 = t6[p4.tabName .. "/" .. p4.header]

		if not v43 then
			t1.extraOrder += 10
			v43 = {
				order = t1.extraOrder,
				opened = false
			}
		end

		local function v44(p5)
			local ok2, result2 = pcall(function()
				return Server:Section({
					Title = p4.header,
					Icon = p5,
					Box = true,
					BoxBorder = true,
					Opened = v43.opened,
					TextSize = 17
				})
			end)

			if ok2 and type(result2) == "table" and type(result2.Toggle) == "function" then
				return result2
			end

			return nil
		end

		local icon = v43.icon and v44(v43.icon) or v44(nil)

		if icon then
			pcall(function()
				icon.ElementFrame.LayoutOrder = v43.order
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
			local v50 = v41(p6)
			local v51 = v50[v](v50, p7)

			if v == "Button" then
				pcall(function()
					local ButtonIcon = v51.UIElements and v51.UIElements.ButtonIcon

					if ButtonIcon then
						ButtonIcon.Visible = false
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

		if v58 == "" or not t1.alerts and not p13 then
			return
		end

		pcall(function()
			local v59 = v21
			local Notify = v21.Notify
			local t9 = {
				Title = tostring(p10 or "NEOX HUB"),
				Content = v58
			}

			t9.Duration = tonumber(p12) or 4
			t9.Icon = "bell"
			Notify(v59, t9)
		end)
	end

	t1.notify = notify
	t8.Notify = function(p14, p15, p16, p17)
		notify("NEOX HUB", p16, p17)
	end
	t8.T = function(p18, p19)
		return p19
	end

	local function v62(p20)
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
	local function v66(p21, p22)
		local t11 = {}
		local v68 = p22 or {}

		for _, v in ipairs(v68) do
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
	local function v73(p23, p24)
		p23.Value = p24

		if p23.building or not p23.Callback then
			return
		end

		local ok2, result2 = pcall(p23.Callback, p24)

		if not ok2 then
			warn("[NEOX HUB] " .. tostring(p23.Idx) .. ": " .. tostring(result2))
		end
	end
	local function v76(p25, p26)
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
			local v83 = p28 == true

			if not v76(p27, v83) then
				v83 = false
			end

			p27.building = true
			pcall(function()
				p27.element:Set(v83)
			end)
			p27.building = false

			if not (p27.Value == v83 and p27.Initialized) then
				p27.Initialized = true
				v73(p27, v83)
			end
		elseif Type == "Slider" then
			local v84 = math.clamp(tonumber(p28) or p27.Default, p27.Min, p27.Max)

			p27.building = true
			pcall(function()
				p27.element:Set(v84)
			end)
			p27.building = false
			v73(p27, v84)
		elseif Type ~= "Dropdown" then
			local v85 = tostring(p28 or "")

			p27.building = true
			pcall(function()
				p27.element:Set(v85)
			end)
			p27.building = false
			v73(p27, v85)
		elseif p27.Multi then
			local v86 = v62(p28)

			p27.building = true
			pcall(function()
				p27.element:Select(v66(v86, p27.Values))
			end)
			p27.building = false
			v73(p27, v86)
		else
			if type(p28) == "number" then
				p28 = p27.Values[p28]
			end

			if p28 == nil then
				return
			end

			p27.building = true

			local function v87()
				p27.element:Select(p28)
			end

			pcall(v87)
			p27.building = false
			v73(p27, p28)
		end
	end
	t12.SetValues = function(p29, p30)
		p29.Values = type(p30) == "table" and p30 or {}
		p29.building = true
		pcall(function()
			p29.element:Refresh(p29.Values)
		end)

		if p29.Multi then
			pcall(function()
				local element = p29.element
				local v89 = element
				local Select = element.Select

				Select(v89, v66(p29.Value or {}, p29.Values))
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

		p33.Callback = function(p35)
			if Callback then
				Callback(p35)
			end

			p34(p35)
		end

		return p33
	end
	t12.AddKeyPicker = function(p36, p37, p38)
		if p36.Type ~= "Toggle" or p36.picker then
			return p36
		end

		p36.picker = {
			text = p36.title .. " Key",
			default = type(p38) == "table" and p38.Default or nil,
			toggle = p36,
			key = tostring(p37 or p36.Idx .. "Key")
		}
		t1.pickers[#t1.pickers + 1] = p36.picker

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
			v73(p39, false)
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

			local v93 = table.find(t1.order, p39.Idx)

			if v93 then
				table.remove(t1.order, v93)
			end
		end

		if p39.picker then
			local v94 = table.find(t1.pickers, p39.picker)

			if v94 then
				table.remove(t1.pickers, v94)
			end

			p39.picker = nil
		end
	end

	local function v95(p40, p41, p42, p43, p44)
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

	local t13 = {}

	t13.__index = t13
	t13.AddToggle = function(p45, p46, p47)
		local v99 = p47 or {}
		local obj = setmetatable({
			Value = false,
			Callback = v99.Callback,
			building = true,
			title = title(v99.Text),
			Initialized = true
		}, t12)

		v95(obj, "Toggle", p46, false, v99.NoSave)
		obj.element = p45.tab:Toggle({
			Title = obj.title,
			Value = false,
			Callback = function(p48)
				local value = p48 == true

				if obj.building then
					obj.Value = value

					return
				end

				if not value or v76(obj, true) then
					v73(obj, value)

					return
				end

				obj.building = true
				pcall(function()
					obj.element:Set(false)
				end)
				obj.building = false
				obj.Value = false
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
	t13.AddCheckbox = t13.AddToggle
	t13.AddSlider = function(p49, p50, p51)
		local v102 = p51 or {}
		local v103 = tonumber(v102.Min) or 0
		local v104 = tonumber(v102.Max) or 100
		local v105 = math.clamp(tonumber(v102.Default) or v103, v103, v104)
		local v106 = tonumber(v102.Rounding) or 0
		local v107 = v106 > 0 and 10 ^ (-v106) or 1
		local obj = setmetatable({
			Value = v105,
			Min = v103,
			Max = v104,
			Callback = v102.Callback,
			building = true,
			title = title(v102.Text)
		}, t12)

		v95(obj, "Slider", p50, v105, v102.NoSave)
		obj.element = p49.tab:Slider({
			Title = obj.title,
			Step = v107,
			Value = {
				Min = v103,
				Max = v104,
				Default = v105
			},
			Callback = function(p52)
				local v109 = tonumber(p52) or v105
				local v110

				if v106 > 0 then
					local v111 = 10 ^ v106

					v110 = math.floor(v109 * v111 + 0.5) / v111
				else
					v110 = math.floor(v109 + 0.5)
				end

				v73(obj, v110)
			end
		})
		obj.building = false
		obj.box = p49.tab
		p49.tab.count = (p49.tab.count or 0) + 1

		return obj
	end
	t13.AddDropdown = function(p53, p54, p55)
		local v112 = p55 or {}
		local Values = type(v112.Values) == "table" and v112.Values or {}
		local v114 = v112.Multi == true
		local v115 = v114 and {} or nil
		local obj = setmetatable({
			Value = v115,
			Values = Values,
			Multi = v114,
			Callback = v112.Callback,
			building = true,
			title = title(v112.Text)
		}, t12)

		v95(obj, "Dropdown", p54, v114 and v66(v115, Values) or v115, v112.NoSave)
		obj.element = p53.tab:Dropdown({
			Title = obj.title,
			Values = Values,
			Value = v114 and v66(v115, Values) or v115,
			Multi = v114,
			AllowNone = v114 or nil,
			SearchBarEnabled = v112.Searchable == true or #Values > 10 or nil,
			Callback = function(p56)
				if v114 then
					v73(obj, v62(p56))
				else
					if type(p56) == "table" then
						p56 = p56.Title or p56[1]
					end

					v73(obj, p56)
				end
			end
		})
		obj.building = false
		obj.box = p53.tab
		p53.tab.count = (p53.tab.count or 0) + 1

		return obj
	end
	t13.AddInput = function(p57, p58, p59)
		local v117 = p59 or {}
		local v118 = tostring(v117.Default or "")
		local obj = setmetatable({
			Value = v118,
			Callback = v117.Callback,
			building = true,
			title = title(v117.Text)
		}, t12)

		v95(obj, "Input", p58, v118, v117.NoSave)
		obj.element = p57.tab:Input({
			Title = obj.title,
			Value = v118,
			Placeholder = v117.Placeholder or v117.Numeric and "Number" or "",
			Callback = function(p60)
				local v120 = tostring(p60 or "")

				if v117.Numeric and v120 ~= "" then
					if not tonumber(v120) then
						return
					end
				end

				v73(obj, v120)
			end
		})
		obj.building = false
		obj.box = p57.tab
		p57.tab.count = (p57.tab.count or 0) + 1

		return obj
	end

	local function v121(p61, p62)
		local v122 = p62
		local v123 = v122 or {}

		p61.tab.count = (p61.tab.count or 0) + 1

		local v124 = title(v123.Text)
		local Func = v123.Func or v123.Callback

		pcall(function()
			p61.tab:Button({
				Title = v124,
				Callback = function()
					if type(Func) ~= "function" then
						return
					end

					local ok2, result2 = pcall(Func)

					if not ok2 then
						warn("[NEOX HUB] " .. v124 .. ": " .. tostring(result2))
					end
				end
			})
		end)

		return setmetatable({}, {
			__index = {
				AddButton = function(p63, p64)
					return v121(p61, p64)
				end
			}
		})
	end

	t13.AddButton = function(p65, p66)
		return v121(p65, p66)
	end
	t13.AddParagraph = function(p67, p68)
		local v128 = p68 or {}
		local u129
		local u130 = tostring(v128.Content or v128.Desc or "")

		p67.tab.count = (p67.tab.count or 0) + 1
		pcall(function()
			u129 = p67.tab:Paragraph({
				Title = tostring(v128.Title or ""),
				Desc = u130
			})
		end)

		local function v131(p69)
			local v132 = tostring(p69)

			if not u129 or v132 == u130 then
				return
			end

			u130 = v132
			pcall(function()
				u129:SetDesc(v132)
			end)
		end

		return {
			SetText = function(p70, p71)
				v131(p71)
			end,
			SetDesc = function(p72, p73)
				v131(p73)
			end,
			SetTitle = function(p74, p75)
				if u129 then
					pcall(function()
						u129:SetTitle(tostring(p75))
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

	local function v133(p78)
		local v134 = t3[tostring(p78)]

		if v134 then
			return v134[1], v134[2]
		end

		return "Server", title(p78)
	end

	t1.card = function(p79, p80)
		return setmetatable({
			tab = t1.section(p79, p80)
		}, t13)
	end

	local t14 = {}

	t14.__index = t14
	t14.AddLeftGroupbox = function(p81, p82)
		local v136, v137 = v133(p82)

		return t1.card(v136, v137)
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

			if Api.HookMetamethod then
				if Api.GetNamecallMethod then
					local proxy = newproxy(true)

					getmetatable(proxy).__index = function()
						return "plain"
					end

					local v143 = Api.HookMetamethod(proxy, "__index", function()
						return "hooked"
					end)
					local v144 = type(v143) == "function" and proxy.probe == "hooked" and v143(proxy, "probe") == "plain"

					return v144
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

			local function v147()
				n2 += 1
			end

			local connection = BindableEvent.Event:Connect(v147)

			for _, v in ipairs(compat.Api.GetConnections(BindableEvent.Event)) do
				if v.Function == v147 then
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
			local v151 = t16[p84]

			if not v151 then
				return nil
			end

			local thread = coroutine.create(v151)
			local v153, v154 = coroutine.resume(thread)
			local v155 = v153 and coroutine.status(thread) == "dead" and v154 == true

			if coroutine.status(thread) == "suspended" then
				pcall(coroutine.close, thread)
			end

			rawset(p83, p84, v155)

			return v155
		end
	})
	compat.Has = function(p85)
		local v156 = type(p85) == "table" and p85 or { p85 }

		for _, v in ipairs(v156) do
			if not compat.Caps[v] then
				return false, v
			end
		end

		return true
	end

	local function hookMeta(p86, p87, p88)
		if not compat.Caps.Namecall then
			return nil
		end

		local u160 = p88

		pcall(function()
			local v161 = compat.Api.NewCClosure(p88)

			if type(v161) == "function" then
				u160 = v161
			end
		end)

		local ok2, result2 = pcall(compat.Api.HookMetamethod, p86, p87, u160)

		if not ok2 or type(result2) ~= "function" then
			return nil
		end

		local function v164()
			compat.Api.HookMetamethod(p86, p87, result2)
		end

		table.insert(compat.Restores, v164)

		local function v165()
			local v166 = table.find(compat.Restores, v164)

			if not v166 then
				return
			end

			table.remove(compat.Restores, v166)
			pcall(v164)
		end

		return result2, v165
	end

	compat.HookMeta = hookMeta
	compat.RestoreAll = function()
		for i = #compat.Restores, 1, -1 do
			pcall(compat.Restores[i])
		end

		table.clear(compat.Restores)
	end

	local function v168(p89)
		if type(p89) == "string" then
			return t8.Options[p89]
		end

		return p89
	end

	compat.NeedCap = function(p90, p91)
		local v169 = v168(p90)

		if type(v169) == "table" and v169.Hide and not compat.Has(p91) then
			v169:Hide()
		end
	end
	compat.Block = function(p92)
		local v170 = v168(p92)

		if type(v170) == "table" and v170.Hide then
			v170:Hide()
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
		pcall(function()
			u55:SetToggleKey(Enum.KeyCode.RightControl)
		end)
		pcall(function()
			v21:SetNotificationLower(true)
		end)

		local t17 = {}

		for _, v in ipairs(t2) do
			local v176 = v[3]
			local v177 = u55

			if v176 then
				if t17[v176] == nil then
					local ok2, result2 = pcall(function()
						return u55:Section({
							Title = v176,
							Opened = true
						})
					end)

					t17[v176] = ok2 and type(result2) == "table" and type(result2.Tab) == "function" and result2 or false
				end

				v177 = t17[v176] or u55
			end

			local ok2, result2 = pcall(function()
				return v177:Tab({
					Title = v[1],
					Icon = v[2]
				})
			end)

			if not ok2 or type(result2) ~= "table" then
				ok2, result2 = pcall(function()
					return v177:Tab({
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
			local u182 = false

			task.spawn(function()
				local ok2, result2 = pcall(p101.OnUnlocked)

				if not ok2 then
					warn("[NEOX HUB] " .. tostring(result2))
				end

				u182 = true
			end)

			local v185 = os.clock() + 3

			while true do
				if not u182 then
					if os.clock() < v185 then
						task.wait()

						continue
					end

					break
				end

				break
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
		local function v187(p102, p103)
			notify(p102, p103, 3, true)
		end

		local t19 = {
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
				local v191 = ok2 and result2 or nil

				return v191
			end,
			dur = function(p105)
				local v192 = math.max(0, math.floor(p105))

				if v192 < 60 then
					return v192 .. "s"
				end

				if v192 < 3600 then
					return string.format("%dm %ds", v192 // 60, v192 % 60)
				end

				if v192 < 86400 then
					return string.format("%dh %dm", v192 // 3600, v192 % 3600 // 60)
				end

				return string.format("%dd %dh", v192 // 86400, v192 % 86400 // 3600)
			end
		}

		t19.isPremium = function()
			local neoxKeyType = t19.genv("NEOX_KEY_TYPE")

			return neoxKeyType == "lifetime" or neoxKeyType == "1month"
		end
		t19.keyType = function()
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
		t19.timeLeft = function()
			if t19.genv("NEOX_KEY_IS_LIFETIME") then
				return "Never"
			end

			local neoxKeyExpiry = t19.genv("NEOX_KEY_EXPIRY")

			if type(neoxKeyExpiry) ~= "number" then
				return "Unknown"
			end

			local v196 = math.floor(neoxKeyExpiry - os.time())

			if v196 <= 0 then
				return "Expired"
			end

			return t19.dur(v196)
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
				v187("Copied", p110)
			else
				v187("NEOX HUB", p111 or p109)
			end
		end
		t19.put = function(p112, p113, p114)
			if p112 then
				if t19.cache[p113] ~= p114 then
					t19.cache[p113] = p114
					pcall(function()
						p112:SetDesc(p114)
					end)
				end
			else
				return
			end
		end
		t19.executor = "Unknown"
		pcall(function()
			if type(identifyexecutor) == "function" then
				local v199, v200 = identifyexecutor()

				if type(v199) == "string" and v199 ~= "" then
					t19.executor = type(v200) == "string" and v200 ~= "" and v199 .. " " .. v200 or v199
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
			local v209 = tostring(game.JobId)

			if #v209 > 18 then
				v209 = string.sub(v209, 1, 18) .. "..."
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
			local Game = field("Game", "100 Miles Down the River [" .. tostring(game.PlaceId) .. "]", color32)
			local Server = field("Server", v209, color33)
			local Players2 = field("Players", #Players:GetPlayers() .. "/" .. tostring(Players.MaxPlayers), color33)
			local sessionTime = field("Session time", t19.dur(os.clock() - t19.start), color34)
			local keyType = field("Key Type", t19.keyType(), color32)
			local timeLeft = field("Time Left", t19.timeLeft(), color34)
			local expiresOn = field("Expires On", t19.expiresOn(), color33)
			local Usage = field("Usage", type(neoxKeyUsageCount) == "number" and tostring(neoxKeyUsageCount) or "-", color33)
			local Discord = field("Discord", type(neoxKeyDiscord) == "string" and neoxKeyDiscord ~= "" and neoxKeyDiscord or "Not Linked", color32)
			local v227 = field
			local s3 = "HWID"
			local v229 = type(neoxActiveHwid) == "string" and #neoxActiveHwid >= 4 and "****" .. string.sub(neoxActiveHwid, -4) or "Unknown"

			return User .. "\n" .. Executor .. "\n" .. Game .. "\n" .. Server .. "\n" .. Players2 .. "\n" .. sessionTime .. "\n" .. keyType .. "\n" .. timeLeft .. "\n" .. expiresOn .. "\n" .. Usage .. "\n" .. Discord .. "\n" .. v227(s3, v229, color33) .. "\n" .. field("Ping", s1, color3) .. "\n" .. field("FPS", tostring(t19.fps), color3) .. "\n" .. field("Account Age", s2, color33)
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

				if not u55 or not u55.Closed then
					pcall(function()
						t19.put(t19.session, "session", t19.sessionDesc())
					end)
				end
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
				v187(p116, p117 .. "\nCopy the link in Home > Copy Premium Link.")
			end

			while t1.alive do
				local neoxKeyExpiry = t19.genv("NEOX_KEY_EXPIRY")
				local v234 = type(neoxKeyExpiry) == "number" and math.floor(neoxKeyExpiry - os.time()) or nil

				if v234 and v234 > 0 then
					if v234 <= 900 then
						v232("15m", "Key Expiring Soon", "Your free key ends in about " .. math.max(1, math.floor(v234 / 60)) .. " minutes. Premium never stops your session.")
					elseif v234 <= 3600 then
						v232("60m", "Key Ends In 1 Hour", "Your free key has about 1 hour left. With Premium you never need a new key.")
					end
				end

				if os.clock() - now >= 1800 then
					v232("play", "Nice Session!", "You've been playing for 30+ minutes. Premium keeps it going all night with no key resets.")
				end

				task.wait(30)
			end
		end)

		local Settings = t1.card("Settings", "Appearance")
		local t21 = {}

		pcall(function()
			local t22 = {}

			for k, v in pairs(v21:GetThemes()) do
				local v240 = type(k) == "string" and k

				v240 = v240 or type(v) == "string" and v or type(v) == "table" and v.Name or nil

				if not (type(v240) ~= "string" or t22[v240]) then
					t22[v240] = true
					table.insert(t21, v240)
				end
			end
		end)
		table.sort(t21)

		local v241 = table.find(t21, "NEOX")

		if v241 then
			table.remove(t21, v241)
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
				local v243 = Enum.KeyCode[tostring(p121)]

				if v243 then
					pcall(function()
						u55:SetToggleKey(v243)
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
				local v247 = table.clone(t18)
				local default = type(picker.default) == "string" and picker.default ~= "" and picker.default or "None"

				if not table.find(v247, default) then
					table.insert(v247, 2, default)
				end

				picker.bound = default ~= "None" and default or nil
				Settings3:AddDropdown(picker.key, {
					Text = picker.text,
					Values = v247,
					Default = default,
					Callback = function(p123)
						local v249 = p123 and p123 ~= "None"

						picker.bound = v249 and p123 or nil
					end
				})
			end

			connect(UserInputService.InputBegan, function(p124, p125)
				if not p125 then
					if t1.alive and p124.UserInputType == Enum.UserInputType.Keyboard then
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

			for _, v in ipairs({
				"NEOX HUB",
				t1.DIR,
				t23.PROFILES
			}) do
				pcall(function()
					if type(isfolder) ~= "function" or not isfolder(v) then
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
				local v262 = string.match(tostring(v), "([^/\\]+)%.json$")

				if v262 then
					table.insert(t24, v262)
				end
			end

			table.sort(t24)

			return t24
		end

		local function v263(p128)
			local Value = p128.obj.Value

			if p128.kind == "Color" then
				local ok2, result2 = pcall(function()
					return Value:ToHex()
				end)
				local v267 = ok2 and result2 or nil

				return v267
			end

			if p128.kind ~= "Dropdown" or not p128.obj.Multi then
				local kind = type(Value)

				if kind ~= "boolean" and kind ~= "number" and kind ~= "string" then
					return nil
				end

				return Value
			end

			local t25 = {}
			local v270 = type(Value) == "table" and Value

			v270 = v270 or {}

			for k, v in pairs(v270) do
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
				local v276 = t1.Registry[v]
				local v277 = not v276.nosave and v263(v276) or nil

				if v277 ~= nil then
					t26[v] = {
						kind = v276.kind,
						value = v277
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
				local v282 = t1.Registry[k]

				if v282 and not v282.nosave and type(v) == "table" and v.value ~= nil then
					table.insert(t28, {
						entry = v282,
						value = v.value
					})
				end
			end

			table.sort(t28, function(p130, p131)
				local v283 = t27[p130.entry.kind] or 6
				local v284 = t27[p131.entry.kind] or 6

				if v283 == v284 then
					return p130.entry.order < p131.entry.order
				end

				return v283 < v284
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
			local v290 = ok2 and result2 or nil

			return v290
		end
		t23.decode = function(p133)
			local ok2, result2 = pcall(function()
				return HttpService:JSONDecode(p133)
			end)
			local v293 = ok2 and result2 or nil

			return v293
		end
		t23.ago = function(p134)
			if not p134 then
				return "never"
			end

			local v294 = math.max(0, math.floor(os.clock() - p134))

			if v294 < 60 then
				return v294 .. "s ago"
			end

			if v294 < 3600 then
				return math.floor(v294 / 60) .. "m ago"
			end

			return math.floor(v294 / 3600) .. "h ago"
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
			local v299 = ok3 and t23.clean(result3) or ""

			return v299 ~= "" and v299 or nil
		end
		t23.status = function()
			if not t23.statusRef then
				return
			end

			local v301 = "Current: " .. (t23.current or "none loaded")
			local v302 = "Last saved: " .. t23.ago(t23.savedAt)
			local autoLoad = t23.autoName() or "off"
			local t29 = {
				v301,
				v302,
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

			local v304 = t23.list()

			pcall(function()
				t23.drop:Refresh(v304)
			end)

			if p135 then
				if table.find(v304, p135) then
					t23.selected = p135
					pcall(function()
						t23.drop:Select(p135)
					end)
				end
			end
		end
		t23.save = function(p136, p137)
			local v305 = t23.clean(p136)

			if v305 == "" then
				v187("Config", "Type a config name first.")

				return false
			end

			local v306 = t23.encode(t23.payload())

			if t23.canFiles and v306 and t23.ensureFolders() then
				if pcall(writefile, t23.path(v305), v306) then
					local now = os.clock()

					t23.current = v305
					t23.savedAt = now
					t23.savedText = v306

					if not p137 then
						v187("Config Saved", "Saved as \"" .. v305 .. "\".")
					end

					t23.refresh(v305)
					t23.status()

					return true
				end
			end

			v187("Save Failed", t23.canFiles and "Could not write the config file." or "Your executor does not support saving files.")

			return false
		end
		t23.load = function(p138, p139)
			local v308 = t23.clean(p138)
			local ok2, result2 = pcall(readfile, t23.path(v308))
			local v311 = ok2 and t23.decode(result2) or nil

			if type(v311) ~= "table" then
				if not p139 then
					v187("Load Failed", "Could not read \"" .. v308 .. "\".")
				end

				return false
			end

			local v312 = t23.apply(v311)

			t23.current = v308
			t23.savedText = t23.encode(t23.payload())

			if not p139 then
				v187("Config Loaded", "\"" .. v308 .. "\": applied " .. v312 .. " settings.")
			end

			t23.status()

			return true, v312
		end

		local function v313()
			if t23.selected then
				return true
			end

			v187("Config", "Pick a config in Select Config first.")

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
				local v315 = type(p140) == "table" and p140[1]
				local v316 = v315 or p140

				t23.selected = v316 and t23.clean(v316) or nil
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
				if v313() then
					t23.load(t23.selected)
				end
			end
		})
		Config:Button({
			Title = "Overwrite Selected",
			Callback = function()
				if v313() then
					t23.save(t23.selected)
				end
			end
		})
		Config:Button({
			Title = "Rename Selected",
			Callback = function()
				if not v313() then
					return
				end

				local selected = t23.selected
				local v319 = t23.clean(t23.typed)

				if v319 == "" or v319 == selected then
					v187("Config", "Type the new name in Config Name first.")

					return
				end

				local ok2, result2 = pcall(readfile, t23.path(selected))

				if not ok2 or type(result2) ~= "string" or not pcall(writefile, t23.path(v319), result2) then
					v187("Rename Failed", "Could not rename that config.")

					return
				end

				local refresh, v323

				if type(delfile) == "function" then
					pcall(delfile, t23.path(selected))

					if t23.autoName() == selected then
						pcall(writefile, t23.AUTOLOAD, v319)
					end

					if t23.current == selected then
						t23.current = v319
					end

					v187("Config", "Renamed to \"" .. v319 .. "\".")
					refresh = t23.refresh
					v323 = v319
				else
					if t23.autoName() == selected then
						pcall(writefile, t23.AUTOLOAD, v319)
					end

					if t23.current == selected then
						t23.current = v319
					end

					v187("Config", "Renamed to \"" .. v319 .. "\".")
					refresh = t23.refresh
					v323 = v319
				end

				refresh(v323)
				t23.status()
			end
		})
		Config:Button({
			Title = "Delete Selected",
			Callback = function()
				if not v313() then
					return
				end

				local selected = t23.selected
				local ok2, result2 = pcall(isfile, t23.path(selected))

				if t23.canFiles and type(delfile) == "function" and ok2 then
					if result2 then
						pcall(delfile, t23.path(selected))

						if t23.autoName() == selected then
							pcall(delfile, t23.AUTOLOAD)
						end

						if t23.current == selected then
							t23.current = nil
						end

						v187("Config", "Deleted \"" .. selected .. "\".")
						t23.selected = nil
						t23.refresh()
						t23.status()

						return
					end
				end

				v187("Delete Failed", "Could not delete that config.")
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
						v187("Config", "Pick or save a config first, then turn this on.")

						return
					end

					t23.ensureFolders()
					pcall(writefile, t23.AUTOLOAD, selected)
					v187("Config", "\"" .. selected .. "\" will load when the script starts.")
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
					v187("Config", "Load or save a config first; auto save keeps that one up to date.")
				end
			end
		})

		local Config3 = t1.section("Config", "Clipboard")

		Config3:Button({
			Title = "Export Settings To Clipboard",
			Callback = function()
				local v330 = t23.encode(t23.payload())
				local setclipboard_ = setclipboard or toclipboard

				if v330 then
					if type(setclipboard_) == "function" and pcall(setclipboard_, v330) then
						v187("Exported", "Settings copied to clipboard.")

						return
					end
				end

				v187("Export Failed", "Your executor does not support the clipboard.")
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
				local v332 = string.match(tostring(t23.importText or ""), "^%s*(.-)%s*$")

				if v332 == "" then
					v187("Import Failed", "Paste exported settings into the box first.")

					return
				end

				local v333 = t23.decode(v332)

				if type(v333) ~= "table" then
					v187("Import Failed", "That is not valid exported settings.")

					return
				end

				local v334 = t23.apply(v333)

				if v334 == 0 then
					v187("Import Failed", "Nothing in there matched this script.")

					return
				end

				v187("Imported", "Applied " .. v334 .. " settings. Save them as a config to keep them.")
			end
		})
		t1.section("Config", "Reset"):Button({
			Title = "Reset All Settings To Default",
			Callback = function()
				if os.clock() - t23.resetArmed > 4 then
					t23.resetArmed = os.clock()
					v187("Reset", "Tap again within 4 seconds to reset every setting to default.")

					return
				end

				t23.resetArmed = 0

				local t30 = {}

				for _, v in ipairs(t1.order) do
					local v338 = t1.Registry[v]

					if v338.default ~= nil then
						if not v338.nosave then
							local default = v338.default

							if v338.kind == "Color" then
								local ok2, result2 = pcall(function()
									return default:ToHex()
								end)

								default = ok2 and result2 or nil
							end

							if default ~= nil then
								t30[v] = {
									kind = v338.kind,
									value = default
								}
							end
						end
					end
				end

				local v342 = t23.apply(t30)

				t23.current = nil
				t23.status()
				v187("Reset", "Reset " .. v342 .. " settings to default.")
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

				if t23.autoSave and t23.current and t23.canFiles then
					local v343 = t23.encode(t23.payload())

					if v343 and v343 ~= t23.savedText then
						t23.save(t23.current, true)
					end
				end

				t23.status()
			end
		end)
		pcall(function()
			u55:SelectTab(1)
		end)
		v187(t1.TITLE, "Loaded Successfully! Press RightControl to hide or show the menu.")
		task.delay(1, function()
			if not t1.alive then
				return
			end

			local v344 = t23.autoName()

			if not v344 then
				return
			end

			local v345, v346 = t23.load(v344, true)

			if v345 then
				t23.refresh(v344)
				v187("Config Auto-Loaded", "\"" .. v344 .. "\": applied " .. tostring(v346) .. " settings.")
			end
		end)
	end
	t1.unload = function()
		if not t1.alive then
			return
		end

		local v347, v348, v349 = ipairs(t1.order)

		for _, v in v347, v348, v349 do
			local v352 = t1.Registry[v]

			if v352.kind == "Toggle" and v352.obj.Value == true and v352.default ~= true then
				pcall(function()
					v352.obj:SetValue(false)
				end)
			end
		end

		local v353, v354, v355 = ipairs(t1.unloadHooks)

		for _, v in v353, v354, v355 do
			pcall(v)
		end

		t1.alive = false

		local v358, v359, v360 = ipairs(t1.connections)
		local v361 = geniter(v358, v359, v360)
		local v362 = table.pack(v361())

		if v362[1] then
			local v363 = v362[3]

			while true do
				pcall(function()
					v363:Disconnect()
				end)

				local v364 = table.pack(v361())

				if not v364[1] then
					break
				end

				v363 = v364[3]
			end
		end

		table.clear(t1.connections)

		if not t1.windowGone then
			t1.windowGone = true
			pcall(function()
				u55:Destroy()
			end)
		end

		if _G_.NEOX_HMR_Unload == t1.unload then
			_G_.NEOX_HMR_Unload = nil
		end
	end
	_G_.NEOX_HMR_Unload = t1.unload

	return t8
end

local v365 = v4()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")
local CollectionService = game:GetService("CollectionService")
local GuiService = game:GetService("GuiService")
local NX = v365.NX
local LocalPlayer = Players.LocalPlayer
local t31 = {
	alive = true,
	startAt = os.clock(),
	hits = 0,
	chops = 0,
	embers = 0,
	items = 0,
	fish = 0,
	chests = 0,
	revives = 0,
	cooked = 0,
	bought = 0,
	fed = 0,
	notes = 0,
	pages = 0,
	pets = 0,
	boughtAt = {},
	loreDone = {},
	treatAt = {},
	meals = 0,
	strokes = 0,
	lastStrike = 0,
	lastStroke = 0,
	lastDeposit = 0,
	deposits = 0,
	firesOut = 0,
	kits = 0,
	oiled = 0,
	upgrades = 0,
	brews = 0,
	escapes = 0,
	flares = 0,
	beacon = 0,
	attachTries = {},
	folkTalked = {},
	pullAt = {},
	folkTalks = 0,
	fishGiven = 0,
	pulled = 0,
	sparks = 0,
	sparksUsed = 0,
	alerted = {},
	huntTime = {},
	saves = 0,
	throwsBlocked = 0,
	retreats = 0,
	fails = {},
	blocked = {},
	treeTime = {},
	lastTreeTp = 0,
	picked = {},
	grabbed = {},
	fishState = "idle",
	fishAt = 0,
	bite = nil,
	busy = nil,
	lightSaved = nil,
	fxHidden = {},
	noclipParts = {},
	markers = {}
}
local t32 = {
	killAura = false,
	auraTargets = {},
	autoEquipAxe = false,
	farmWood = false,
	farmEmbers = false,
	farmItems = false,
	farmChests = false,
	farmRange = 120,
	pickupFilter = {},
	neverLeftBehind = false,
	autoFish = false,
	reelDelay = 0.3,
	autoPaddle = false,
	autoDeposit = false,
	autoFire = false,
	autoCook = false,
	cookPick = {},
	autoBuy = false,
	buyList = {},
	tradePick = nil,
	autoLore = false,
	autoPets = false,
	stayCamp = false,
	autoPutOut = false,
	autoKit = false,
	autoEngine = false,
	autoUpgrade = false,
	autoBrew = false,
	autoBeacon = false,
	autoFlare = false,
	autoFolk = false,
	autoSparks = false,
	autoUseSpark = false,
	espChests = false,
	espEmbers = false,
	espRaft = false,
	espStorm = false,
	alertTrader = false,
	alertPets = false,
	alertFolk = false,
	alertSparks = false,
	alertStorm = false,
	autoHunt = false,
	huntPick = {},
	autoWater = false,
	autoLobbyRewards = false,
	autoPlayNow = false,
	fireBelow = 50,
	autoFreeRevive = false,
	autoBuyClass = false,
	autoEquipClass = false,
	autoStars = false,
	autoHome = false,
	saveRawFish = false,
	autoRetreat = false,
	retreatAt = 35,
	autoEat = false,
	eatAt = 40,
	autoHeal = false,
	healAt = 50,
	autoRevive = false,
	tpRevive = false,
	autoPlayAgain = false,
	walkSpeed = 16,
	jumpPower = 50,
	infJump = false,
	flySpeed = 60,
	antiAfk = false,
	autoReconnect = false,
	classPick = nil,
	playerPick = nil,
	fps = 240,
	fpsCapOn = false
}
local t33 = {
	alligator = "client/game/controllers/world/AlligatorController@AlligatorController",
	snake = "client/game/controllers/world/SnakeController@SnakeController",
	bandit = "client/game/controllers/world/BanditController@BanditController",
	bear = "client/game/controllers/bear/BearController@BearController",
	piranha = "client/game/controllers/world/PiranhaWaterController@PiranhaWaterController",
	fallingTree = "client/game/controllers/moments/FallingTreeController@FallingTreeController",
	tree = "client/game/controllers/tools/TreeHitController@TreeHitController",
	paddle = "client/game/controllers/character/PaddleController@PaddleController",
	rider = "client/game/controllers/world/RaftRiderController@RaftRiderController",
	material = "client/game/controllers/materials/MaterialController@MaterialController",
	ember = "client/game/controllers/embers/RiverEmberController@RiverEmberController",
	fishing = "client/game/controllers/fishing/FishingController@FishingController",
	bearChest = "client/game/controllers/bear/BearChestController@BearChestController",
	passBy = "client/game/controllers/world/PassByController@PassByController",
	campFire = "client/game/controllers/world/CampFireController@CampFireController",
	craft = "client/game/controllers/world/CraftStationController@CraftStationController",
	traderBoat = "client/game/controllers/world/TraderBoatController@TraderBoatController",
	traderShop = "client/game/controllers/ui/TraderShopController@TraderShopController",
	lore = "client/game/controllers/world/LoreCampController@LoreCampController",
	litter = "client/game/controllers/pets/LitterController@LitterController",
	campSafe = "client/game/controllers/world/CampSafeEdgeController@CampSafeEdgeController",
	dayNight = "client/game/controllers/world/DayNightController@DayNightController",
	creatureMash = "client/game/controllers/ui/CreatureMashController@CreatureMashController",
	stormwalker = "client/game/controllers/world/StormwalkerController@StormwalkerController",
	beacon = "client/game/controllers/world/BeaconController@BeaconController",
	scene = "client/game/controllers/world/SceneController@SceneController",
	passenger = "client/game/controllers/world/PassengerController@PassengerController",
	dialogue = "client/game/controllers/ui/DialogueController@DialogueController",
	spark = "client/game/controllers/world/SparkController@SparkController",
	petFrame = "client/lobby/controllers/ui/PetFrameController@PetFrameController",
	swim = "client/game/controllers/character/SwimController@SwimController",
	raftThrow = "client/game/controllers/world/RaftThrowController@RaftThrowController",
	rockfall = "client/game/controllers/world/RockfallController@RockfallController"
}
local t34 = {
	{
		key = "Alligators",
		id = "alligator"
	},
	{
		key = "Piranhas",
		id = "piranha"
	},
	{
		key = "Snakes",
		id = "snake"
	},
	{
		key = "Bandits",
		id = "bandit"
	},
	{
		key = "Bears",
		id = "bear"
	}
}
local t35 = {}
local t36 = {}
local t37 = {}

local function v385(p145, ...)
	local ok, result, result2, result3 = pcall(p145, ...)

	if ok then
		return result, result2, result3
	end

	return nil
end
local function v390(p146, p147)
	local connection = p146:Connect(p147)

	table.insert(t35, connection)

	return connection
end
local function v392(p148, p149, p150)
	if t36[p148] then
		return
	end

	local t38 = {}

	t36[p148] = t38
	task.spawn(function()
		while t31.alive and t36[p148] == t38 do
			local ok, result = pcall(p150)

			if not ok then
				warn("[NEOX HUB] " .. p148 .. ": " .. tostring(result))
			end

			if t36[p148] ~= t38 then
				break
			end

			local v396 = type(p149) == "function" and p149() or p149

			if v396 and v396 > 0 then
				task.wait(v396)
			else
				task.wait()
			end
		end
	end)
end
local function v397(p151)
	t36[p151] = nil
end
local function v398(p152, p153)
	NX.notify(p152, p153, 4)
end
local function v399(p154)
	return Vector3.new(p154.X, 0, p154.Z)
end

local t39

t39 = {
	path = function(...)
		local v401 = ReplicatedStorage

		for _, v in ipairs({ ... }) do
			v401 = v401 and v401:FindFirstChild(v)
		end

		return v401
	end,
	module = function(p155)
		if p155 and p155:IsA("ModuleScript") then
			local ok, result = pcall(require, p155)

			if ok then
				return result
			end
		end

		return nil
	end,
	shared = function(p156, ...)
		if t37[p156] == nil then
			t37[p156] = t39.module(t39.path("TS", ...)) or false
		end

		return t37[p156] or nil
	end,
	items = function()
		local Items = t39.shared("Items", "constants", "items", "Items")

		return Items and Items.ITEMS or {}
	end,
	strikes = function()
		return t39.shared("Strikes", "constants", "tools", "Strikes")
	end,
	controller = function(p157)
		t37.ctrl = t37.ctrl or {}

		local v407 = t37.ctrl[p157]

		if v407 then
			return v407
		end

		t37.miss = t37.miss or {}

		if t37.miss[p157] and os.clock() - t37.miss[p157] < 5 then
			return nil
		end

		local v408 = t33[p157]
		local rbxtsInclude = t39.path("rbxts_include", "node_modules", "@flamework", "core", "out")

		if not v408 or not rbxtsInclude then
			return nil
		end

		local v410 = t39.module(rbxtsInclude:FindFirstChild("reflect"))
		local v411 = t39.module(rbxtsInclude:FindFirstChild("modding"))
		local Reflect = v410 and v410.Reflect
		local Modding = v411 and v411.Modding
		local idToObj = Reflect and Reflect.idToObj and Reflect.idToObj[v408]
		local v415
		local ok, result

		if idToObj and Modding and Modding.getSingletons then
			v415 = v385(function()
				return Modding.getSingletons()[idToObj]
			end)

			if not v415 and type(getgc) == "function" then
				ok, result = pcall(getgc, true)

				if not ok then
					t37.miss[p157] = os.clock()

					return v415
				end

				for _, v in ipairs(result) do
					if type(v) == "table" and getmetatable(v) == idToObj then
						v415 = v

						break
					end
				end

				if v415 then
					t37.ctrl[p157] = v415
					t37.miss[p157] = nil
				else
					t37.miss[p157] = os.clock()
				end
			else
				if not v415 then
					t37.miss[p157] = os.clock()

					return v415
				end

				t37.ctrl[p157] = v415
				t37.miss[p157] = nil

				return v415
			end
		else
			if not idToObj or type(getgc) ~= "function" then
				t37.miss[p157] = os.clock()

				return v415
			end

			ok, result = pcall(getgc, true)

			if not ok then
				t37.miss[p157] = os.clock()

				return v415
			end

			for _, v in ipairs(result) do
				if type(v) == "table" and getmetatable(v) == idToObj then
					v415 = v

					break
				end
			end

			if not v415 then
				t37.miss[p157] = os.clock()

				return v415
			end

			t37.ctrl[p157] = v415
			t37.miss[p157] = nil

			return v415
		end

		return v415
	end,
	net = function(p158, p159)
		t37.net = t37.net or {}

		local v422 = p158 .. (p159 or "Events")
		local v423 = t37.net[v422]

		if v423 then
			return v423
		end

		local v424

		for _, v in ipairs({
			game:GetService("StarterPlayer"):FindFirstChild("StarterPlayerScripts"),
			LocalPlayer:FindFirstChild("PlayerScripts")
		}) do
			local TS = v and v:FindFirstChild("TS")
			local network = TS and TS:FindFirstChild("network")

			v424 = network and t39.module(network:FindFirstChild(p158 .. "Network"))

			if v424 then
				break
			end
		end

		local v429 = v424

		if v429 then
			v429 = v424[p158 .. (p159 or "Events")]
		end

		if v429 then
			t37.net[v422] = v429
		end

		return v429
	end
}

do
	t39.fire = function(p160, p161, ...)
		local v430 = t39.net(p160, "Events")
		local v431 = v430 and v430[p161]

		if not v431 then
			return false
		end

		local v432 = table.pack(...)

		local function v433()
			v431:fire(table.unpack(v432, 1, v432.n))
		end

		return pcall(v433)
	end
end

t39.invoke = function(p162, p163, ...)
	local v434 = t39.net(p162, "Functions")
	local v435 = v434 and v434[p163]

	if not v435 then
		return false
	end

	local v436 = table.pack(...)
	local ok, result, result2 = pcall(function()
		return v435:invoke(table.unpack(v436, 1, v436.n)):await()
	end)

	if not ok then
		return false
	end

	return result, result2
end

local function v440()
	return LocalPlayer.Character
end
local function v441()
	local v442 = v440()

	return v442 and v442:FindFirstChild("HumanoidRootPart")
end
local function v443()
	local v444 = v440()

	return v444 and v444:FindFirstChildOfClass("Humanoid")
end
local function v445(p164)
	local v446 = v441()

	if not v446 then
		return false
	end

	local cFrame = typeof(p164) == "CFrame" and p164 or CFrame.new(p164) * (v446.CFrame - v446.CFrame.Position)

	v446.AssemblyLinearVelocity = Vector3.zero
	v446.CFrame = cFrame

	return true
end
local function v448()
	local t40 = {}
	local Backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
	local children = Backpack and Backpack:GetChildren() or {}

	for _, child in ipairs(children) do
		if child:IsA("Tool") then
			table.insert(t40, child)
		end
	end

	local v454 = v440()
	local children2 = v454 and v454:GetChildren() or {}

	for _, v in ipairs(children2) do
		if v:IsA("Tool") then
			table.insert(t40, v)
		end
	end

	return t40
end
local function v458()
	local v459 = v440()

	return v459 and v459:FindFirstChildOfClass("Tool")
end
local function v460(p165)
	local v461 = v443()

	if v461 then
		if p165 then
			if p165.Parent ~= v440() then
				pcall(v461.EquipTool, v461, p165)
				task.wait(0.2)
			end
		end
	end
end
local function v462(p166)
	local v463 = v443()

	if not v463 then
		return
	end

	if p166 and p166.Parent then
		pcall(v463.EquipTool, v463, p166)
	else
		pcall(v463.UnequipTools, v463)
	end
end
local function v464(p167)
	local material = t39.controller("material")

	return material and v385(material.get, material, p167) or 0
end
local function v466()
	local rider = t39.controller("rider")
	local v468 = rider and v385(rider.getRiddenRaft, rider, LocalPlayer)

	if typeof(v468) == "Instance" and v468:IsA("BasePart") then
		return v468
	end

	return nil
end
local function v469()
	local rider = t39.controller("rider")

	if not rider then
		return nil
	end

	local v471 = v466() or v385(rider.getCrewRaft, rider) or v385(rider.getLastRaft, rider)

	if typeof(v471) == "Instance" and v471:IsA("BasePart") then
		return v471
	end

	return nil
end
local function v472(p168)
	if typeof(p168) == "Instance" then
		if p168:IsA("BasePart") then
			return p168.Position
		end

		if p168:IsA("Model") then
			return p168:GetPivot().Position
		end
	end

	if type(p168) == "table" then
		for _, v in pairs(p168) do
			if typeof(v) == "Instance" and (v:IsA("BasePart") or v:IsA("Model")) then
				return v:IsA("BasePart") and v.Position or v:GetPivot().Position
			end
		end
	end

	return nil
end

local t41

t41 = {
	weapon = function()
		local v476 = v440()

		if not v476 then
			return nil
		end

		local Tool = v476:FindFirstChildOfClass("Tool")

		if not Tool then
			return "fists"
		end

		local v478 = t39.strikes()

		return v478 and v478.STRIKE_WEAPON_TOOLS and v478.STRIKE_WEAPON_TOOLS[Tool.Name]
	end,
	interval = function(p169)
		local StrikeWeapons = t39.shared("StrikeWeapons", "utils", "tools", "StrikeWeapons")
		local StrikeWeapons2 = StrikeWeapons and StrikeWeapons.StrikeWeapons
		local interval = StrikeWeapons2 and v385(StrikeWeapons2.getInterval, LocalPlayer, p169)

		if not interval then
			local v482 = t39.strikes()

			interval = v482 and v482.STRIKE_STATS[p169] and v482.STRIKE_STATS[p169].interval or 0.7
		end

		return interval
	end,
	equipAxe = function(p170)
		local v483 = v458()

		if v483 and (v483.Name == "Iron Axe" or v483.Name == "Axe") then
			return true
		end

		local v484

		for _, v in ipairs(v448()) do
			if v.Name == "Iron Axe" then
				v484 = v

				break
			elseif v.Name == "Axe" then
				v484 = v
			end
		end

		if v484 then
			v460(v484)

			return true
		end

		if p170 and v483 then
			local v487 = v443()

			if v487 then
				pcall(v487.UnequipTools, v487)
			end
		end

		return false
	end,
	ready = function(p171)
		return os.clock() - t31.lastStrike >= t41.interval(p171) + 0.03
	end
}

do
	t41.step = function()
		local v488 = v441()
		local v489 = v443()

		if not v488 or not v489 or v489.Health <= 0 then
			return
		end

		if t32.autoEquipAxe and not t31.manual and (not t31.job or t31.job == "wood" or t31.job == "hunt") then
			t41.equipAxe()
		end

		local v490 = t41.weapon()
		local v491 = t39.strikes()
		local v492 = v490 and v491 and v491.STRIKE_STATS[v490]

		if not v492 or not v492.hurtsCreatures or not t41.ready(v490) then
			return
		end

		local Position = v488.Position
		local v494 = next(t32.auraTargets) == nil

		for i = 0, 7 do
			local v496 = i / 8 * math.pi * 2
			local t42 = {
				Position = Position,
				CFrame = CFrame.lookAt(Position, Position + Vector3.new(math.cos(v496), 0, math.sin(v496)))
			}

			for _, v in ipairs(t34) do
				if not v494 and not t32.auraTargets[v.key] then
					continue
				end

				local v500 = t39.controller(v.id)

				if v500 and v385(v500.strikeInFront, v500, t42, v490) then
					t31.lastStrike = os.clock()
					t31.hits += 1

					return
				end
			end
		end
	end
end

local t43 = {
	list = function()
		local t44 = {}
		local v503, v504, v505 = ipairs(CollectionService:GetTagged("DroppedItem"))
		local v506 = geniter(v503, v504, v505)
		local v507 = table.pack(v506())

		if v507[1] then
			local v508 = v507[3]

			while true do
				if not v508:IsA("BasePart") or not v508:IsDescendantOf(workspace) then
					local v509 = table.pack(v506())

					if v509[1] then
						v508 = v509[3]

						continue
					end

					break
				end

				local attribute = v508:GetAttribute("itemId")

				if not attribute then
					local v511 = table.pack(v506())

					if not v511[1] then
						break
					end

					v508 = v511[3]

					continue
				end

				if attribute == "Spark" then
					local v512 = table.pack(v506())

					if not v512[1] then
						break
					end

					v508 = v512[3]

					continue
				elseif next(t32.pickupFilter) == nil or t32.pickupFilter[attribute] then
					table.insert(t44, v508)

					local v513 = table.pack(v506())

					if v513[1] then
						v508 = v513[3]

						continue
					end
				else
					local v514 = table.pack(v506())

					if v514[1] then
						v508 = v514[3]

						continue
					end
				end

				break
			end
		end

		return t44
	end
}
local t45

t45 = {
	state = nil,
	lastTp = 0,
	init = function()
		if t45.ready then
			return
		end

		t45.ready = true

		local Raft = t39.net("Raft", "Events")
		local RaftBoardingChanged = Raft and Raft.RaftBoardingChanged

		if RaftBoardingChanged then
			local v518 = v385(RaftBoardingChanged.connect, RaftBoardingChanged, function(p172)
				t45.state = p172
			end)

			if v518 then
				table.insert(t35, v518)
			end
		end

		task.spawn(function()
			local Raft2 = t39.invoke("Raft", "requestRaftBoarding")

			if type(Raft2) == "table" and t45.state == nil then
				t45.state = Raft2
			end
		end)
	end,
	phase = function()
		local state = t45.state

		return type(state) == "table" and state.phase or nil
	end
}
t45.aboard = function()
	local state = t45.state

	if type(state) ~= "table" then
		return v466() ~= nil
	end

	local aboard = state.aboard or {}

	for _, v in ipairs(aboard) do
		if v == LocalPlayer.UserId then
			return true
		end
	end

	return false
end
t45.leaving = function()
	local v525 = t45.phase()

	return (v525 == "counting" or v525 == "allReady") and not t45.aboard()
end
t45.goAboard = function()
	if os.clock() - t45.lastTp < 1.2 then
		return
	end

	local v526 = v469()

	if v526 then
		t45.lastTp = os.clock()
		v445(v526.CFrame * CFrame.new(0, v526.Size.Y / 2 + 3, 0))
	end
end

local t46 = {
	blocked = function(p173)
		local v528 = t31.blocked[p173]

		if v528 then
			if os.clock() < v528 then
				return true
			end
		end

		t31.blocked[p173] = nil

		return false
	end,
	fail = function(p174, p175, p176)
		local v529 = (t31.fails[p174] or 0) + 1

		if (p175 or 3) <= v529 then
			t31.fails[p174] = nil
			t31.blocked[p174] = os.clock() + (p176 or 60)
		else
			t31.fails[p174] = v529
		end
	end,
	ok = function(p177)
		t31.fails[p177] = nil
	end
}

t46.check = function(p178, p179, p180, p181, p182)
	if p180 < p179 then
		t46.ok(p178)

		return true
	end

	t46.fail(p178, p181, p182)

	return false
end

local t47

t47 = {
	saveSpot = function()
		if t31.spot then
			return
		end

		local v531 = v441()

		if not v531 then
			return
		end

		local v532 = v466()

		if v532 then
			t31.spot = {
				raft = v532,
				offset = v532.CFrame:ToObjectSpace(v531.CFrame)
			}
		else
			t31.spot = {
				cf = v531.CFrame
			}
		end
	end,
	goBack = function()
		local spot = t31.spot

		t31.spot = nil

		if not spot then
			return
		end

		if spot.raft and spot.raft.Parent then
			v445(spot.raft.CFrame * spot.offset)
		elseif spot.cf then
			v445(spot.cf)

			return
		end
	end,
	ground = function(p183, p184)
		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude

		local filterDescendantsInstances = { v440() }
		local v536 = p184 or {}

		for _, v in ipairs(v536) do
			table.insert(filterDescendantsInstances, v)
		end

		raycastParams.FilterDescendantsInstances = filterDescendantsInstances
		raycastParams.IgnoreWater = false

		local hit = workspace:Raycast(p183 + Vector3.new(0, 30, 0), Vector3.new(0, -90, 0), raycastParams)

		return hit and hit.Position or p183
	end,
	origin = function()
		local v540 = v469()

		if v540 and v540.Parent then
			return v540.Position
		end

		local v541 = v441()

		return v541 and v541.Position
	end,
	inRange = function(p185)
		local v542 = t47.origin()

		if v542 == nil or t32.farmRange < (p185 - v542).Magnitude then
			return false
		end

		if t47.nightLimit then
			local ok, result = pcall(t47.nightLimit, p185)

			if ok and result == false then
				return false
			end
		end

		return true
	end
}
t47.trees = function()
	local tree = t39.controller("tree")
	local riverPropsController = tree and tree.riverPropsController
	local v547 = v441()

	if not riverPropsController or not v547 then
		t31.farmNote = tree and "Tree system not ready" or "Tree controller not found"

		return false
	end

	local v548 = v385(riverPropsController.findNearestTree, riverPropsController, v547.Position, t32.farmRange)

	if not v548 or not v548.trunk or not t47.inRange(v548.trunk.Position) then
		v548 = v385(riverPropsController.findNearestTree, riverPropsController, t47.origin(), t32.farmRange)
	end

	local trunk = v548 and v548.trunk

	if trunk and trunk.Parent then
		if t47.inRange(trunk.Position) then
			if not t46.blocked(trunk) then
				t31.treeTime[trunk] = t31.treeTime[trunk] or os.clock()

				if os.clock() - t31.treeTime[trunk] > 25 then
					t31.treeTime[trunk] = nil
					t31.blocked[trunk] = os.clock() + 120

					return false
				end

				t31.farmNote = "Chopping tree"
				t47.saveSpot()
				t41.equipAxe(true)

				local Position = trunk.Position
				local v551 = v399(v547.Position - Position)
				local v552 = v551.Magnitude - trunk.Size.X / 2

				if v552 > 2.6 or v552 < 0.4 then
					local v553 = Position + (v551.Magnitude > 0.1 and v551.Unit or Vector3.new(1, 0, 0)) * (trunk.Size.X / 2 + 1.6)
					local v554 = t47.ground(Vector3.new(v553.X, Position.Y, v553.Z), { riverPropsController.treesFolder }) + Vector3.new(0, 3, 0)

					v445(CFrame.lookAt(v554, Vector3.new(Position.X, v554.Y, Position.Z)))
					task.wait(0.1)
					v547 = v441()

					if not v547 then
						return true
					end
				end

				v547.CFrame = CFrame.lookAt(v547.Position, Vector3.new(Position.X, v547.Position.Y, Position.Z))

				local v555 = t41.weapon()

				if not v555 or not t41.ready(v555) then
					return true
				end

				local t48 = {
					Position = v547.Position,
					CFrame = v547.CFrame
				}
				local fallingTree = t39.controller("fallingTree")

				if fallingTree and v385(fallingTree.strikeTrunkInFront, fallingTree, t48, v555) or v385(tree.strikeTreeInFront, tree, t48, v555) then
					t31.lastStrike = os.clock()
					t31.chops += 1
				end

				return true
			end
		end
	end

	t31.farmNote = "No trees left in range"

	return false
end

local function embers()
	local ember = t39.controller("ember")
	local v560 = v441()
	local loader = ember and ember.loader

	if not loader or not v560 then
		return false
	end

	local t49 = {}
	local v563 = v385(loader.getLoaded, loader) or {}

	for _, v in pairs(v563) do
		local value = type(v) == "table" and v.value
		local visual = value and value.visual

		if visual and not t46.blocked(value) then
			local v568 = v385(visual.getPosition, visual)

			if v568 and t47.inRange(v568) then
				table.insert(t49, {
					value = value,
					visual = visual,
					pos = v568
				})
			end
		end
	end

	if #t49 == 0 then
		return false
	end

	table.sort(t49, function(p186, p187)
		return (p186.pos - v560.Position).Magnitude < (p187.pos - v560.Position).Magnitude
	end)
	t31.farmNote = "Collecting " .. #t49 .. " embers"
	t47.saveSpot()

	for i, v in ipairs(t49) do
		if i > 12 or not t31.alive or t45.leaving() then
			break
		end

		if v.value.visual then
			v445(v.pos + Vector3.new(0, 2.5, 0))
			task.wait(0.12)
			pcall(ember.pullIn, ember, v.value, v.visual)
			t31.embers += 1
			t46.fail(v.value, 3, 60)
		end
	end

	return true
end

t47.embers = embers
t47.items = function()
	if not v441() then
		return false
	end

	local t50 = {}
	local v572, v573, v574 = ipairs(t43.list())

	for _, v in v572, v573, v574 do
		local v577 = t31.picked[v]

		if (not v577 or os.clock() - v577 > 4) and not t46.blocked(v) and t47.inRange(v.Position) then
			table.insert(t50, v)
		end
	end

	if #t50 == 0 then
		return false
	end

	t31.farmNote = "Collecting " .. #t50 .. " items"
	t47.saveSpot()

	local v578, v579, v580 = ipairs(t50)
	local v581 = geniter(v578, v579, v580)
	local v582 = table.pack(v581())

	if v582[1] then
		local v583 = v582[2]
		local v584 = v582[3]

		while not (v583 > 10) and t31.alive and not t45.leaving() do
			if v584.Parent then
				t31.picked[v584] = os.clock()
				v445(v584.Position + Vector3.new(0, 3, 0))
				task.wait(0.2)

				if t39.fire("Item", "PickUpItem", v584) then
					t31.items += 1
				end

				task.wait(0.25)

				if v584.Parent and v584:IsDescendantOf(workspace) then
					t46.fail(v584, 2, 90)
				end
			end

			local v585 = table.pack(v581())

			if not v585[1] then
				break
			end

			v583 = v585[2]
			v584 = v585[3]
		end
	end

	return true
end
t47.chests = function()
	if not v441() then
		return false
	end

	local bearChest = t39.controller("bearChest")
	local chests = bearChest and type(bearChest.chests) == "table" and bearChest.chests or {}

	for k, chest in pairs(chests) do
		if not t31.grabbed["b" .. tostring(k)] then
			local v590 = v472(chest)

			if not v590 or not t47.inRange(v590) then
				continue
			end

			t31.grabbed["b" .. tostring(k)] = true
			t47.saveSpot()
			v445(v590 + Vector3.new(0, 3, 0))
			task.wait(0.25)
			pcall(bearChest.grab, bearChest, k, chest)
			t31.chests += 1
			task.wait(0.6)

			return true
		end
	end

	local passBy = t39.controller("passBy")
	local v592 = passBy and v385(passBy.getLoaded, passBy)
	local v593 = type(v592) == "table" and v592 or {}

	for _, v in pairs(v593) do
		local value = type(v) == "table" and (v.value or v)
		local spot = type(value) == "table" and value.spot
		local id = spot and spot.id

		if id and not t31.grabbed["p" .. tostring(id)] and (not passBy.claimedIds or not passBy.claimedIds[id]) then
			local v599 = v472(value)

			if not v599 or not t47.inRange(v599) then
				continue
			end

			t31.grabbed["p" .. tostring(id)] = true
			t47.saveSpot()
			v445(v599 + Vector3.new(0, 3, 0))
			task.wait(0.25)
			pcall(passBy.grab, passBy, value)
			t31.chests += 1
			task.wait(0.6)

			return true
		end
	end

	return false
end

local t51

t51 = {
	find = function(p188)
		local fishing = t39.controller("fishing")
		local actionController = fishing and fishing.actionController
		local actions = actionController and actionController.actions or {}

		for _, action in ipairs(actions) do
			if type(action) == "table" and action.id == p188 then
				return action
			end
		end

		return nil
	end,
	start = function(p189)
		local v606 = t51.find(p189)

		if v606 and (not v606.isAvailable or v385(v606.isAvailable)) and v606.start then
			pcall(v606.start)

			return true
		end

		return false
	end
}

local t52 = {
	note = "Idle",
	rod = function()
		local v608 = v440()

		return v608 and v608:FindFirstChild("Fishing Rod")
	end
}

t52.step = function()
	local fishing = t39.controller("fishing")

	if not fishing then
		t52.note = "Fishing not loaded"

		return false
	end

	if not t52.rod() then
		local v610

		for _, v in ipairs(v448()) do
			if v.Name == "Fishing Rod" then
				v610 = v

				break
			end
		end

		if v610 then
			v460(v610)
			t52.note = "Equipping rod"

			return true
		end

		if t52.borrow and t52.borrow() then
			t52.note = "Borrowing a rod from a fisherman"

			return true
		end

		t52.note = "Need a Fishing Rod"

		return false
	end

	if fishing.state ~= "idle" then
		if fishing.state ~= "waiting" then
			t52.note = "Reeling"
		elseif fishing.bite then
			t31.biteAt = t31.biteAt or os.clock()
			t52.note = "Bite!"

			if t32.reelDelay <= os.clock() - t31.biteAt and t51.start("fishReel") then
				t31.fish += 1
				t31.biteAt = nil
			end
		else
			t52.note = "Waiting for a bite"
		end

		return true
	end

	t31.biteAt = nil

	if t51.start("fishCast") then
		t52.note = "Casting"
		t52.failAt = nil

		return true
	end

	t52.failAt = t52.failAt or os.clock()

	if os.clock() - t52.failAt > 0.6 and not v466() and (not t32.stayCamp or not t52.night()) then
		local v613 = v469()

		if v613 then
			t52.note = "Moving to raft to fish"
			t52.failAt = nil
			t31.spot = nil
			v445(v613.CFrame * CFrame.new(0, v613.Size.Y / 2 + 3, 0))
			task.wait(0.4)

			return true
		end
	end

	t52.note = "No water in reach"

	return os.clock() - t52.failAt < 1.5
end
t52.night = function()
	local dayNight = t39.controller("dayNight")

	return dayNight ~= nil and v385(dayNight.isDaytime, dayNight) == false
end

local t53

t53 = {
	isPaddle = function(p190)
		local PaddleTools = t39.shared("PaddleTools", "utils", "items", "PaddleTools")
		local PaddleTools2 = PaddleTools and PaddleTools.PaddleTools

		if PaddleTools2 then
			if PaddleTools2.getKind then
				return v385(PaddleTools2.getKind, p190) ~= nil
			end
		end

		local v618 = p190.Name:lower()

		return v618:find("paddle") ~= nil or v618:find("oar") ~= nil
	end,
	hasPaddle = function()
		for _, v in ipairs(v448()) do
			if t53.isPaddle(v) then
				return true
			end
		end

		return false
	end,
	PADDLE_RANK = {
		KeeperOar = 4,
		SteamboatPaddle = 3,
		CarvedOar = 2,
		paddle = 1
	}
}

do
	t53.paddleRank = function(p191)
		if p191 and t53.isPaddle(p191) then
			return t53.PADDLE_RANK[p191:GetAttribute("itemId")] or t53.PADDLE_RANK.paddle
		end

		return 0
	end
end

do
	t53.equipPaddle = function()
		local v621 = v458()
		local v622
		local v623 = t53.paddleRank(v621)

		for _, v in ipairs(v448()) do
			local v626 = t53.paddleRank(v)

			if v623 < v626 then
				v622 = v
				v623 = v626
			end
		end

		if not v622 then
			return v623 > 0
		end

		v460(v622)
		task.wait(0.15)

		return true
	end
end

do
	t53.paddleSpot = function(p192)
		local paddle = t39.controller("paddle")
		local RaftPaddling = t39.shared("RaftPaddling", "utils", "world", "RaftPaddling")
		local RaftPaddling2 = RaftPaddling and RaftPaddling.RaftPaddling
		local v630 = paddle and v385(paddle.getDownstreamDirection, paddle, p192)
		local v631 = paddle and v385(paddle.getDeckFootprint, paddle, p192)
		local v632 = p192.Size / 2
		local t54 = {}

		for _, v in ipairs({
			Vector3.new(0, 0, 1),
			Vector3.new(0, 0, -1),
			Vector3.new(1, 0, 0),
			Vector3.new(-1, 0, 0)
		}) do
			local X = v.X ~= 0 and v632.X or v632.Z
			local v637 = p192.CFrame:VectorToWorldSpace(v)
			local n4 = 0

			if typeof(v630) == "Vector3" then
				local v639 = v637:Dot(v630)

				n4 = math.abs(v639) + (v639 < 0 and 0.1 or 0)
			end

			for _, v2 in ipairs({
				0.9,
				1.4,
				0.5
			}) do
				table.insert(t54, {
					pos = v * (X - v2),
					score = n4 - v2 * 0.01
				})
			end
		end

		table.sort(t54, function(p193, p194)
			return p193.score > p194.score
		end)

		for _, v in ipairs(t54) do
			if RaftPaddling2 and v631 and not v385(RaftPaddling2.getStroke, p192.Size, v631, v.pos) then
				continue
			end

			return p192.CFrame * CFrame.new(v.pos.X, v632.Y + 3, v.pos.Z)
		end

		return p192.CFrame * CFrame.new(0, v632.Y + 3, 0)
	end
end

t53.goTo = function(p195)
	local v644 = v469()
	local v645 = v441()

	if not v644 or not v645 then
		return nil
	end

	if (p195 or 11) < (v645.Position - v644.Position).Magnitude then
		t47.saveSpot()
		v445(v644.CFrame * CFrame.new(0, v644.Size.Y / 2 + 3, 0))
		task.wait(0.35)
	end

	return v644
end
t53.paddleStep = function()
	t45.init()

	if t45.state ~= nil then
		return false
	end

	local v646 = v466()

	if not v646 then
		local v647 = v469()

		if not v647 or not t53.hasPaddle() then
			return false
		end

		t31.spot = nil
		v445(t53.paddleSpot(v647))
		task.wait(0.4)

		return true
	end

	if not t53.equipPaddle() then
		return false
	end

	local paddle = t39.controller("paddle")

	if not paddle or not v385(paddle.canPaddle, paddle) then
		return true
	end

	if paddle.activeStrokeName == nil then
		t31.noStrokeAt = t31.noStrokeAt or os.clock()

		if os.clock() - t31.noStrokeAt > 0.8 then
			if os.clock() - (t31.paddleMoveAt or 0) > 3 then
				t31.paddleMoveAt = os.clock()
				t31.noStrokeAt = nil
				v445(t53.paddleSpot(v646))
				task.wait(0.25)

				return true
			end
		end
	else
		t31.noStrokeAt = nil
	end

	if paddle.activeStrokeName then
		if paddle.strokeStartTime == nil then
			pcall(paddle.tryLocalStroke, paddle)

			if paddle.strokeStartTime ~= nil then
				t31.strokes += 1
				t31.lastStroke = os.clock()
			end
		end

		return true
	end

	local serverTimeNow = workspace:GetServerTimeNow()
	local v650 = v385(paddle.getLocalStrokeDuration, paddle, serverTimeNow) or 1

	if os.clock() - t31.lastStroke < v650 then
		return true
	end

	local n5 = 0.4
	local RaftPaddling = t39.shared("RaftPaddling", "utils", "world", "RaftPaddling")

	if RaftPaddling and RaftPaddling.PADDLE_IMPULSE_LEAD then
		n5 = RaftPaddling.PADDLE_IMPULSE_LEAD
	end

	if t39.fire("Raft", "RequestPaddleStroke", v646, serverTimeNow + n5) then
		t31.lastStroke = os.clock()
		t31.strokes += 1
	end

	return true
end
t53.woodNeeded = function()
	local needCache = t53.needCache

	if needCache and os.clock() - needCache.at < 0.5 and (not needCache.raft or needCache.raft.Parent) then
		return needCache.raft, needCache.need
	end

	local v654, v655 = t53.computeNeed()

	t53.needCache = {
		at = os.clock(),
		raft = v654,
		need = v655
	}

	return v654, v655
end

do
	local function computeNeed()
		local v657 = v469()

		if not v657 then
			return nil, 0
		end

		t45.init()

		local RaftWork = t39.shared("RaftWork", "utils", "world", "RaftWork")
		local RaftWork2 = RaftWork and RaftWork.RaftWork

		if not RaftWork2 then
			return v657, 9
		end

		local v660 = v385(RaftWork2.getJobs, v657, t45.state ~= nil)

		if type(v660) == "table" then
			return v657, v385(RaftWork2.getRemaining, v657, v660) or 0
		end

		return v657, 0
	end

	t53.computeNeed = computeNeed
end

t53.depositStep = function(p196)
	local v661 = v464("wood")

	if v661 <= 0 or os.clock() - t31.lastDeposit < 2.5 or t46.blocked("deposit") then
		return false
	end

	local v662, v663 = t53.woodNeeded()

	if not v662 or v663 <= 0 then
		return false
	end

	if not p196 and v661 < math.min(v663, 9) then
		return false
	end

	t53.goTo(11)
	t39.fire("Raft", "DepositRaftWood", v662)
	t53.needCache = nil
	t31.lastDeposit = os.clock()
	task.wait(1)

	if t46.check("deposit", v661, v464("wood"), 2, 40) then
		t31.deposits += 1
	end

	return true
end

local t55 = {
	findTool = function(p197)
		local v665
		local v666

		for _, v in ipairs(v448()) do
			local attribute = v:GetAttribute("itemId")
			local v670 = attribute and p197(attribute, t39.items()[attribute])

			if v670 and (not v666 or v666 < v670) then
				v665 = v
				v666 = v670
			end
		end

		return v665
	end
}

do
	t55.eatStep = function()
		local v671 = tonumber(LocalPlayer:GetAttribute("hunger"))
		local v672 = tonumber(LocalPlayer:GetAttribute("maxHunger")) or 100

		if not v671 or v672 <= 0 or t32.eatAt < v671 / v672 * 100 then
			return false
		end

		local pickFood = t55.pickFood and t55.pickFood()
		local v674

		if pickFood then
			v674 = v458()
			v460(pickFood)
		else
			pickFood = t55.findTool(function(p198, p199)
				return p199 and p199.food and p199.food.hungerRestored or nil
			end)

			if not pickFood then
				return false
			end

			v674 = v458()
			v460(pickFood)
		end

		task.wait(0.15)
		t39.fire("Item", "EatHeldItem")

		local Eating = t39.shared("Eating", "constants", "items", "Eating")

		task.wait((Eating and Eating.EAT_DURATION or 1.6) + 0.3)
		t31.meals += 1

		if v674 ~= pickFood then
			v462(v674)
		end

		return true
	end
end

t55.healStep = function()
	local v676 = v443()

	if not v676 or v676.Health <= 0 or t32.healAt < v676.Health / v676.MaxHealth * 100 then
		return false
	end

	if os.clock() - (t31.lastHeal or 0) < 4 then
		return false
	end

	local v677 = t55.findTool(function(p200)
		return p200 == "Bandage" and 1 or nil
	end)

	if not v677 then
		return false
	end

	t31.lastHeal = os.clock()

	local v678 = v458()

	v460(v677)
	task.wait(0.15)
	t39.fire("Item", "UseHeldItem")
	task.wait(3.3)

	if v678 ~= v677 then
		v462(v678)
	end

	return true
end
t55.knocked = function()
	local t56 = {}
	local serverTimeNow = workspace:GetServerTimeNow()

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			local attribute = player:GetAttribute("knockedUntil")

			if type(attribute) == "number" and serverTimeNow < attribute and not player:GetAttribute("isDead") then
				table.insert(t56, player)
			end
		end
	end

	return t56
end
t55.reviveStep = function()
	local v684 = v441()
	local v685 = v443()

	if not v684 or not v685 or v685.Health <= 1 then
		return false
	end

	for _, v in ipairs(t55.knocked()) do
		local HumanoidRootPart = v.Character and v.Character:FindFirstChild("HumanoidRootPart")

		if HumanoidRootPart and not t46.blocked(v) then
			local Magnitude = (HumanoidRootPart.Position - v684.Position).Magnitude

			if not (Magnitude <= 11) and not t32.tpRevive then
				continue
			end

			if Magnitude > 11 then
				t47.saveSpot()
				v445(HumanoidRootPart.Position + Vector3.new(2, 2, 0))
				task.wait(0.2)
			end

			local n6 = 1
			local ClassRules = t39.shared("ClassRules", "utils", "classes", "ClassRules")

			if ClassRules and ClassRules.ClassRules then
				n6 = v385(ClassRules.ClassRules.getReviveHoldScale, LocalPlayer) or 1
			end

			t39.fire("Knock", "StartRevive", v)

			local v692 = 5 * n6 - 0.55
			local now = os.clock()

			while t31.alive and os.clock() - now < v692 do
				local v694 = v441()

				if t32.tpRevive and HumanoidRootPart.Parent and v694 and (HumanoidRootPart.Position - v694.Position).Magnitude > 9 then
					v445(HumanoidRootPart.Position + Vector3.new(2, 2, 0))
				end

				task.wait(0.1)
			end

			t39.fire("Knock", "FinishRevive", v)
			task.wait(0.6)

			if table.find(t55.knocked(), v) then
				t46.fail(v, 2, 15)
			else
				t31.revives += 1
			end

			return true
		end
	end

	return false
end

local t57

t57 = {
	stop = function()
		if t57.bv then
			t57.bv:Destroy()
			t57.bv = nil
		end

		if t57.bg then
			t57.bg:Destroy()
			t57.bg = nil
		end

		local v696 = v443()

		if v696 then
			v696.PlatformStand = false
		end
	end
}
t57.step = function()
	local v697 = v441()
	local v698 = v443()

	if v697 then
		if v698 then
			if not t57.bv or t57.bv.Parent ~= v697 then
				t57.stop()
				t57.bv = Instance.new("BodyVelocity")
				t57.bv.MaxForce = Vector3.new(1000000, 1000000, 1000000)
				t57.bv.Velocity = Vector3.zero
				t57.bv.Parent = v697
				t57.bg = Instance.new("BodyGyro")
				t57.bg.MaxTorque = Vector3.new(1000000, 1000000, 1000000)
				t57.bg.P = 9000
				t57.bg.Parent = v697
			end

			v698.PlatformStand = true

			local CurrentCamera = workspace.CurrentCamera
			local vector3 = Vector3.zero

			if UserInputService:IsKeyDown(Enum.KeyCode.W) then
				vector3 += CurrentCamera.CFrame.LookVector
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.S) then
				vector3 -= CurrentCamera.CFrame.LookVector
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.A) then
				vector3 -= CurrentCamera.CFrame.RightVector
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.D) then
				vector3 += CurrentCamera.CFrame.RightVector
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
				vector3 += Vector3.new(0, 1, 0)
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
				vector3 -= Vector3.new(0, 1, 0)
			end

			if v698.MoveDirection.Magnitude > 0 and vector3.Magnitude == 0 then
				vector3 = v698.MoveDirection
			end

			t57.bv.Velocity = vector3.Magnitude > 0 and vector3.Unit * t32.flySpeed or Vector3.zero
			t57.bg.CFrame = CurrentCamera.CFrame

			return
		end
	end
end

local t58 = {}

do
	t58.folder = function()
		if not t58.root or not t58.root.Parent then
			local Folder = Instance.new("Folder")

			Folder.Name = "NeoxRiverEsp"
			Folder.Parent = workspace.CurrentCamera or workspace
			t58.root = Folder
		end

		return t58.root
	end
end

do
	t58.set = function(p201, p202, p203, p204, p205, p206)
		local v703 = p201 .. ":" .. p202
		local v704 = t31.markers[v703]

		if not v704 then
			v704 = {
				group = p201,
				part = Instance.new("Part")
			}
			v704.part.Anchored = true
			v704.part.CanCollide = false
			v704.part.CanQuery = false
			v704.part.CanTouch = false
			v704.part.Transparency = 1
			v704.part.Size = Vector3.new(0.2, 0.2, 0.2)
			v704.part.Parent = t58.folder()
			v704.bb = Instance.new("BillboardGui")
			v704.bb.AlwaysOnTop = true
			v704.bb.Size = UDim2.fromOffset(200, 28)
			v704.bb.StudsOffset = Vector3.new(0, 2.5, 0)
			v704.bb.Adornee = v704.part
			v704.bb.Parent = t58.folder()
			v704.label = Instance.new("TextLabel")
			v704.label.BackgroundTransparency = 1
			v704.label.Size = UDim2.fromScale(1, 1)
			v704.label.Font = Enum.Font.GothamBold
			v704.label.TextSize = 13
			v704.label.TextStrokeTransparency = 0.4
			v704.label.Parent = v704.bb
			t31.markers[v703] = v704
		end

		v704.seen = true

		if p203 then
			v704.part.CFrame = CFrame.new(p203)
		end

		if p206 then
			if not v704.hl then
				v704.hl = Instance.new("Highlight")
				v704.hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				v704.hl.FillTransparency = 0.65
				v704.hl.Parent = t58.folder()
			end

			v704.hl.Adornee = p206
			v704.hl.FillColor = p205
			v704.hl.OutlineColor = p205
		end

		v704.label.Text = p204
		v704.label.TextColor3 = p205
	end
end

t58.sweep = function(p207)
	for k, marker in pairs(t31.markers) do
		if marker.group == p207 then
			if marker.seen then
				marker.seen = false
			else
				marker.part:Destroy()
				marker.bb:Destroy()

				if marker.hl then
					marker.hl:Destroy()
				end

				t31.markers[k] = nil
			end
		end
	end
end
t58.clear = function(p208)
	for k, marker in pairs(t31.markers) do
		if p208 == nil or marker.group == p208 then
			marker.part:Destroy()
			marker.bb:Destroy()

			if marker.hl then
				marker.hl:Destroy()
			end

			t31.markers[k] = nil
		end
	end
end

local function v709(p209)
	local v710 = v441()

	return v710 and math.floor((p209 - v710.Position).Magnitude) or 0
end

local t59 = {
	creatures = function()
		local color3 = Color3.fromRGB(255, 90, 90)
		local alligator = t39.controller("alligator")
		local alligators = alligator and alligator.alligators or {}

		for k, alligator2 in pairs(alligators) do
			if type(alligator2) == "table" and not alligator2.isDead and typeof(alligator2.shownPose) == "CFrame" then
				local Position = alligator2.shownPose.Position

				t58.set("creatures", "a" .. tostring(k), Position, string.format("Alligator [%dm]", v709(Position)), color3)
			end
		end

		local snake = t39.controller("snake")
		local snakes = snake and snake.snakes or {}

		for k, snake2 in pairs(snakes) do
			if type(snake2) == "table" and typeof(snake2.shownCFrame) == "CFrame" then
				local Position = snake2.shownCFrame.Position

				t58.set("creatures", "s" .. tostring(k), Position, string.format("Snake [%dm]", v709(Position)), Color3.fromRGB(120, 255, 90))
			end
		end

		local bear = t39.controller("bear")
		local bears = bear and bear.bears or {}

		for k, bear2 in pairs(bears) do
			if type(bear2) == "table" and typeof(bear2.shownPosition) == "Vector3" then
				local shownPosition = bear2.shownPosition

				t58.set("creatures", "b" .. tostring(k), shownPosition + Vector3.new(0, 3, 0), string.format("Bear [%dm]", v709(shownPosition)), Color3.fromRGB(200, 140, 80))
			end
		end

		local bandit = t39.controller("bandit")

		if bandit then
			local function v729(p210, p211)
				if typeof(p211) == "Vector3" then
					t58.set("creatures", "d" .. tostring(p210), p211, string.format("Bandit [%dm]", v709(p211)), Color3.fromRGB(255, 160, 60))
				end
			end

			if bandit.deck then
				pcall(bandit.deck.forEachTarget, bandit.deck, v729)
			end

			if bandit.fleet then
				pcall(bandit.fleet.forEachTarget, bandit.fleet, v729)
			end
		end

		t58.sweep("creatures")
	end,
	items = function()
		local v730 = t39.items()

		for _, v in ipairs(CollectionService:GetTagged("DroppedItem")) do
			if v:IsA("BasePart") and v:IsDescendantOf(workspace) then
				local attribute = v:GetAttribute("itemId")
				local v734 = attribute and v730[attribute]
				local displayName = v734 and v734.displayName or tostring(attribute)

				t58.set("items", v:GetDebugId(), v.Position, string.format("%s [%dm]", displayName, v709(v.Position)), Color3.fromRGB(255, 220, 90))
			end
		end

		t58.sweep("items")
	end,
	players = function()
		local serverTimeNow = workspace:GetServerTimeNow()
		local v737, v738, v739 = ipairs(Players:GetPlayers())
		local v740 = geniter(v737, v738, v739)
		local HumanoidRootPart

		while true do
			local v742 = table.pack(v740())

			if not v742[1] then
				break
			end

			local v743 = v742[3]
			local Character = v743.Character

			if not Character then
				continue
			end

			local exitTo2

			while true do
				HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

				local exitTo

				while true do
					if v743 == LocalPlayer or not HumanoidRootPart then
						local v747 = table.pack(v740())

						if not v747[1] then
							break
						end

						v743 = v747[3]
						Character = v743.Character
						HumanoidRootPart = Character

						if HumanoidRootPart then
							exitTo = 2

							break
						end

						continue
					end

					exitTo = 1

					break
				end

				if exitTo == 1 then
					exitTo2 = 1

					break
				elseif exitTo == 2 then
					continue
				end

				break
			end

			if exitTo2 == 1 then
				local v748 = type(v743:GetAttribute("knockedUntil")) == "number" and v743:GetAttribute("knockedUntil") > serverTimeNow
				local color3 = v748 and Color3.fromRGB(255, 70, 70) or Color3.fromRGB(110, 200, 255)

				t58.set("players", tostring(v743.UserId), HumanoidRootPart.Position, string.format("%s%s [%dm]", v743.DisplayName, v748 and " (DOWN)" or "", v709(HumanoidRootPart.Position)), color3, Character)

				continue
			end

			break
		end

		t58.sweep("players")
	end
}
local t60 = {
	note = "Idle",
	reach = function(p212)
		local v751 = t47.origin()

		return v751 ~= nil and typeof(p212) == "Vector3" and (p212 - v751).Magnitude <= math.max(t32.farmRange, 150)
	end,
	RECIPES = {
		["Cooked Fish"] = "CookedFish",
		["Fish Stew"] = "FishStew"
	},
	isNight = function()
		local dayNight = t39.controller("dayNight")

		return dayNight ~= nil and v385(dayNight.isDaytime, dayNight) == false
	end,
	data = function()
		for _, v in ipairs({
			"traderShop",
			"lore"
		}) do
			local v755 = t39.controller(v)
			local dataController = v755 and v755.dataController
			local v757 = dataController and v385(dataController.getDataIfLoaded, dataController)

			if type(v757) == "table" then
				return v757
			end
		end

		return nil
	end
}

do
	t60.embers = function()
		local v758 = t60.data()

		return v758 and tonumber(v758.Gold) or 0
	end
end

t60.prices = function()
	local Traders = t39.shared("Traders", "constants", "world", "Traders")

	return Traders and Traders.TRADER_ITEMS or {}
end
t60.itemName = function(p213)
	local v760 = t39.items()[p213]

	return v760 and v760.displayName or tostring(p213)
end
t60.tradeOptions = function()
	local t61 = {}

	for k, v in pairs(t60.prices()) do
		table.insert(t61, {
			id = k,
			price = type(v) == "table" and v.embers or 0
		})
	end

	table.sort(t61, function(p214, p215)
		return p214.price < p215.price
	end)

	local t62 = {}
	local t63 = {}

	for _, v in ipairs(t61) do
		local v768 = string.format("%s - %d Embers", t60.itemName(v.id), v.price)

		table.insert(t62, v768)
		t63[v768] = v.id
	end

	return t62, t63
end
t60.countItem = function(p216)
	local n7 = 0

	for _, v in ipairs(v448()) do
		if v:GetAttribute("itemId") == p216 then
			n7 += math.max(tonumber(v:GetAttribute("count")) or 1, 1)
		end
	end

	return n7
end

do
	t60.go = function(p217, p218)
		local v772 = v441()

		if not v772 or typeof(p217) ~= "Vector3" then
			return false
		end

		if (v772.Position - p217).Magnitude <= p218 then
			return true
		end

		t47.saveSpot()

		local v773 = v399(v772.Position - p217)
		local Unit = v773.Magnitude > 0.1 and v773.Unit
		local v775 = p217 + (Unit or Vector3.new(1, 0, 0)) * math.clamp(p218 - 2.5, 1.5, 4)
		local v776 = t47.ground(Vector3.new(v775.X, p217.Y, v775.Z)) + Vector3.new(0, 3, 0)

		v445(CFrame.lookAt(v776, Vector3.new(p217.X, v776.Y, p217.Z)))
		task.wait(0.3)

		return true
	end
end

t60.nearest = function(p219)
	local v777 = v441()
	local v778
	local v779

	for _, v in ipairs(p219) do
		local Magnitude = v777 and (v.pos - v777.Position).Magnitude or 0

		if not v779 or Magnitude < v779 then
			v778 = v
			v779 = Magnitude
		end
	end

	return v778, v779
end
t60.fireList = function()
	local campFire = t39.controller("campFire")
	local t64 = {}
	local fires = campFire and type(campFire.fires) == "table" and campFire.fires or {}

	for _, fire in pairs(fires) do
		local core = type(fire) == "table" and fire.core

		if typeof(core) == "Instance" and core:IsA("BasePart") and core.Parent then
			table.insert(t64, {
				fire = fire,
				pos = core.Position,
				fuel = v385(campFire.getFuelLeft, campFire, fire)
			})
		end
	end

	return t64
end
t60.boatList = function()
	local traderBoat = t39.controller("traderBoat")
	local t65 = {}
	local boats = traderBoat and type(traderBoat.boats) == "table" and traderBoat.boats or {}

	for k, boat in pairs(boats) do
		local counter = type(boat) == "table" and boat.counter

		if typeof(counter) == "Instance" and counter.Parent then
			table.insert(t65, {
				boat = boat,
				campIndex = boat.campIndex or k,
				pos = counter.WorldPosition
			})
		end
	end

	return t65
end
t60.stationList = function()
	local craft = t39.controller("craft")
	local t66 = {}
	local views = craft and type(craft.views) == "table" and craft.views or {}

	for _, view in pairs(views) do
		if type(view) == "table" and typeof(view.model) == "Instance" and view.model.Parent then
			local workSpot = view.workSpot

			table.insert(t66, {
				view = view,
				pos = type(workSpot) == "table" and typeof(workSpot.center) == "Vector3" and workSpot.center or view.model:GetPivot().Position
			})
		end
	end

	return t66
end

do
	t60.loreList = function()
		local lore = t39.controller("lore")
		local t67 = {}
		local views = lore and type(lore.views) == "table" and lore.views or {}

		for k, view in pairs(views) do
			if type(view) == "table" then
				local notice = view.notice
				local paper = notice and notice.prop and notice.prop.paper

				if typeof(paper) == "Instance" and paper.Parent then
					table.insert(t67, {
						kind = "note",
						campIndex = k,
						view = view,
						pos = paper.Position
					})
				end

				local page = view.page
				local paper2 = page and page.prop and page.prop.paper

				if typeof(paper2) == "Instance" then
					if paper2.Parent and (not lore.takenZones or not lore.takenZones[page.zoneIndex]) then
						table.insert(t67, {
							kind = "page",
							campIndex = k,
							view = view,
							pos = paper2.Position
						})
					end
				end
			end
		end

		return t67
	end
end

t60.petList = function()
	local litter = t39.controller("litter")
	local t68 = {}
	local litters = litter and type(litter.litters) == "table" and litter.litters or {}

	for k, litter2 in pairs(litters) do
		local visuals = litter.visuals and litter.visuals[k]

		if type(litter2) == "table" and type(visuals) == "table" and type(litter2.babies) == "table" then
			for i, baby in ipairs(litter2.babies) do
				local v818 = type(visuals.babies) == "table" and visuals.babies[i - 1]
				local root = type(v818) == "table" and v818.root

				if baby.takenBy == nil and typeof(root) == "Instance" and root.Parent then
					table.insert(t68, {
						campIndex = k,
						index = i - 1,
						baby = baby,
						litter = litter2,
						pos = root.Position,
						species = litter2.species
					})
				end
			end
		end
	end

	return t68
end
t60.maxFuel = function()
	local CampFire = t39.shared("CampFire", "constants", "world", "CampFire")
	local CAMP_FIRE_TUNING = CampFire and CampFire.CAMP_FIRE_TUNING
	local maxFuel = CAMP_FIRE_TUNING and CAMP_FIRE_TUNING.maxFuel

	if type(maxFuel) == "table" then
		maxFuel = maxFuel[1]
	end

	return tonumber(maxFuel) or 60
end
t60.fuelPct = function(p220)
	return math.clamp((tonumber(p220) or 0) / math.max(t60.maxFuel(), 1) * 100, 0, 100)
end
t60.feed = function(p221)
	if not t60.isNight() or v464("wood") <= 0 then
		return false
	end

	local campFire = t39.controller("campFire")
	local v824 = v441()

	if not campFire or not v824 then
		return false
	end

	for _, v in ipairs(t60.fireList()) do
		local v827 = v385(campFire.getAddAmount, campFire, v.fuel or 0, true) or 0
		local v828 = "feed" .. tostring(v.fire.campIndex)
		local v829 = p221 == true

		if not v829 then
			v829 = t60.fuelPct(v.fuel) < (t32.fireBelow or 50)
		end

		if v827 >= 1 and v829 and not t46.blocked(v828) and t60.reach(v.pos) then
			t60.note = "Feeding the campfire"
			t60.go(v.pos, 6)

			local v830 = v464("wood")

			pcall(campFire.addWood, campFire, v.fire, true)
			task.wait(0.8)

			if t46.check(v828, v830, v464("wood"), 2, 45) then
				t31.fed += 1
			end

			return true
		end
	end

	return false
end
t60.cookIds = function()
	local t69 = {}
	local cookPick = t32.cookPick or {}

	for k in pairs(cookPick) do
		local v834 = t60.RECIPES[k]

		if v834 then
			t69[v834] = true
		end
	end

	if next(t69) == nil then
		t69.CookedFish = true
	end

	return t69
end

do
	t60.cook = function(p222)
		local craft = t39.controller("craft")

		if not craft or craft.isRequesting then
			return false
		end

		local v836 = t60.cookIds()
		local v837 = v441()

		for _, v in ipairs(t60.stationList()) do
			if v837 and (p222 or t60.reach(v.pos)) then
				local pairs_ = pairs
				local slots = type(v.view.slots) == "table" and v.view.slots or {}

				for k, slot in pairs_(slots) do
					local v844 = "cook" .. tostring(slot and slot.itemId)

					if type(slot) ~= "table" or not v836[slot.itemId] or t46.blocked(v844) or not v385(craft.canCraft, craft, v.view, k) then
						continue
					end

					t60.note = "Cooking " .. t60.itemName(slot.itemId)
					t60.go(v.pos, 7)

					local Fish = t60.countItem("Fish")

					pcall(craft.craft, craft, v.view, k)

					if not craft.isRequesting then
						t39.invoke("Craft", "requestCraft", v.view.station.id, k)
					end

					local now = os.clock()

					while craft.isRequesting and os.clock() - now < 4 do
						task.wait(0.1)
					end

					task.wait(0.4)

					if t46.check(v844, Fish, t60.countItem("Fish"), 2, 90) then
						t31.cooked += 1
					end

					return true
				end
			end
		end

		return false
	end
end

do
	t60.inStock = function(p223, p224)
		local stock = type(p223.stock) == "table" and p223.stock or {}

		for _, v in pairs(stock) do
			if (type(v) == "table" and (v.itemId or v.id) or v) == p224 then
				return true
			end
		end

		return false
	end
end

do
	t60.buyFrom = function(p225, p226)
		local v850 = t60.prices()[p226]
		local embers2 = type(v850) == "table" and v850.embers or 0

		if t60.embers() < embers2 then
			return false, "Not enough embers"
		end

		t60.note = "Buying " .. t60.itemName(p226)
		t60.go(p225.pos, 7)

		local Trader = t39.invoke("Trader", "buyWithEmbers", p225.campIndex, p226)

		task.wait(0.4)

		return Trader ~= false and Trader ~= nil, Trader
	end
end

do
	t60.buy = function()
		if v441() then
			if next(t32.buyList or {}) ~= nil then
				local v853, v854, v855 = ipairs(t60.boatList())
				local v856 = geniter(v853, v854, v855)
				local v857 = table.pack(v856())

				if not v857[1] then
					return false
				end

				local v858 = v857[3]
				local tradeMap, v860

				while true do
					if t60.reach(v858.pos) then
						local v861, v862, v863 = pairs(t32.buyList or {})
						local v864 = geniter(v861, v862, v863)
						local v865 = table.pack(v864())

						if v865[1] then
							local v866 = v865[2]
							local exitTo

							while true do
								tradeMap = t60.tradeMap and t60.tradeMap[v866]
								v860 = tostring(v858.campIndex) .. ":" .. tostring(tradeMap)

								if tradeMap and not t31.boughtAt[v860] and t60.inStock(v858.boat, tradeMap) then
									local v868 = t60.prices()[tradeMap]
									local v869 = t60.embers()

									if (type(v868) == "table" and v868.embers or 0) <= v869 then
										exitTo = 1

										break
									end

									local v870 = table.pack(v864())

									if not v870[1] then
										exitTo = 2

										break
									end

									v866 = v870[2]

									continue
								end

								local v871 = table.pack(v864())

								if v871[1] then
									v866 = v871[2]

									continue
								end

								break
							end

							if exitTo == 1 then
								break
							end

							if exitTo == 2 then
								local v872 = table.pack(v856())

								if not v872[1] then
									return false
								end

								v858 = v872[3]

								continue
							end

							local v873 = table.pack(v856())

							if not v873[1] then
								return false
							end

							v858 = v873[3]

							continue
						end
					end

					local v874 = table.pack(v856())

					if not v874[1] then
						return false
					end

					v858 = v874[3]
				end

				t31.boughtAt[v860] = true

				if t60.buyFrom(v858, tradeMap) then
					t31.bought += 1
				end

				return true
			end
		end

		return false
	end
end

t60.lore = function()
	local lore = t39.controller("lore")
	local v876 = v441()

	if not lore or not v876 then
		return false
	end

	for _, v in ipairs(t60.loreList()) do
		local v879 = v.kind .. tostring(v.campIndex)

		if not t31.loreDone[v879] and t60.reach(v.pos) then
			local note = v.view.note

			if v.kind == "note" and note and v385(lore.hasFound, lore, note.id) then
				t31.loreDone[v879] = true

				continue
			end

			t31.loreDone[v879] = true
			t60.note = v.kind == "page" and "Taking journal page" or "Reading camp note"
			t60.go(v.pos, 5)

			if v.kind == "page" then
				t39.fire("Lore", "TakePage", v.campIndex)
				pcall(lore.markTaken, lore, v.view.page.zoneIndex)
				t31.pages += 1
			else
				t39.fire("Lore", "ReadNote", v.campIndex)
				pcall(lore.unmark, lore, v.view.notice)
				t31.notes += 1
			end

			task.wait(0.5)

			return true
		end
	end

	return false
end
t60.pets = function()
	local litter = t39.controller("litter")
	local v882 = v441()

	if litter and v882 then
		if LocalPlayer:GetAttribute("isDead") ~= true then
			local rescuerOffer = litter.rescuerOffer

			if rescuerOffer and v385(rescuerOffer.isAtRescueLimit, rescuerOffer) and not v385(rescuerOffer.canOffer, rescuerOffer) then
				t60.petNote = "Rescue limit reached this run"

				return false
			end

			local UserId = LocalPlayer.UserId
			local t70 = {}

			for _, v in ipairs(t60.petList()) do
				if t60.reach(v.pos) then
					t70[v.campIndex] = t70[v.campIndex] or {}
					table.insert(t70[v.campIndex], v)
				end
			end

			for k, v in pairs(t70) do
				local litter2 = v[1].litter
				local v891 = false
				local v892

				for _, baby in ipairs(litter2.babies) do
					if baby.takenBy == UserId then
						v891 = true
					end
				end

				if not v891 and (not litter.pendingRescues or not litter.pendingRescues[k]) and (not litter.pendingTreats or not litter.pendingTreats[k]) then
					local heartsNeeded = litter2.heartsNeeded or 2

					for _, v2 in ipairs(v) do
						if v2.baby.tamedBy == UserId then
							v892 = v2

							if not (heartsNeeded <= (v2.baby.hearts or 0)) or t46.blocked("rescue" .. tostring(k)) then
								continue
							end

							t46.fail("rescue" .. tostring(k), 3, 120)
							t60.note = "Rescuing a baby " .. tostring(v2.species)
							t60.go(v2.pos, 5)
							pcall(litter.rescue, litter, k, v2.index)
							t31.pets += 1
							task.wait(1)

							return true
						end
					end

					local v898 = v892

					if not v898 then
						for _, v2 in ipairs(v) do
							if v2.baby.tamedBy == nil then
								v898 = v2

								break
							end
						end
					end

					if not v898 then
						continue
					end

					if t60.countItem("Fish") <= 0 then
						t60.petNote = "Need raw Fish to tame pets"

						return false
					end

					local v901 = tostring(k) .. ":" .. tostring(v898.index)

					if t46.blocked("pet" .. v901) then
						return false
					end

					if not (os.clock() - (t31.treatAt[v901] or 0) > 2) then
						continue
					end

					t31.treatAt[v901] = os.clock()
					t60.note = "Taming a baby " .. tostring(v898.species)
					t60.petNote = nil
					t60.go(v898.pos, 5)
					task.wait(0.2)

					local Fish = t60.countItem("Fish")

					pcall(litter.offerTreat, litter, k, v898.index)
					task.wait(1.4)
					t46.check("pet" .. v901, Fish, t60.countItem("Fish"), 3, 90)

					return true
				end
			end

			return false
		end
	end

	return false
end
t60.stay = function()
	if not t60.isNight() then
		return false
	end

	local campSafe = t39.controller("campSafe")

	if not campSafe or campSafe.insideCamp ~= nil or v466() or t46.blocked("stay") then
		return false
	end

	local t71 = {}

	for _, v in ipairs(t60.fireList()) do
		if (v.fuel or 0) > 0 then
			table.insert(t71, v)
		end
	end

	local v907, v908 = t60.nearest(t71)

	if v907 and v908 then
		if v908 <= 300 then
			t60.note = "Moving into camp for the night"
			t31.spot = nil
			v445(t47.ground(v907.pos + Vector3.new(7, 0, 0)) + Vector3.new(0, 3, 0))
			task.wait(0.6)

			if campSafe.insideCamp == nil then
				t46.fail("stay", 3, 30)
			else
				t46.ok("stay")
			end

			return true
		end
	end

	return false
end
t47.nightLimit = function(p227)
	if not t32.stayCamp or not t60.isNight() then
		return true
	end

	local v909 = v441()

	for _, v in ipairs(t60.fireList()) do
		if (v.fuel or 0) > 0 and v909 and (v.pos - v909.Position).Magnitude <= 400 then
			return (p227 - v.pos).Magnitude <= math.max((tonumber(v.fire.circleRadius) or 30) - 4, 12)
		end
	end

	return true
end
t60.active = function()
	return t32.autoFire or t32.autoCook or t32.autoBuy or t32.autoLore or t32.autoPets or t32.stayCamp
end
t60.esp = function()
	for i, v in ipairs(t60.fireList()) do
		local v914 = v.fuel and string.format(" %ds", math.floor(v.fuel)) or ""

		t58.set("camp", "f" .. i, v.pos + Vector3.new(0, 4, 0), string.format("Campfire%s [%dm]", v914, v709(v.pos)), Color3.fromRGB(255, 140, 50))
	end

	for i, v in ipairs(t60.boatList()) do
		t58.set("camp", "t" .. i, v.pos, string.format("Trader [%dm]", v709(v.pos)), Color3.fromRGB(255, 215, 80))
	end

	for i, v in ipairs(t60.stationList()) do
		t58.set("camp", "c" .. i, v.pos + Vector3.new(0, 3, 0), string.format("Cook Station [%dm]", v709(v.pos)), Color3.fromRGB(255, 170, 120))
	end

	for i, v in ipairs(t60.loreList()) do
		t58.set("camp", "l" .. i, v.pos, string.format("%s [%dm]", v.kind == "page" and "Journal Page" or "Camp Note", v709(v.pos)), Color3.fromRGB(200, 170, 255))
	end

	for i, v in ipairs(t60.petList()) do
		t58.set("camp", "p" .. i, v.pos + Vector3.new(0, 1.5, 0), string.format("Baby %s [%dm]", tostring(v.species), v709(v.pos)), Color3.fromRGB(255, 130, 200))
	end

	t58.sweep("camp")
end
t60.tpTo = function(p228, p229, p230)
	local v923 = t60.nearest(p228)

	if not v923 then
		v398("Camping", "No " .. p230 .. " loaded nearby.")

		return nil
	end

	t31.spot = nil
	t60.go(v923.pos, p229)
	t31.spot = nil

	return v923
end

local t72

t72 = {
	fittings = function()
		local RaftFittings = t39.shared("RaftFittings", "utils", "world", "RaftFittings")

		return RaftFittings and RaftFittings.RaftFittings
	end,
	staged = function()
		local StagedBuildState = t39.shared("StagedBuildState", "utils", "build", "StagedBuildState")

		return StagedBuildState and StagedBuildState.StagedBuildState
	end,
	condition = function()
		local RaftCondition = t39.shared("RaftCondition", "utils", "world", "RaftCondition")

		return RaftCondition and RaftCondition.RaftCondition
	end,
	partPos = function(p231)
		if p231:IsA("BasePart") then
			return p231.Position
		end

		if p231:IsA("Model") then
			return p231:GetPivot().Position
		end

		return nil
	end,
	burning = function(p232)
		local v928 = t72.staged()
		local Parent = p232.Parent
		local t73 = {}

		if not v928 or not Parent then
			return t73
		end

		local v931 = v385(v928.getOrderedPieces, Parent) or {}

		for _, v in ipairs(v931) do
			if type(v:GetAttribute("burningSince")) == "number" then
				local v934 = v385(v928.getBuildOrder, v)
				local v935 = t72.partPos(v)

				if v934 and v935 then
					table.insert(t73, {
						piece = v,
						order = v934,
						pos = v935
					})
				end
			end
		end

		return t73
	end,
	fireStep = function()
		if os.clock() - (t31.lastPutOut or 0) < 1.2 then
			return false
		end

		local v936 = v469()

		if not v936 then
			return false
		end

		local v937 = t72.burning(v936)

		if #v937 == 0 then
			return false
		end

		t31.lastPutOut = os.clock()
		t53.goTo(10)

		for _, v in ipairs(v937) do
			local v940 = v441()

			if v940 and (v940.Position - v.pos).Magnitude > 7 then
				v445(v.pos + Vector3.new(0, 3, 0))
				task.wait(0.15)
			end

			t39.fire("Raft", "PutOutFire", v936, v.order)
			t31.firesOut += 1
			task.wait(0.2)
		end

		return true
	end
}

do
	t72.kitStep = function()
		if os.clock() - (t31.lastKit or 0) < 20 or t46.blocked("kit") then
			return false
		end

		local v941 = v469()
		local v942 = t72.condition()

		if not v941 or not v942 or not v385(v942.needsRepair, v941) then
			return false
		end

		local v943 = t55.findTool(function(p233)
			return p233 == "RepairKit" and 1 or nil
		end)

		if not v943 then
			return false
		end

		t31.lastKit = os.clock()
		t53.goTo(10)

		local v944 = v458()

		v460(v943)
		task.wait(0.2)

		local RepairKit = t60.countItem("RepairKit")

		t39.fire("Raft", "UseRepairKit", v941)
		task.wait(1)

		if t46.check("kit", RepairKit, t60.countItem("RepairKit"), 2, 120) then
			t31.kits += 1
		end

		if v944 and v944 ~= v943 and v944.Parent then
			v462(v944)
		end

		return true
	end
end

do
	t72.fuel = function(p234)
		local attribute = p234:GetAttribute("engineFuelUntil")

		if type(attribute) == "number" then
			return math.max(attribute - workspace:GetServerTimeNow(), 0)
		end

		local attribute2 = p234:GetAttribute("engineStoredFuel")

		return type(attribute2) == "number" and attribute2 or 0
	end
end

t72.ride = function(p235)
	if v466() == p235 then
		return true
	end

	t47.saveSpot()
	v445(p235.CFrame * CFrame.new(0, p235.Size.Y / 2 + 3, 0))
	task.wait(0.5)

	return true
end
t72.engineStep = function()
	if os.clock() - (t31.lastEngine or 0) < 3 then
		return false
	end

	local v948 = v469()

	if not v948 or v948:GetAttribute("hasEngine") ~= true then
		return false
	end

	t45.init()

	if t45.state ~= nil then
		return false
	end

	local v949 = t72.fuel(v948)
	local v950 = v948:GetAttribute("engineOn") == true
	local Oil = t60.countItem("Oil")

	if Oil > 0 and v949 <= 240 and not t46.blocked("oil") then
		t31.lastEngine = os.clock()
		t72.ride(v948)
		t39.fire("Raft", "AddEngineOil", v948)
		task.wait(0.8)

		if t46.check("oil", Oil, t60.countItem("Oil"), 2, 60) then
			t31.oiled += 1
		end

		return true
	end

	if v950 or not (v949 > 0) or t46.blocked("engine") then
		return false
	end

	t31.lastEngine = os.clock()
	t72.ride(v948)
	t39.fire("Raft", "ToggleEngine", v948)
	task.wait(0.8)

	if v948:GetAttribute("engineOn") == true then
		t46.ok("engine")
	else
		t46.fail("engine", 2, 60)
	end

	return true
end
t72.partTools = function()
	local t74 = {}
	local v953 = t39.items()

	for _, v in ipairs(v448()) do
		local attribute = v:GetAttribute("itemId")
		local v957 = attribute and v953[attribute]

		if v957 and v957.raftPart then
			table.insert(t74, {
				tool = v,
				kind = v957.raftPart,
				id = attribute
			})
		end
	end

	return t74
end

do
	t72.slotFor = function(p236, p237)
		local v958 = t72.fittings()

		if not v958 then
			return nil
		end

		if p237 == "reinforcedHull" then
			if v385(v958.isReinforced, p236) then
				return nil
			end

			return 0
		end

		if p237 == "metalPlank" then
			local v959 = t72.staged()
			local ipairs_ = ipairs
			local v961 = v959 and v385(v959.getOrderedPieces, p236.Parent) or {}

			for _, v in ipairs_(v961) do
				local v964 = v385(v959.getBuildOrder, v)

				if v964 and v385(v958.canTakeMetal, v) then
					return v964
				end
			end

			return nil
		end

		local v965 = v385(v958.getGroupMask, p236, p237) or 0
		local v966 = v385(v958.getSlotCount, p237) or 0

		for _, v in ipairs({
			1,
			-1
		}) do
			for i = 0, v966 - 1 do
				if not v385(v958.hasBit, v965, i) and v385(v958.canUseSlot, p237, i, v) then
					return i
				end
			end
		end

		return nil
	end
end

do
	t72.upgradeStep = function()
		if os.clock() - (t31.lastAttach or 0) < 1.5 then
			return false
		end

		local v970 = v469()
		local v971 = t72.condition()

		if not v970 or v971 and v385(v971.isRideable, v970) == false then
			return false
		end

		for _, v in ipairs(t72.partTools()) do
			local v974 = t31.attachTries[v.tool] or 0

			if v974 < 3 then
				local v975 = t72.slotFor(v970, v.kind)

				if not v975 then
					continue
				end

				t31.lastAttach = os.clock()
				t31.attachTries[v.tool] = v974 + 1
				t53.goTo(8)
				v460(v.tool)
				task.wait(0.4)
				t39.fire("Raft", "AttachRaftPart", v970, v975)
				task.wait(1.2)

				if v.tool.Parent ~= v440() and v.tool.Parent ~= LocalPlayer:FindFirstChildOfClass("Backpack") then
					t31.upgrades += 1
				end

				return true
			end
		end

		return false
	end
end

t72.brewStep = function()
	if not v466() then
		return false
	end

	t45.init()

	if t45.state ~= nil then
		return false
	end

	local attribute = LocalPlayer:GetAttribute("brewUntil")

	if type(attribute) == "number" then
		if workspace:GetServerTimeNow() < attribute then
			return false
		end
	end

	if not (os.clock() - (t31.brewAt or -999) < 45) then
		if not t46.blocked("brew") then
			local v977 = t55.findTool(function(p238)
				return p238 == "FishermansBrew" and 1 or nil
			end)

			if not v977 then
				return false
			end

			t31.brewAt = os.clock()

			local FishermansBrew = t60.countItem("FishermansBrew")

			v460(v977)
			task.wait(0.2)
			t39.fire("Item", "UseHeldItem")
			task.wait(2.6)

			if t46.check("brew", FishermansBrew, t60.countItem("FishermansBrew"), 2, 120) then
				t31.brews += 1
			end

			return true
		end
	end

	return false
end
t72.escapeStep = function()
	local creatureMash = t39.controller("creatureMash")

	if not creatureMash or type(creatureMash.attackers) ~= "table" then
		return
	end

	for _, attacker in pairs(creatureMash.attackers) do
		if type(attacker) == "table" then
			if (attacker.left or 0) > 0 then
				if (attacker.endTime or 0) <= os.clock() and pcall(creatureMash.press, creatureMash, attacker) then
					t31.escapes += 1
				end
			end
		end
	end
end
t72.stormwalkerPos = function()
	local stormwalker = t39.controller("stormwalker")

	if not stormwalker or stormwalker.isGone then
		return nil
	end

	local v983 = v385(stormwalker.getPosition, stormwalker)

	return typeof(v983) == "Vector3" and v983 or nil
end

do
	t72.flareStep = function()
		if os.clock() - (t31.lastFlare or 0) < 10 then
			return false
		end

		local v984 = t72.stormwalkerPos()
		local v985 = v441()

		if not v984 or not v985 or (v984 - v985.Position).Magnitude > 90 then
			return false
		end

		local v986 = t55.findTool(function(p239)
			return p239 == "FlareGun" and 1 or nil
		end)

		if not v986 then
			return false
		end

		t31.lastFlare = os.clock()

		local v987 = v458()

		v460(v986)
		task.wait(0.2)

		local v988 = v441()

		if v988 then
			v988.CFrame = CFrame.lookAt(v988.Position, Vector3.new(v984.X, v988.Position.Y, v984.Z))
		end

		t39.fire("Item", "UseHeldItem")
		t31.flares += 1
		task.wait(1.2)

		if v987 and v987 ~= v986 and v987.Parent then
			v462(v987)
		end

		return true
	end
end

t72.beaconTarget = function(p240)
	local v989 = v441()
	local t75
	local v991
	local v992 = v385(p240.areStatuesLit, p240)
	local v993 = v992 and "BeaconBowl" or "BeaconStatue"

	for _, v in ipairs(CollectionService:GetTagged(v993)) do
		local attribute = v:GetAttribute("beaconTarget")
		local v997 = v:IsDescendantOf(workspace) and t72.partPos(v)
		local v998

		if v992 then
			local attribute2 = v:GetAttribute("count")
			local attribute3 = v:GetAttribute("needed")

			v998 = type(attribute2) == "number" and type(attribute3) == "number" and attribute3 > 0 and attribute2 < attribute3
		else
			v998 = v:GetAttribute("lit") ~= true
		end

		if type(attribute) == "number" and v997 and v998 and not t46.blocked("place" .. tostring(attribute)) then
			local Magnitude = v989 and (v997 - v989.Position).Magnitude or 0

			if not v991 or Magnitude < v991 then
				t75 = {
					inst = v,
					idx = attribute,
					pos = v997,
					bowl = v992
				}
				v991 = Magnitude
			end
		end
	end

	return t75
end

do
	t72.beaconEmbers = function()
		local t76 = {}

		for _, v in ipairs(CollectionService:GetTagged("BeaconEmber")) do
			local attribute = v:GetAttribute("emberId")
			local Humanoid = v.Parent and v.Parent:FindFirstChildOfClass("Humanoid")
			local v1007 = v:IsDescendantOf(workspace) and t72.partPos(v)

			if type(attribute) == "number" and not Humanoid and v1007 then
				table.insert(t76, {
					inst = v,
					id = attribute,
					pos = v1007
				})
			end
		end

		return t76
	end
end

t72.beaconStep = function()
	local beacon = t39.controller("beacon")

	if beacon then
		if v385(beacon.canHandleEmbers, beacon) then
			if beacon.carriedEmberId ~= nil then
				local v1009 = t72.beaconTarget(beacon)

				if not v1009 then
					return false
				end

				t72.beaconNote = v1009.bowl and "Placing ember in the bowl" or "Lighting a keeper statue"
				v445(t47.ground(v1009.pos + Vector3.new(v1009.bowl and 6 or 3, 0, 0)) + Vector3.new(0, 3, 0))
				task.wait(0.4)
				t39.fire("Beacon", "PlaceEmber", v1009.idx)
				task.wait(1)

				if beacon.carriedEmberId == nil then
					t31.beacon += 1
				else
					t46.fail("place" .. tostring(v1009.idx), 3, 20)
				end

				return true
			end

			local t77 = {}

			for _, v in ipairs(t72.beaconEmbers()) do
				if not t46.blocked("ember" .. tostring(v.id)) then
					table.insert(t77, v)
				end
			end

			local v1013 = t60.nearest(t77)

			if not v1013 then
				t72.beaconNote = "No free embers right now"

				return false
			end

			t72.beaconNote = "Picking up an ember"
			v445(t47.ground(v1013.pos + Vector3.new(2.5, 0, 0)) + Vector3.new(0, 3, 0))
			task.wait(0.3)
			t39.fire("Beacon", "StartPickUpEmber", v1013.id)

			local now = os.clock()

			while t31.alive and os.clock() - now < 5.15 do
				if not v1013.inst.Parent then
					return true
				end

				task.wait(0.1)
			end

			t39.fire("Beacon", "PickUpEmber", v1013.id)
			task.wait(0.8)

			if beacon.carriedEmberId == nil then
				t46.fail("ember" .. tostring(v1013.id), 2, 30)
			end

			return true
		end
	end

	return false
end

local t78

t78 = {
	posOf = function(p241)
		if typeof(p241) == "Instance" then
			if p241:IsA("BasePart") then
				return p241.Position
			end

			if p241:IsA("Model") then
				return p241:GetPivot().Position
			end
		end

		return nil
	end,
	scenes = function()
		local scene = t39.controller("scene")
		local t79 = {}
		local states = scene and type(scene.states) == "table" and scene.states or {}

		for k, state in pairs(states) do
			if type(state) == "table" then
				local v1021 = v385(scene.getVisual, scene, k)
				local v1022 = v1021 and t78.posOf(v385(v1021.getHead, v1021))

				if v1022 then
					table.insert(t79, {
						id = k,
						kind = state[2],
						status = state[3],
						heard = state[6],
						pos = v1022
					})
				end
			end
		end

		return t79
	end,
	passengers = function()
		local passenger = t39.controller("passenger")
		local t80 = {}
		local figures = passenger and type(passenger.figures) == "table" and passenger.figures or {}

		for k, figure in pairs(figures) do
			local state = type(figure) == "table" and figure.state

			if type(state) == "table" and state[3] == "water" then
				local plank = figure.plank and t78.posOf(figure.plank.model)
				local v1030 = v469()
				local Position = plank or v1030 and v1030.Position

				if Position then
					table.insert(t80, {
						id = state[1] or k,
						pos = Position
					})
				end
			end
		end

		return t80
	end,
	accept = function()
		local dialogue = t39.controller("dialogue")
		local current = dialogue and dialogue.current
		local view = current and current.view

		if type(view) ~= "table" or type(view.replies) ~= "table" then
			return false
		end

		for i, reply in ipairs(view.replies) do
			if type(reply) ~= "table" or reply.action ~= "accept" then
				continue
			end

			pcall(dialogue.pickReply, dialogue, i - 1)

			return true
		end

		return false
	end,
	step = function()
		if t78.accept() then
			task.wait(0.5)

			return true
		end

		local scene = t39.controller("scene")
		local v1038 = v441()

		if not scene or not v1038 then
			return false
		end

		for _, v in ipairs(t78.scenes()) do
			if t60.reach(v.pos) then
				if v.status == "waiting" then
					if os.clock() - (t31.folkTalked[v.id] or 0) > 25 and not t46.blocked("talk" .. tostring(v.id)) then
						t46.fail("talk" .. tostring(v.id), 3, 180)
						t31.folkTalked[v.id] = os.clock()
						t78.note = "Talking to " .. (v.kind == "fishing" and "a fisherman" or "a stranded traveler")
						t60.go(v.pos, 6)
						pcall(scene.talk, scene, v.id)

						local now = os.clock()

						while os.clock() - now < 3 and not t78.accept() do
							task.wait(0.2)
						end

						t31.folkTalks += 1
						task.wait(0.6)

						return true
					end
				end

				local v1042 = "give" .. tostring(v.id)

				if v.kind ~= "fishing" or v.status ~= "open" or not (t60.countItem("Fish") > 0) then
					continue
				end

				if not (os.clock() - (t31.lastGiveFish or 0) > 1.2) or t46.blocked(v1042) then
					continue
				end

				t31.lastGiveFish = os.clock()
				t78.note = "Giving fish to a fisherman"
				t60.go(v.pos, 6)

				local Fish = t60.countItem("Fish")

				t39.fire("Scene", "GiveFish", v.id)
				task.wait(0.8)

				if t46.check(v1042, Fish, t60.countItem("Fish"), 2, 120) then
					t31.fishGiven += 1
				end

				return true
			end
		end

		for _, v in ipairs(t78.passengers()) do
			if t60.reach(v.pos) then
				if not (os.clock() - (t31.pullAt[v.id] or 0) > 3) or t46.blocked("pull" .. tostring(v.id)) then
					continue
				end

				t31.pullAt[v.id] = os.clock()
				t46.fail("pull" .. tostring(v.id), 3, 120)
				t78.note = "Pulling a passenger aboard"
				t60.go(v.pos, 6)
				t39.fire("Scene", "PullAboard", v.id)
				t31.pulled += 1
				task.wait(0.6)

				return true
			end
		end

		return false
	end
}

do
	local function borrowRod()
		if os.clock() - (t31.lastBorrow or 0) < 6 then
			return false
		end

		local v1047 = v441()

		for _, v in ipairs(t78.scenes()) do
			if v.kind ~= "fishing" or v.status ~= "open" or not v1047 or not t60.reach(v.pos) then
				continue
			end

			t31.lastBorrow = os.clock()
			t60.go(v.pos, 6)
			t39.fire("Scene", "BorrowRod", v.id)
			task.wait(0.8)

			return true
		end

		return false
	end

	t78.borrowRod = borrowRod
end

t52.borrow = t78.borrowRod

do
	t78.sparkParts = function()
		local t81 = {}

		for _, v in ipairs(CollectionService:GetTagged("DroppedItem")) do
			if v:IsA("BasePart") and v:IsDescendantOf(workspace) and v:GetAttribute("itemId") == "Spark" then
				table.insert(t81, {
					part = v,
					pos = v.Position
				})
			end
		end

		return t81
	end
end

do
	t78.collectSparks = function()
		local v1053 = v441()

		for _, v in ipairs(t78.sparkParts()) do
			local v1056 = t31.picked[v.part]

			if v1053 and (not v1056 or os.clock() - v1056 > 4) and t60.reach(v.pos) then
				t31.picked[v.part] = os.clock()
				t47.saveSpot()
				v445(v.pos + Vector3.new(0, 3, 0))
				task.wait(0.25)

				if t39.fire("Item", "PickUpItem", v.part) then
					t31.sparks += 1
				end

				task.wait(0.3)

				return true
			end
		end

		return false
	end
end

t78.useSpark = function()
	if os.clock() - (t31.lastSpark or 0) < 6 then
		return false
	end

	local spark = t39.controller("spark")
	local v1058 = spark and v385(spark.getLostFriends, spark)

	if type(v1058) ~= "table" or #v1058 == 0 then
		return false
	end

	local v1059 = t55.findTool(function(p242)
		return p242 == "Spark" and 1 or nil
	end)

	if not v1059 then
		return false
	end

	t31.lastSpark = os.clock()
	pcall(spark.pick, spark, v1058[1])
	task.wait(0.2)

	local v1060 = v458()

	v460(v1059)
	task.wait(0.2)
	t39.fire("Item", "UseHeldItem")
	t31.sparksUsed += 1
	task.wait(3)

	if v1060 and v1060 ~= v1059 and v1060.Parent then
		v462(v1060)
	end

	return true
end
t78.esp = function()
	for i, v in ipairs(t78.scenes()) do
		if v.status ~= "gone" and v.status ~= "done" then
			local v1063 = v.kind == "fishing" and "Fisherman" or "Stranded Traveler"
			local v1064 = v.status == "waiting" and " (talk)" or v.status == "open" and v.kind == "fishing" and " (wants fish)" or ""

			t58.set("folk", "s" .. i, v.pos + Vector3.new(0, 1.5, 0), string.format("%s%s [%dm]", v1063, v1064, v709(v.pos)), Color3.fromRGB(120, 230, 255))
		end
	end

	for i, v in ipairs(t78.passengers()) do
		t58.set("folk", "p" .. i, v.pos + Vector3.new(0, 2, 0), string.format("Passenger In Water [%dm]", v709(v.pos)), Color3.fromRGB(90, 200, 255))
	end

	for i, v in ipairs(t78.sparkParts()) do
		t58.set("folk", "k" .. i, v.pos, string.format("Spark [%dm]", v709(v.pos)), Color3.fromRGB(255, 255, 140))
	end

	t58.sweep("folk")
end

local t82

t82 = {
	chestList = function()
		local t83 = {}
		local bearChest = t39.controller("bearChest")
		local chests = bearChest and type(bearChest.chests) == "table" and bearChest.chests or {}

		for _, chest in pairs(chests) do
			local v1075 = v472(chest)

			if v1075 then
				table.insert(t83, {
					pos = v1075,
					label = "Bear Chest"
				})
			end
		end

		local passBy = t39.controller("passBy")
		local v1077 = passBy and v385(passBy.getLoaded, passBy)
		local v1078 = type(v1077) == "table" and v1077 or {}

		for _, v in pairs(v1078) do
			local value = type(v) == "table" and (v.value or v)
			local spot = type(value) == "table" and value.spot
			local id = spot and spot.id

			if id and (not passBy.claimedIds or not passBy.claimedIds[id]) then
				local v1084 = v472(value)

				if v1084 then
					table.insert(t83, {
						pos = v1084,
						label = "Chest"
					})
				end
			end
		end

		return t83
	end,
	emberList = function()
		local t84 = {}
		local ember = t39.controller("ember")
		local loader = ember and ember.loader
		local v1088 = loader and v385(loader.getLoaded, loader) or {}

		for _, v in pairs(v1088) do
			local value = type(v) == "table" and v.value
			local visual = value and value.visual
			local v1093 = visual and v385(visual.getPosition, visual)

			if typeof(v1093) == "Vector3" then
				table.insert(t84, {
					pos = v1093
				})
			end
		end

		return t84
	end,
	esp = function()
		if t32.espChests then
			for i, v in ipairs(t82.chestList()) do
				t58.set("world", "c" .. i, v.pos + Vector3.new(0, 2, 0), string.format("%s [%dm]", v.label, v709(v.pos)), Color3.fromRGB(255, 200, 60))
			end
		end

		if t32.espEmbers then
			local v1096 = v441()
			local v1097 = t82.emberList()

			if v1096 then
				table.sort(v1097, function(p243, p244)
					return (p243.pos - v1096.Position).Magnitude < (p244.pos - v1096.Position).Magnitude
				end)
			end

			for i, v in ipairs(v1097) do
				if not (i > 40) then
					t58.set("world", "e" .. i, v.pos, string.format("Ember [%dm]", v709(v.pos)), Color3.fromRGB(255, 120, 40))

					continue
				end

				break
			end
		end

		if t32.espRaft then
			local v1100 = v469()

			if v1100 then
				t58.set("world", "raft", v1100.Position + Vector3.new(0, 4, 0), string.format("Your Raft [%dm]", v709(v1100.Position)), Color3.fromRGB(120, 255, 140))
			end
		end

		if t32.espStorm then
			local v1101 = t72.stormwalkerPos()

			if v1101 then
				t58.set("world", "storm", v1101 + Vector3.new(0, 10, 0), string.format("STORMWALKER [%dm]", v709(v1101)), Color3.fromRGB(255, 60, 60))
			end
		end

		t58.sweep("world")
	end
}

do
	t82.espOn = function()
		return t32.espChests or t32.espEmbers or t32.espRaft or t32.espStorm
	end
end

do
	t82.refreshEsp = function()
		if t82.espOn() then
			v392("WorldEsp", 0.5, t82.esp)
		else
			v397("WorldEsp")
			t58.clear("world")
		end
	end
end

t82.alert = function(p245, p246, p247)
	if t31.alerted[p245] then
		return
	end

	t31.alerted[p245] = true
	NX.notify(p246, p247, 6, true)
end
t82.alerts = function()
	if t32.alertTrader then
		for _, v in ipairs(t60.boatList()) do
			t82.alert("t" .. tostring(v.campIndex), "Trader Ahead", string.format("A trader is at a camp %dm away.", v709(v.pos)))
		end
	end

	if t32.alertPets then
		for _, v in ipairs(t60.petList()) do
			t82.alert("p" .. tostring(v.campIndex), "Baby Pets", string.format("Baby %s to rescue at a camp %dm away.", tostring(v.species), v709(v.pos)))
		end
	end

	if t32.alertFolk then
		for _, v in ipairs(t78.scenes()) do
			if v.status == "waiting" then
				t82.alert("f" .. tostring(v.id), "River Folk", string.format("%s needs help %dm away.", v.kind == "fishing" and "A fisherman" or "A stranded traveler", v709(v.pos)))
			end
		end

		for _, v in ipairs(t78.passengers()) do
			t82.alert("w" .. tostring(v.id), "Passenger", string.format("A passenger is in the water %dm away.", v709(v.pos)))
		end
	end

	if t32.alertSparks then
		for _, v in ipairs(t78.sparkParts()) do
			t82.alert(v.part, "Spark", string.format("A spark is lying %dm away.", v709(v.pos)))
		end
	end

	if t32.alertStorm then
		local v1112 = t72.stormwalkerPos()
		local v1113 = v441()

		if v1112 and v1113 and (v1112 - v1113.Position).Magnitude <= 150 then
			if os.clock() - (t31.stormAlertAt or 0) > 25 then
				t31.stormAlertAt = os.clock()
				NX.notify("Stormwalker", string.format("The Stormwalker is %dm away!", v709(v1112)), 6, true)
			end
		end
	end
end

do
	t82.alertsOn = function()
		return t32.alertTrader or t32.alertPets or t32.alertFolk or t32.alertSparks or t32.alertStorm
	end
end

do
	t82.refreshAlerts = function()
		if t82.alertsOn() then
			v392("Alerts", 1, t82.alerts)
		else
			v397("Alerts")
		end
	end
end

t82.claimPets = function()
	local petFrame = t39.controller("petFrame")

	if not petFrame then
		return nil
	end

	local dataController = petFrame.dataController
	local v1116 = dataController and v385(dataController.getDataIfLoaded, dataController)

	if type(v1116) == "table" then
		pcall(petFrame.render, petFrame, v1116)
	end

	local n8 = 0
	local entries = type(petFrame.entries) == "table" and petFrame.entries or {}

	for _, entry in ipairs(entries) do
		if type(entry) == "table" and entry.uid and entry.claim ~= nil then
			for i = 1, 15 do
				local Pet, v1123 = t39.invoke("Pet", "claimPetLevel", entry.uid)

				if type(type(Pet) == "table" and Pet or v1123) ~= "table" then
					break
				end

				n8 += 1
				task.wait(0.2)
			end
		end
	end

	return n8
end

local t85

t85 = {
	KINDS = {
		"Bandits",
		"Bears",
		"Alligators",
		"Snakes"
	},
	list = function()
		local t86 = {}
		local alligator = t39.controller("alligator")
		local alligators = alligator and type(alligator.alligators) == "table" and alligator.alligators or {}

		for k, alligator2 in pairs(alligators) do
			if type(alligator2) == "table" and not alligator2.isDead and typeof(alligator2.shownPose) == "CFrame" then
				table.insert(t86, {
					kind = "Alligators",
					key = "a" .. tostring(k),
					pos = alligator2.shownPose.Position
				})
			end
		end

		local snake = t39.controller("snake")
		local snakes = snake and type(snake.snakes) == "table" and snake.snakes or {}

		for k, snake2 in pairs(snakes) do
			if type(snake2) == "table" and typeof(snake2.shownCFrame) == "CFrame" then
				table.insert(t86, {
					kind = "Snakes",
					key = "s" .. tostring(k),
					pos = snake2.shownCFrame.Position
				})
			end
		end

		local bear = t39.controller("bear")
		local bears = bear and type(bear.bears) == "table" and bear.bears or {}

		for k, bear2 in pairs(bears) do
			if type(bear2) == "table" and typeof(bear2.shownPosition) == "Vector3" then
				table.insert(t86, {
					kind = "Bears",
					key = "b" .. tostring(k),
					pos = bear2.shownPosition
				})
			end
		end

		local bandit = t39.controller("bandit")

		if bandit then
			local function v1139(p248, p249)
				if typeof(p249) == "Vector3" then
					table.insert(t86, {
						kind = "Bandits",
						key = "d" .. tostring(p248),
						pos = p249
					})
				end
			end

			if bandit.deck then
				pcall(bandit.deck.forEachTarget, bandit.deck, v1139)
			end

			if bandit.fleet then
				pcall(bandit.fleet.forEachTarget, bandit.fleet, v1139)
			end
		end

		return t86
	end,
	wanted = function(p250)
		local huntPick = t32.huntPick or {}

		if next(huntPick) == nil then
			return p250 == "Bandits" or p250 == "Bears"
		end

		return huntPick[p250] == true
	end,
	swing = function()
		local v1141 = v441()
		local v1142 = t41.weapon()
		local v1143 = t39.strikes()
		local v1144 = v1142 and v1143 and v1143.STRIKE_STATS[v1142]

		if not v1141 or not v1144 or not v1144.hurtsCreatures or not t41.ready(v1142) then
			return false
		end

		local Position = v1141.Position

		for i = 0, 7 do
			local v1147 = i / 8 * math.pi * 2
			local t87 = {
				Position = Position,
				CFrame = CFrame.lookAt(Position, Position + Vector3.new(math.cos(v1147), 0, math.sin(v1147)))
			}

			for _, v in ipairs(t34) do
				local v1151 = t39.controller(v.id)

				if v1151 and v385(v1151.strikeInFront, v1151, t87, v1142) then
					t31.lastStrike = os.clock()
					t31.hits += 1

					return true
				end
			end
		end

		return false
	end,
	step = function()
		local v1152 = v441()

		if not v1152 then
			return false
		end

		local v1153
		local v1154

		for _, v in ipairs(t85.list()) do
			if t85.wanted(v.kind) and t47.inRange(v.pos) and not t46.blocked(v.key) then
				local Magnitude = (v.pos - v1152.Position).Magnitude

				if not v1154 or Magnitude < v1154 then
					v1153 = v
					v1154 = Magnitude
				end
			end
		end

		if not v1153 then
			t85.note = "No targets in range"

			return false
		end

		if not t41.equipAxe(false) then
			t85.note = "Need an Axe to hunt"

			return false
		end

		t31.huntTime[v1153.key] = t31.huntTime[v1153.key] or os.clock()

		if os.clock() - t31.huntTime[v1153.key] > 30 then
			t31.huntTime[v1153.key] = nil
			t31.blocked[v1153.key] = os.clock() + 90

			return false
		end

		t85.note = "Hunting " .. v1153.kind:sub(1, -2)
		t47.saveSpot()

		if v1154 > 3.5 then
			local v1158 = v399(v1152.Position - v1153.pos)
			local v1159 = v1153.pos + (v1158.Magnitude > 0.1 and v1158.Unit or Vector3.new(1, 0, 0)) * 2.5 + Vector3.new(0, 2.5, 0)

			v445(CFrame.lookAt(v1159, Vector3.new(v1153.pos.X, v1159.Y, v1153.pos.Z)))
			task.wait(0.08)
		end

		t85.swing()

		return true
	end,
	waterStep = function()
		local swim = t39.controller("swim")

		if not swim or not swim.isSwimming then
			return false
		end

		if os.clock() - (t31.lastWaterTp or 0) < 1.5 then
			return false
		end

		t31.lastWaterTp = os.clock()

		if t31.spot then
			t47.goBack()
			task.wait(0.3)

			return true
		end

		local v1161 = v469()

		if not v1161 then
			return false
		end

		v445(v1161.CFrame * CFrame.new(0, v1161.Size.Y / 2 + 3, 0))
		t31.saves += 1
		task.wait(0.3)

		return true
	end,
	freeReviveStep = function()
		if LocalPlayer:GetAttribute("isDead") == true then
			if not (os.clock() - (t31.freeReviveAt or -999) < 5) then
				local FreeRevive = t39.shared("FreeRevive", "constants", "player", "FreeRevive")
				local FREE_REVIVE_READY_ATTRIBUTE = FreeRevive and FreeRevive.FREE_REVIVE_READY_ATTRIBUTE

				if FREE_REVIVE_READY_ATTRIBUTE and LocalPlayer:GetAttribute(FREE_REVIVE_READY_ATTRIBUTE) ~= true then
					return
				end

				t31.freeReviveAt = os.clock()
				t39.fire("FreeRevive", "UseFreeRevive")

				return
			end
		end
	end
}

do
	t85.homeStep = function()
		if v466() then
			return false
		end

		if t32.stayCamp and t60.isNight() then
			return false
		end

		local v1164 = v469()
		local v1165 = v441()

		if not v1164 or not v1165 or (v1164.Position - v1165.Position).Magnitude <= 12 then
			return false
		end

		if os.clock() - (t31.homeAt or 0) < 2 then
			return false
		end

		t31.homeAt = os.clock()
		t31.spot = nil
		v445(t53.paddleSpot(v1164))
		task.wait(0.3)

		return true
	end
end

t85.inLobby = function()
	return t39.controller("petFrame") ~= nil
end
t85.lobbyData = function()
	local petFrame = t39.controller("petFrame")
	local dataController = petFrame

	dataController = dataController and petFrame.dataController

	local v1168 = dataController and v385(dataController.getDataIfLoaded, dataController)

	return type(v1168) == "table" and v1168 or nil
end
t85.classes = function()
	local Classes = t39.shared("Classes", "constants", "classes", "Classes")
	local CLASS_ORDER = Classes and Classes.CLASS_ORDER or {
		"lumberjack",
		"cook",
		"medic"
	}

	return CLASS_ORDER, Classes and Classes.CLASSES or {}
end

do
	t85.owns = function(p251, p252)
		local Classes = p251 and p251.Classes

		if type(Classes) ~= "table" then
			return false
		end

		if Classes[p252] == nil then
			return table.find(Classes, p252) ~= nil
		end

		return true
	end
end

t85.lobbyStep = function()
	if not t85.inLobby() then
		return
	end

	local v1172, v1173 = t85.classes()

	if t32.autoBuyClass then
		if os.clock() - (t31.buyClassAt or -999) > 10 then
			t31.buyClassAt = os.clock()

			local v1174 = t85.lobbyData()

			for _, v in ipairs(v1172) do
				local price = v1173[v] and v1173[v].price or math.huge

				if v1174 and not t85.owns(v1174, v) then
					if price <= (tonumber(v1174.Gold) or 0) then
						t39.invoke("Class", "buyClass", v)
						task.wait(0.5)
						v1174 = t85.lobbyData()
					end
				end
			end
		end
	end

	if t32.autoEquipClass and t32.classPick then
		if os.clock() - (t31.equipClassAt or -999) > 5 then
			t31.equipClassAt = os.clock()

			local v1178 = t85.lobbyData()

			if v1178 and v1178.EquippedClass ~= t32.classPick and t85.owns(v1178, t32.classPick) then
				t39.invoke("Class", "equipClass", t32.classPick)
			end
		end
	end

	if t32.autoStars then
		if os.clock() - (t31.starsAt or -999) > 20 then
			t31.starsAt = os.clock()

			for _, v in ipairs(v1172) do
				t39.invoke("Class", "collectStar", v)
			end
		end
	end

	if t32.autoLobbyRewards then
		if os.clock() - (t31.lobbyClaimAt or -999) > 60 then
			t31.lobbyClaimAt = os.clock()
			t39.fire("Badge", "ClaimBadges")

			for i = 0, 6 do
				t39.fire("Lore", "ClaimLore", i)
				task.wait(0.15)
			end

			t39.fire("FreeRevive", "ClaimFreeRevive")

			local Classes = t39.shared("Classes", "constants", "classes", "Classes")
			local ipairs_ = ipairs
			local CLASS_ORDER = Classes and Classes.CLASS_ORDER or {
				"lumberjack",
				"cook",
				"medic"
			}

			for _, v in ipairs_(CLASS_ORDER) do
				t39.invoke("Class", "collectStar", v)
			end

			pcall(t82.claimPets)
		end
	end

	if t32.autoPlayNow then
		if os.clock() - (t31.playNowAt or -999) > 8 then
			t31.playNowAt = os.clock()
			t39.fire("Party", "PlayNow")
		end
	end
end
t85.refreshLobby = function()
	if t32.autoLobbyRewards then
		v392("Lobby", 2, t85.lobbyStep)

		return
	elseif t32.autoPlayNow or t32.autoBuyClass or t32.autoEquipClass or t32.autoStars then
		v392("Lobby", 2, t85.lobbyStep)
	else
		v397("Lobby")
	end
end

local t88 = {
	noop = function()
	end,
	THROW_KEYS = {
		"predictThrow",
		"predictKnockout",
		"pushOff",
		"predictRagdoll"
	},
	flying = function()
		local Fly = v365.Toggles and v365.Toggles.Fly

		return Fly ~= nil and Fly.Value == true
	end,
	selfKnocked = function()
		local attribute = LocalPlayer:GetAttribute("knockedUntil")

		return type(attribute) == "number" and attribute > workspace:GetServerTimeNow(), attribute
	end,
	hpPct = function()
		local v1190 = v443()

		if v1190 and not (v1190.MaxHealth <= 0) then
			return v1190.Health / v1190.MaxHealth * 100
		end

		return 100
	end,
	hungerPct = function()
		local v1191 = tonumber(LocalPlayer:GetAttribute("hunger"))
		local v1192 = tonumber(LocalPlayer:GetAttribute("maxHunger")) or 100

		if v1191 then
			return v1191 / math.max(v1192, 1) * 100, v1191, v1192
		end

		return nil
	end,
	foods = function()
		local t89 = {}
		local n9 = 0
		local v1195 = t39.items()

		for _, v in ipairs(v448()) do
			local attribute = v:GetAttribute("itemId")
			local v1199 = attribute and v1195[attribute]
			local hungerRestored = v1199 and v1199.food and v1199.food.hungerRestored

			if hungerRestored then
				table.insert(t89, {
					tool = v,
					id = attribute,
					restore = hungerRestored
				})
				n9 += hungerRestored
			end
		end

		return t89, n9
	end
}

t88.pickFood = function()
	local v1201, v1202, v1203 = t88.hungerPct()
	local v1204 = (v1203 or 100) - (v1202 or 0)
	local v1205
	local v1206

	for _, v in ipairs(t88.foods()) do
		local v1209

		if v.restore <= v1204 then
			v1209 = 1000 + v.restore
		else
			v1209 = 500 - v.restore
		end

		if t32.saveRawFish and v.id == "Fish" then
			if (v1201 or 0) > 20 then
				v1209 -= 900
			end
		end

		if not v1206 or v1206 < v1209 then
			v1205 = v
			v1206 = v1209
		end
	end

	return v1205 and v1205.tool
end
t88.applyThrow = function(p253)
	local raftThrow = t39.controller("raftThrow")

	if raftThrow then
		for _, throwKey in ipairs(t88.THROW_KEYS) do
			if p253 then
				raftThrow[throwKey] = t88.noop
			elseif raftThrow[throwKey] == t88.noop then
				raftThrow[throwKey] = nil
			end
		end
	end

	local rockfall = t39.controller("rockfall")

	if rockfall then
		if p253 then
			rockfall.flingLocalPlayer = t88.noop
		elseif rockfall.flingLocalPlayer == t88.noop then
			rockfall.flingLocalPlayer = nil
		end
	end
end

do
	t88.throwStep = function()
		t88.applyThrow(true)

		local v1214 = v443()

		if v1214 and v1214.Health > 1 and v1214.PlatformStand and not t32.fly and not t88.selfKnocked() and LocalPlayer:GetAttribute("isDead") ~= true and LocalPlayer:GetAttribute("isThrown") ~= true then
			v1214.PlatformStand = false
			v1214.AutoRotate = true
			pcall(v1214.SetStateEnabled, v1214, Enum.HumanoidStateType.GettingUp, true)
			pcall(v1214.ChangeState, v1214, Enum.HumanoidStateType.GettingUp)
			t31.throwsBlocked += 1
		end
	end
end

t88.crewStep = function()
	if t88.selfKnocked() then
		if not (os.clock() - (t31.crewTpAt or 0) < 3) then
			local v1215 = v441()

			if not v1215 then
				return
			end

			local serverTimeNow = workspace:GetServerTimeNow()
			local v1217
			local v1218

			for _, player in ipairs(Players:GetPlayers()) do
				if player ~= LocalPlayer and player:GetAttribute("isDead") ~= true then
					local attribute = player:GetAttribute("knockedUntil")
					local HumanoidRootPart = player.Character and player.Character:FindFirstChild("HumanoidRootPart")

					if HumanoidRootPart and (type(attribute) ~= "number" or not (serverTimeNow < attribute)) then
						local Magnitude = (HumanoidRootPart.Position - v1215.Position).Magnitude

						if Magnitude > 6 and (not v1218 or Magnitude < v1218) then
							v1217 = HumanoidRootPart
							v1218 = Magnitude
						end
					end
				end
			end

			if v1217 then
				t31.crewTpAt = os.clock()
				v445(v1217.Position + Vector3.new(2.5, 1, 0))
			end

			return
		end
	end
end
t88.retreatStep = function()
	if (t32.retreatAt or 35) <= t88.hpPct() then
		return false
	end

	local v1224 = v469()

	if not v1224 then
		return false
	end

	if t32.stayCamp and t60.isNight() then
		return false
	end

	if v466() == v1224 then
		return false
	end

	if os.clock() - (t31.retreatAt or 0) < 2 then
		return false
	end

	t31.retreatAt = os.clock()
	t31.spot = nil
	v445(v1224.CFrame * CFrame.new(0, v1224.Size.Y / 2 + 3, 0))
	t31.retreats += 1
	task.wait(0.3)

	return true
end
t88.RISKY = {
	hunt = true,
	wood = true,
	chests = true,
	items = true,
	embers = true,
	sparks = true,
	folk = true,
	pets = true,
	lore = true
}
t88.lowHealth = function()
	local autoRetreat = t32.autoRetreat

	if autoRetreat then
		autoRetreat = t88.hpPct() < (t32.retreatAt or 35)
	end

	return autoRetreat
end
t88.MAX_KEYS = {
	"AutoEat",
	"AutoHeal",
	"AntiThrow",
	"KnockCrew",
	"AutoRetreat",
	"AutoWater",
	"NeverLeftBehind",
	"AutoEscape",
	"AutoFreeRevive",
	"AutoFlare"
}
t88.setMax = function(p254)
	for _, maxKey in ipairs(t88.MAX_KEYS) do
		local v1228 = v365.Toggles[maxKey]

		if v1228 then
			pcall(v1228.SetValue, v1228, p254)
		end
	end
end

do
	t88.status = function()
		local v1229, v1230 = t88.selfKnocked()

		if LocalPlayer:GetAttribute("isDead") == true then
			return "Dead"
		end

		if v1229 then
			return "Knocked (bleeds out in " .. tostring(math.max(math.floor(v1230 - workspace:GetServerTimeNow()), 0)) .. "s)"
		end

		if LocalPlayer:GetAttribute("isThrown") == true then
			return "Thrown"
		end

		local swim = t39.controller("swim")

		if swim and swim.isSwimming then
			return "Swimming"
		end

		return "OK"
	end
end

t55.pickFood = t88.pickFood

do
	local t90 = {
		"upgrade",
		"autoUpgrade",
		t72.upgradeStep
	}
	local t91 = {
		"lore",
		"autoLore",
		t60.lore
	}
	local t92 = {
		"pets",
		"autoPets",
		t60.pets
	}
	local t93 = {
		"cook",
		"autoCook",
		t60.cook
	}
	local t94 = {
		"trader",
		"autoBuy",
		t60.buy
	}
	local t95 = {
		"folk",
		"autoFolk",
		t78.step
	}
	local t96 = {
		"chests",
		"farmChests",
		t47.chests
	}
	local t97 = {
		"sparks",
		"autoSparks",
		t78.collectSparks
	}
	local t98 = {
		"items",
		"farmItems",
		t47.items
	}
	local t99 = {
		"embers",
		"farmEmbers",
		t47.embers
	}
	local t100 = {
		"hunt",
		"autoHunt",
		t85.step
	}
	local t101 = {
		"wood",
		"farmWood",
		t47.trees
	}
	local t102 = {
		"stay",
		"stayCamp",
		t60.stay
	}
	local t103 = {
		"brew",
		"autoBrew",
		t72.brewStep,
		true
	}
	local t104 = {
		"paddle",
		"autoPaddle",
		t53.paddleStep,
		true
	}
	local t105 = {
		"fish",
		"autoFish",
		t52.step,
		true
	}
	local t106 = {
		"home",
		"autoHome",
		t85.homeStep
	}
	local t107

	t107 = {
		LABELS = {
			revive = "Reviving crew",
			retreat = "Retreating to raft (low health)",
			water = "Climbing back on the raft",
			hunt = "Hunting creatures",
			sparkuse = "Bringing back lost crew",
			folk = "Helping river folk",
			sparks = "Collecting sparks",
			flare = "Firing flare at Stormwalker",
			beacon = "Lighting the beacon",
			putout = "Putting out raft fire",
			kit = "Using repair kit",
			engine = "Running the engine",
			upgrade = "Installing raft upgrade",
			brew = "Drinking brew",
			heal = "Bandaging",
			eat = "Eating",
			campfire = "Feeding campfire",
			deposit = "Depositing wood",
			lore = "Collecting lore",
			pets = "Taming pets",
			cook = "Cooking",
			trader = "Buying from trader",
			chests = "Opening chests",
			items = "Picking up items",
			embers = "Collecting embers",
			wood = "Chopping trees",
			leftovers = "Depositing leftover wood",
			stay = "Staying in camp",
			paddle = "Paddling",
			fish = "Fishing",
			home = "Going back to raft"
		},
		JOBS = {
			{
				"revive",
				"autoRevive",
				t55.reviveStep
			},
			{
				"water",
				"autoWater",
				t85.waterStep
			},
			{
				"sparkuse",
				"autoUseSpark",
				t78.useSpark
			},
			{
				"flare",
				"autoFlare",
				t72.flareStep
			},
			{
				"heal",
				"autoHeal",
				t55.healStep
			},
			{
				"retreat",
				"autoRetreat",
				t88.retreatStep
			},
			{
				"eat",
				"autoEat",
				t55.eatStep
			},
			{
				"beacon",
				"autoBeacon",
				t72.beaconStep
			},
			{
				"putout",
				"autoPutOut",
				t72.fireStep
			},
			{
				"kit",
				"autoKit",
				t72.kitStep
			},
			{
				"engine",
				"autoEngine",
				t72.engineStep
			},
			{
				"campfire",
				"autoFire",
				t60.feed
			},
			{
				"deposit",
				"autoDeposit",
				function()
					return t53.depositStep(false)
				end
			},
			t90,
			t91,
			t92,
			t93,
			t94,
			t95,
			t96,
			t97,
			t98,
			t99,
			t100,
			t101,
			{
				"leftovers",
				"autoDeposit",
				function()
					return t53.depositStep(true)
				end
			},
			t102,
			t103,
			t104,
			t105,
			t106
		},
		any = function()
			if t32.neverLeftBehind then
				return true
			end

			for _, job in ipairs(t107.JOBS) do
				if t32[job[2]] then
					return true
				end
			end

			return false
		end
	}
	t107.status = function()
		if not t107.any() then
			return "Off"
		end

		if t31.job then
			return t107.LABELS[t31.job] or t31.job
		end

		return t107.idle or "Waiting"
	end
	t107.tick = function()
		if t31.manual then
			return
		end

		t45.init()

		if t45.leaving() then
			t31.spot = nil
			t31.job = nil
			t107.idle = "Raft leaving, boarding"
			t45.goAboard()

			return
		end

		local v1252 = v443()

		if not v1252 or v1252.Health <= 0 or LocalPlayer:GetAttribute("isDead") == true then
			t31.job = nil
			t107.idle = "Waiting for character"

			return
		end

		if t88.selfKnocked() then
			t31.job = nil
			t107.idle = "Knocked, waiting for revive"

			return
		end

		local v1253 = t88.lowHealth()

		for _, job in ipairs(t107.JOBS) do
			if t32[job[2]] and not t46.blocked("job" .. job[1]) and (not v1253 or not t88.RISKY[job[1]]) then
				if job[4] and t31.spot then
					t47.goBack()
				end

				t31.busy = job[1]
				t31.job = job[1]

				local ok, result = pcall(job[3])

				t31.busy = nil

				if ok then
					if result then
						return
					end

					t31.job = nil

					continue
				end

				t31.job = nil
				t31.blocked["job" .. job[1]] = os.clock() + 5
				warn("[NEOX HUB] " .. job[1] .. ": " .. tostring(result))
			end
		end

		t107.idle = "Nothing to do right now"

		if t31.spot then
			t47.goBack()
		end
	end
	t107.refresh = function()
		if t107.any() then
			v392("Brain", 0.05, t107.tick)
		else
			v397("Brain")
			t31.job = nil
			t31.busy = nil

			if t31.spot then
				t47.goBack()
			end
		end
	end

	local function v1258(p255)
		if p255 then
			if not t31.lightSaved then
				t31.lightSaved = {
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
					t31.atmo = t31.atmo or {}

					if t31.atmo[child] == nil then
						t31.atmo[child] = child.Density
					end

					child.Density = 0
				end
			end
		elseif t31.lightSaved then
			for k, v in pairs(t31.lightSaved) do
				pcall(function()
					Lighting[k] = v
				end)
			end

			t31.lightSaved = nil

			local pairs_ = pairs
			local atmo = t31.atmo or {}

			for k, v in pairs_(atmo) do
				if k.Parent then
					k.Density = v
				end
			end

			t31.atmo = nil
		end
	end
	local function v1267(p256)
		if p256 then
			for _, descendant in ipairs(workspace:GetDescendants()) do
				if (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Beam") or descendant:IsA("Smoke") or descendant:IsA("Fire") or descendant:IsA("Sparkles")) and descendant.Enabled then
					t31.fxHidden[descendant] = true
					descendant.Enabled = false
				end
			end
		else
			for k in pairs(t31.fxHidden) do
				if k.Parent then
					pcall(function()
						k.Enabled = true
					end)
				end
			end

			table.clear(t31.fxHidden)
		end
	end
	local function v1271(p257)
		local v1272 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p257)
		local ok, result = pcall(function()
			return game:HttpGet(v1272)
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
	local function v1277(p258)
		pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, p258, LocalPlayer)
		end)
	end
	local function v1278(p259)
		local t108 = {}
		local v1280 = v1271
		local v1281 = p259 and "Asc" or "Desc"

		for _, v in ipairs(v1280(v1281)) do
			if v.id ~= game.JobId then
				if (v.playing or 0) < (v.maxPlayers or 0) then
					if p259 then
						if not ((v.playing or 0) > 0) then
							continue
						end
					end

					table.insert(t108, v)
				end
			end
		end

		if #t108 == 0 then
			return false
		end

		v1277(p259 and t108[1].id or t108[math.random(1, #t108)].id)

		return true
	end
	local function v1284()
		if #Players:GetPlayers() <= 1 then
			pcall(function()
				TeleportService:Teleport(game.PlaceId, LocalPlayer)
			end)
		else
			v1277(game.JobId)
		end
	end
	local function v1285(p260)
		if type(setfpscap) ~= "function" then
			return false
		end

		pcall(setfpscap, p260)

		return true
	end
	local function v1286()
		t31.alive = false
		table.clear(t36)

		for k in pairs(t32) do
			if type(t32[k]) == "boolean" then
				t32[k] = false
			end
		end

		v1258(false)
		v1267(false)
		t57.stop()
		t58.clear()

		if t58.root then
			pcall(function()
				t58.root:Destroy()
			end)
		end

		for k in pairs(t31.noclipParts) do
			if k.Parent then
				k.CanCollide = true
			end
		end

		local v1289 = v443()

		if v1289 and t31.walkSet then
			v1289.WalkSpeed = 16
		end

		if v1289 and t31.jumpSet then
			v1289.JumpPower = 50
		end

		pcall(function()
			RunService:Set3dRenderingEnabled(true)
		end)

		for _, v in ipairs(t35) do
			pcall(function()
				if typeof(v) == "RBXScriptConnection" then
					v:Disconnect()
				elseif type(v) == "table" and v.Disconnect then
					v:Disconnect()
				end
			end)
		end

		table.clear(t35)
	end
	local function v1292(p261, p262, p263)
		local v1293 = NX.card(p261, p262)
		local ok, result = pcall(p263, v1293)

		if not ok then
			warn("[NEOX HUB] " .. p261 .. "/" .. p262 .. ": " .. tostring(result))
			pcall(function()
				v1293:AddParagraph({
					Title = "This section hit an error",
					Content = tostring(result)
				})
			end)
		end
	end
	local function v1296(p264, p265, p266, p267, p268, p269)
		return p264:AddToggle(p265, {
			Text = p266,
			Callback = function(p270)
				if p270 then
					v392(p265, p267, p268)
				else
					v397(p265)
				end

				if p269 then
					p269(p270)
				end
			end
		})
	end
	local function v1297(p271, p272, p273)
		task.spawn(function()
			local v1298
			local u1299 = false
			local u1300

			while t31.alive do
				if not u1299 then
					u1299 = true
					task.spawn(function()
						local ok, result = pcall(p272)

						if not ok then
							warn("[NEOX HUB] status: " .. tostring(result))
							result = "Info unavailable right now"
						end

						u1300 = result
						u1299 = false
					end)
				end

				local v1303 = u1300

				if type(v1303) == "string" and v1303 ~= v1298 then
					v1298 = v1303
					pcall(function()
						p271:SetText(v1303)
					end)
				end

				task.wait(p273 or 0.5)
			end
		end)
	end
	local function v1304(p274, ...)
		local ok, result = pcall(p274, ...)

		if ok then
			return result
		end

		return nil
	end
	local function v1307(p275)
		local v1308 = tonumber(p275)

		if v1308 then
			if v1308 == v1308 then
				return tostring(math.floor(v1308))
			end
		end

		return "0"
	end
	local function v1309(p276)
		local function v1310(p277)
			t32[p276] = p277
		end

		return v1310
	end
	local function v1311()
		local t109 = {}

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer then
				table.insert(t109, player.DisplayName)
			end
		end

		table.sort(t109)

		return t109
	end
	local function v1315(p278)
		for _, player in ipairs(Players:GetPlayers()) do
			if player.DisplayName == p278 or player.Name == p278 then
				return player
			end
		end

		return nil
	end
	local function v1318()
		local t110 = {}

		for k, v in pairs(t39.items()) do
			if k ~= "Spark" and not v.uniqueTool then
				table.insert(t110, k)
			end
		end

		table.sort(t110)

		return t110
	end
	local function v1322()
		local function v1323(p279, p280, p281, p282)
			local _

			return p279:AddToggle(p280, {
				Text = p281,
				Callback = function(p283)
					t32[p282] = p283
					t107.refresh()
				end
			})
		end
		local function v1327(p284, p285, p286)
			task.spawn(function()
				if t31.manual then
					v398(p284, "Still finishing the last action.")

					return
				end

				t31.manual = true

				local now = os.clock()

				while t31.busy and os.clock() - now < 6 do
					task.wait(0.1)
				end

				local ok, result = pcall(p285)

				if not ok then
					v398(p284, "Error: " .. tostring(result))
				elseif not result and p286 then
					v398(p284, p286)
				end

				task.wait(0.3)

				if t31.spot then
					t47.goBack()
				end

				t31.manual = nil
			end)
		end

		v1292("Farming", "Overview", function(p287)
			v1297(p287:AddParagraph({
				Title = "Overview",
				Content = "Updating..."
			}), function()
				local v1331 = v443()
				local v1332 = tonumber(LocalPlayer:GetAttribute("hunger"))
				local v1333 = tonumber(LocalPlayer:GetAttribute("maxHunger")) or 100
				local v1334 = v466()

				return string.format([[Health: %s  |  Hunger: %s
Wood: %d  |  On Raft: %s
Creature Hits: %d  |  Tree Chops: %d
Embers Grabbed: %d  |  Items Picked: %d
Fish: %d  |  Meals: %d  |  Revives: %d
Paddle Strokes: %d%s]], v1331 and string.format("%d/%d", math.floor(v1331.Health), math.floor(v1331.MaxHealth)) or "-", v1332 and string.format("%d%%", math.floor(v1332 / math.max(v1333, 1) * 100)) or "-", v464("wood"), v1334 and "Yes" or "No", t31.hits, t31.chops, t31.embers, t31.items, t31.fish, t31.meals, t31.revives, t31.strokes, t107.any() and "\nDoing: " .. t107.status() or "")
			end, 0.5)
			p287:AddButton({
				Text = "Reset Stats",
				Func = function()
					t31.hits = 0
					t31.chops = 0
					t31.embers = 0
					t31.items = 0
					t31.fish = 0
					t31.meals = 0
					t31.revives = 0
					t31.strokes = 0
				end
			})
		end)
		v1292("Combat", "Kill Aura", function(p288)
			v1296(p288, "KillAura", "Kill Aura", 0.05, t41.step, v1309("killAura"))
			p288:AddDropdown("AuraTargets", {
				Text = "Aura Targets",
				Values = {
					"Alligators",
					"Piranhas",
					"Snakes",
					"Bandits",
					"Bears"
				},
				Multi = true,
				Callback = v1309("auraTargets")
			})
		end)
		v1292("Combat", "Hunting", function(p289)
			v1297(p289:AddParagraph({
				Title = "Hunting",
				Content = "Updating..."
			}), function()
				local t111 = {}

				for _, v in ipairs(t85.list()) do
					if t47.inRange(v.pos) then
						t111[v.kind] = (t111[v.kind] or 0) + 1
					end
				end

				return "In Range: Bandits " .. v1307(t111.Bandits) .. "  |  Bears " .. v1307(t111.Bears) .. "  |  Alligators " .. v1307(t111.Alligators) .. "  |  Snakes " .. v1307(t111.Snakes) .. "\nStatus: " .. (t32.autoHunt and (t31.job == "hunt" and (t85.note or "Hunting") or t85.note or "Waiting") or "Off")
			end, 0.5)
			v1323(p289, "AutoHunt", "Auto Hunt Creatures", "autoHunt")
			p289:AddDropdown("HuntPick", {
				Text = "Hunt Targets",
				Values = t85.KINDS,
				Multi = true,
				Callback = v1309("huntPick")
			})
		end)
		v1292("Combat", "Weapons", function(p290)
			p290:AddToggle("AutoEquipAxe", {
				Text = "Auto Equip Best Axe",
				Callback = v1309("autoEquipAxe")
			})
			p290:AddButton({
				Text = "Equip Best Axe",
				Func = function()
					if not t41.equipAxe() then
						v398("Weapons", "You have no axe.")
					end
				end
			})
		end)
		v1292("Farming", "Auto Farm", function(p291)
			v1297(p291:AddParagraph({
				Title = "Farm",
				Content = "Updating..."
			}), function()
				local v1338 = t45.phase()
				local s4 = [[Status: %s
Wood: %d  |  Chops: %d
Embers: %d  |  Items: %d  |  Chests: %d
Raft: %s%s]]
				local job = (t32.farmWood or t32.farmEmbers or t32.farmItems or t32.farmChests) and (t31.job and t107.status() or t31.farmNote or "Searching") or "Off"
				local v1341 = v464("wood")
				local chops = t31.chops
				local embers2 = t31.embers
				local items = t31.items
				local chests = t31.chests
				local v1346 = v1338

				if v1346 then
					v1346 = v1338 .. (t45.aboard() and " (you are aboard)" or " (you are ashore)")
				end

				return string.format(s4, job, v1341, chops, embers2, items, chests, v1346 or "on the river", t31.spot and "\nAway from spot, will return" or "")
			end, 0.5)
			p291:AddToggle("FarmWood", {
				Text = "Auto Farm Wood",
				Callback = function(p292)
					t32.farmWood = p292
					t107.refresh()
				end
			})
			p291:AddToggle("FarmEmbers", {
				Text = "Auto Farm Embers",
				Callback = function(p293)
					t32.farmEmbers = p293
					t107.refresh()
				end
			})
			p291:AddToggle("FarmItems", {
				Text = "Auto Farm Items",
				Callback = function(p294)
					t32.farmItems = p294
					t107.refresh()
				end
			})
			p291:AddToggle("FarmChests", {
				Text = "Auto Farm Chests",
				Callback = function(p295)
					t32.farmChests = p295
					t107.refresh()
				end
			})
			p291:AddSlider("FarmRange", {
				Text = "Farm Range",
				Min = 20,
				Max = 400,
				Default = 120,
				Callback = v1309("farmRange")
			})
			p291:AddDropdown("PickupFilter", {
				Text = "Only Farm These Items",
				Values = v1318(),
				Multi = true,
				Callback = v1309("pickupFilter")
			})
		end)
		v1292("Farming", "Fishing", function(p296)
			v1297(p296:AddParagraph({
				Title = "Fishing",
				Content = "Idle"
			}), function()
				return string.format("%s  |  Fish Caught: %d", t32.autoFish and t52.note or "Off", t31.fish)
			end, 0.3)
			v1323(p296, "AutoFish", "Auto Fish", "autoFish")
			p296:AddSlider("ReelDelay", {
				Text = "Reel Reaction Delay",
				Min = 0.1,
				Max = 1.5,
				Default = 0.3,
				Rounding = 1,
				Callback = v1309("reelDelay")
			})
		end)
		v1292("Raft", "Boarding", function(p297)
			v1323(p297, "NeverLeftBehind", "Never Get Left Behind", "neverLeftBehind")
			v1323(p297, "AutoWater", "Auto Get Back On Raft", "autoWater")
			v1323(p297, "AutoHome", "Auto Teleport To Raft When Idle", "autoHome")
			p297:AddButton({
				Text = "Board Raft Now",
				Func = function()
					t45.lastTp = 0
					t45.goAboard()
				end
			})
		end)
		v1292("Raft", "Paddling", function(p298)
			v1323(p298, "AutoPaddle", "Auto Paddle", "autoPaddle")
			v1323(p298, "AutoBrew", "Auto Drink Fisherman's Brew", "autoBrew")
		end)
		v1292("Raft", "Raft Care", function(p299)
			v1297(p299:AddParagraph({
				Title = "Raft",
				Content = "Updating..."
			}), function()
				local v1347 = v1304(v469)
				local v1348 = v441()
				local s5 = "Not found"

				if v1347 then
					s5 = t45.state ~= nil and "Docked" or "On the river"

					if v1348 then
						s5 ..= " (" .. v1307((v1347.Position - v1348.Position).Magnitude) .. "m away)"
					end
				end

				local v1350 = v1347 and v1304(function()
					local _, v1352 = t53.woodNeeded()

					return v1352
				end) or 0
				local v1353 = v1347 and v1304(function()
					return #t72.burning(v1347) > 0
				end)
				local v1354 = v1307(v1350)
				local v1355 = v1307(v1304(v464, "wood"))
				local v1356 = v1347 and (v1353 and "Yes" or "No") or "-"

				return "Raft: " .. s5 .. "\nWood Needed: " .. v1354 .. "  |  Your Wood: " .. v1355 .. "\nOn Fire: " .. v1356 .. "  |  Repair Kits: " .. v1307(v1304(t60.countItem, "RepairKit")) .. "\nDeposits: " .. v1307(t31.deposits) .. "  |  Fires Out: " .. v1307(t31.firesOut) .. "  |  Kits Used: " .. v1307(t31.kits)
			end, 0.5)
			v1323(p299, "AutoDeposit", "Auto Deposit Wood", "autoDeposit")
			v1323(p299, "AutoPutOut", "Auto Put Out Raft Fires", "autoPutOut")
			v1323(p299, "AutoKit", "Auto Use Repair Kits", "autoKit")
			p299:AddButton({
				Text = "Deposit Wood Now",
				Func = function()
					v1327("Raft", function()
						local v1357, v1358 = t53.woodNeeded()

						if not v1357 then
							v398("Raft", "Raft not found.")

							return true
						end

						if v464("wood") <= 0 then
							v398("Raft", "You have no wood.")

							return true
						end

						if v1358 <= 0 then
							v398("Raft", "The raft does not need wood right now. It takes wood while building or when docked for repairs.")

							return true
						end

						t53.goTo(11)
						t39.fire("Raft", "DepositRaftWood", v1357)
						t31.deposits += 1
						task.wait(0.6)

						return true
					end)
				end
			})
			p299:AddButton({
				Text = "Put Out Raft Fire",
				Func = function()
					v1327("Raft", function()
						local v1359 = t53.goTo(11)

						if not v1359 then
							return false
						end

						for i = 1, 40 do
							t39.fire("Raft", "PutOutFire", v1359, i)
						end

						task.wait(0.4)

						return true
					end, "Raft not found.")
				end
			})
			p299:AddButton({
				Text = "Use Repair Kit",
				Func = function()
					v1327("Raft", function()
						local v1361 = t55.findTool(function(p300)
							return p300 == "RepairKit" and 1 or nil
						end)

						if not v1361 then
							v398("Raft", "You need a Repair Kit.")

							return true
						end

						local v1362 = t53.goTo(11)

						if not v1362 then
							return false
						end

						v460(v1361)
						t39.fire("Raft", "UseRepairKit", v1362)
						task.wait(0.6)

						return true
					end, "Raft not found.")
				end
			})
		end)
		v1292("Raft", "Engine", function(p301)
			v1297(p301:AddParagraph({
				Title = "Engine",
				Content = "Updating..."
			}), function()
				local v1363 = v1304(v469)
				local v1364 = v1307(v1304(t60.countItem, "Oil"))

				if not v1363 then
					return "Raft not found\nOil Carried: " .. v1364
				end

				if v1363:GetAttribute("hasEngine") == true then
					return "Engine: " .. (v1363:GetAttribute("engineOn") == true and "Running" or "Off") .. "\nFuel: " .. v1307(v1304(t72.fuel, v1363)) .. "s  |  Oil Carried: " .. v1364 .. "\nOil Added: " .. v1307(t31.oiled)
				end

				return [[No engine on your raft yet
Buy one from a trader and use Auto Install Raft Upgrades
Oil Carried: ]] .. v1364
			end, 0.5)
			v1323(p301, "AutoEngine", "Auto Run Engine", "autoEngine")
			p301:AddButton({
				Text = "Toggle Engine",
				Func = function()
					v1327("Raft", function()
						local v1365 = v469()

						if not v1365 then
							return false
						end

						t72.ride(v1365)
						t39.fire("Raft", "ToggleEngine", v1365)
						task.wait(0.3)

						return true
					end, "Raft not found.")
				end
			})
			p301:AddButton({
				Text = "Add Engine Oil",
				Func = function()
					v1327("Raft", function()
						local v1366 = v469()

						if not v1366 then
							return false
						end

						if not (t60.countItem("Oil") <= 0) then
							t72.ride(v1366)
							t39.fire("Raft", "AddEngineOil", v1366)
							task.wait(0.3)

							return true
						end

						v398("Raft", "You have no Oil.")

						return true
					end, "Raft not found.")
				end
			})
		end)
		v1292("Raft", "Upgrades", function(p302)
			v1297(p302:AddParagraph({
				Title = "Upgrades",
				Content = "Updating..."
			}), function()
				local t112 = {}

				for _, v in ipairs(t72.partTools()) do
					table.insert(t112, t60.itemName(v.id))
				end

				return string.format("Parts In Bag: %s\nInstalled: %d", #t112 > 0 and table.concat(t112, ", ") or "None", t31.upgrades)
			end, 1)
			v1323(p302, "AutoUpgrade", "Auto Install Raft Upgrades", "autoUpgrade")
			p302:AddButton({
				Text = "Install Upgrades Now",
				Func = function()
					table.clear(t31.attachTries)
					v1327("Raft", function()
						local v1370 = false

						for i = 1, 8 do
							t31.lastAttach = 0

							if t72.upgradeStep() then
								v1370 = true

								continue
							end

							break
						end

						return v1370
					end, "No raft parts to install, or no free spot on the raft.")
				end
			})
		end)

		local function v1372(p303, p304, p305, p306)
			return v1323(p303, p304, p305, p306)
		end
		local function v1373(p307, p308)
			v1327("Camping", p307, p308)
		end

		v1292("Camping", "Status", function(p309)
			v1297(p309:AddParagraph({
				Title = "Camp",
				Content = "Updating..."
			}), function()
				local v1374, v1375 = t60.nearest(t60.fireList())
				local _, v1377 = t60.nearest(t60.boatList())
				local _, v1379 = t60.nearest(t60.stationList())
				local campSafe = t39.controller("campSafe")
				local s6 = [[Time: %s  |  Embers: %d  |  Wood: %d
Campfire: %s
Trader: %s  |  Cook Station: %s
Inside Camp: %s  |  Raw Fish: %d
Status: %s%s
Fed: %d  |  Cooked: %d  |  Bought: %d
Notes: %d  |  Pages: %d  |  Pets: %d]]
				local v1382 = t60.isNight() and "Night" or "Day"
				local v1383 = t60.embers()
				local v1384 = v464("wood")
				local v1385 = v1374 and string.format("%dm away, fuel %d%%", math.floor(v1375), math.floor(t60.fuelPct(v1374.fuel))) or "None nearby"
				local v1386 = v1377 and math.floor(v1377) .. "m" or "None"

				return string.format(s6, v1382, v1383, v1384, v1385, v1386, v1379 and math.floor(v1379) .. "m" or "None", campSafe and (campSafe.insideCamp ~= nil and "Yes" or "No") or "-", t60.countItem("Fish"), t60.active() and (t31.job and t107.status() or t60.note) or "Off", t60.petNote and "\n" .. t60.petNote or "", t31.fed, t31.cooked, t31.bought, t31.notes, t31.pages, t31.pets)
			end, 0.5)
			p309:AddButton({
				Text = "Reset Camp Memory",
				Func = function()
					table.clear(t31.boughtAt)
					table.clear(t31.loreDone)
					table.clear(t31.treatAt)
					t60.petNote = nil
					v398("Camping", "Camp memory cleared.")
				end
			})
		end)
		v1292("Camping", "Campfire", function(p310)
			v1372(p310, "AutoFire", "Auto Feed Campfire", "autoFire")
			p310:AddSlider("FireBelow", {
				Text = "Feed When Fuel Below %",
				Min = 5,
				Max = 100,
				Default = 50,
				Rounding = 0,
				Callback = v1309("fireBelow")
			})
			p310:AddButton({
				Text = "Feed Campfire Now",
				Func = function()
					v1373(function()
						return t60.feed(true)
					end, "Campfires only take wood at night, and you need wood.")
				end
			})
			p310:AddButton({
				Text = "Teleport To Campfire",
				Func = function()
					task.spawn(t60.tpTo, t60.fireList(), 6, "campfire")
				end
			})
		end)
		v1292("Camping", "Cooking", function(p311)
			v1372(p311, "AutoCook", "Auto Cook Fish", "autoCook")
			p311:AddDropdown("CookPick", {
				Text = "Cook Recipes",
				Values = {
					"Cooked Fish",
					"Fish Stew"
				},
				Multi = true,
				Callback = v1309("cookPick")
			})
			p311:AddButton({
				Text = "Cook Now",
				Func = function()
					v1373(function()
						return t60.cook(true)
					end, "Need raw Fish and a cook station nearby.")
				end
			})
			p311:AddButton({
				Text = "Teleport To Cook Station",
				Func = function()
					task.spawn(t60.tpTo, t60.stationList(), 7, "cook station")
				end
			})
		end)
		v1292("Camping", "Trader", function(p312)
			local v1387, v1388 = t60.tradeOptions()

			t60.tradeMap = v1388
			p312:AddDropdown("TradePick", {
				Text = "Trader Item",
				Values = v1387,
				Callback = v1309("tradePick")
			})
			p312:AddButton({
				Text = "Buy Selected Item",
				Func = function()
					local tradePick = t32.tradePick and v1388[t32.tradePick]

					if not tradePick then
						v398("Camping", "Pick a Trader Item first.")

						return
					end

					v1373(function()
						local v1390 = t60.nearest(t60.boatList())

						if not v1390 then
							v398("Camping", "No trader at a nearby camp.")

							return true
						end

						if not t60.inStock(v1390.boat, tradePick) then
							v398("Camping", "This trader does not sell " .. t60.itemName(tradePick) .. ".")

							return true
						end

						local v1391, v1392 = t60.buyFrom(v1390, tradePick)

						if v1391 then
							t31.bought += 1
							v398("Camping", "Bought " .. t60.itemName(tradePick) .. ".")
						else
							v398("Camping", "Purchase failed: " .. tostring(v1392))
						end

						return true
					end)
				end
			})
			p312:AddDropdown("BuyList", {
				Text = "Auto Buy Items",
				Values = v1387,
				Multi = true,
				Callback = v1309("buyList")
			})
			v1372(p312, "AutoBuy", "Auto Buy From Trader", "autoBuy")
			p312:AddButton({
				Text = "Open Trader Shop",
				Func = function()
					task.spawn(function()
						local v1393 = t60.tpTo(t60.boatList(), 7, "trader")
						local traderBoat = t39.controller("traderBoat")

						if v1393 and traderBoat then
							pcall(traderBoat.openShop, traderBoat, v1393.boat)
						end
					end)
				end
			})
			p312:AddButton({
				Text = "Teleport To Trader",
				Func = function()
					task.spawn(t60.tpTo, t60.boatList(), 7, "trader")
				end
			})
		end)
		v1292("Explore", "Lore", function(p313)
			v1372(p313, "AutoLore", "Auto Read Notes & Take Pages", "autoLore")
		end)
		v1292("Explore", "Pets", function(p314)
			v1372(p314, "AutoPets", "Auto Tame & Rescue Pets", "autoPets")
			p314:AddButton({
				Text = "Teleport To Pets",
				Func = function()
					task.spawn(t60.tpTo, t60.petList(), 5, "pets")
				end
			})
		end)
		v1292("Explore", "River Folk", function(p315)
			v1297(p315:AddParagraph({
				Title = "River Folk",
				Content = "Updating..."
			}), function()
				local n10 = 0
				local n11 = 0

				for _, v in ipairs(t78.scenes()) do
					if v.status == "waiting" then
						n10 += 1
					elseif v.kind == "fishing" and v.status == "open" then
						n11 += 1
					end
				end

				return "Waiting To Talk: " .. v1307(n10) .. "  |  Want Fish: " .. v1307(n11) .. "  |  In Water: " .. v1307(#t78.passengers()) .. "\nStatus: " .. (t32.autoFolk and (t31.job == "folk" and (t78.note or "Working") or "Waiting") or "Off") .. "\nTalks: " .. v1307(t31.folkTalks) .. "  |  Fish Given: " .. v1307(t31.fishGiven) .. "  |  Pulled Aboard: " .. v1307(t31.pulled)
			end, 0.5)
			v1323(p315, "AutoFolk", "Auto Help River Folk", "autoFolk")
			p315:AddButton({
				Text = "Borrow Fishing Rod",
				Func = function()
					v1327("Camping", function()
						t31.lastBorrow = 0

						return t78.borrowRod()
					end, "No fisherman nearby is lending rods.")
				end
			})
		end)
		v1292("Camping", "Night", function(p316)
			v1323(p316, "StayCamp", "Stay In Camp At Night", "stayCamp")
		end)
		v1292("Survival", "Vitals", function(p317)
			v1297(p317:AddParagraph({
				Title = "Vitals",
				Content = "Updating..."
			}), function()
				local v1399 = v443()
				local v1400 = t88.hungerPct()
				local v1401, v1402 = t88.foods()
				local v1403 = v1400 and math.floor(v1400 / 100 * 800 / 60 + 0.5) or nil
				local attribute = LocalPlayer:GetAttribute("deathReason")

				return "Health: " .. (v1399 and v1307(v1399.Health) .. "/" .. v1307(v1399.MaxHealth) .. " (" .. v1307(t88.hpPct()) .. "%)" or "-") .. "\nHunger: " .. (v1400 and v1307(v1400) .. "%  |  Empty in ~" .. tostring(v1403) .. " min" or "-") .. "\nFood In Bag: " .. v1307(#v1401) .. " (+" .. v1307(v1402) .. " hunger)  |  Bandages: " .. v1307(v1304(t60.countItem, "Bandage")) .. "\nState: " .. t88.status() .. (type(attribute) == "string" and attribute ~= "" and "  |  Last Death: " .. attribute or "") .. "\nThrows Blocked: " .. v1307(t31.throwsBlocked) .. "  |  Water Saves: " .. v1307(t31.saves) .. "  |  Retreats: " .. v1307(t31.retreats)
			end, 0.5)
			p317:AddToggle("MaxSurvival", {
				Text = "Max Survival Mode",
				Callback = function(p318)
					t88.setMax(p318)
				end
			})
		end)
		v1292("Survival", "Food", function(p319)
			v1323(p319, "AutoEat", "Auto Eat", "autoEat")
			p319:AddSlider("EatAt", {
				Text = "Eat Below Hunger %",
				Min = 5,
				Max = 95,
				Default = 40,
				Callback = v1309("eatAt")
			})
			p319:AddToggle("SaveRawFish", {
				Text = "Save Raw Fish For Cooking",
				Callback = v1309("saveRawFish")
			})
		end)
		v1292("Survival", "Protection", function(p320)
			v1296(p320, "AntiThrow", "Anti Throw & Ragdoll", 0.3, t88.throwStep, function(p321)
				if not p321 then
					t88.applyThrow(false)
				end
			end)
			v1296(p320, "KnockCrew", "Move To Crew When Knocked", 1, t88.crewStep)
		end)
		v1292("Survival", "Healing", function(p322)
			v1323(p322, "AutoHeal", "Auto Bandage", "autoHeal")
			p322:AddSlider("HealAt", {
				Text = "Bandage Below Health %",
				Min = 5,
				Max = 95,
				Default = 50,
				Callback = v1309("healAt")
			})
			v1323(p322, "AutoRetreat", "Low Health Retreat", "autoRetreat")
			p322:AddSlider("RetreatAt", {
				Text = "Retreat Below Health %",
				Min = 5,
				Max = 90,
				Default = 35,
				Rounding = 0,
				Callback = v1309("retreatAt")
			})
		end)
		v1292("Survival", "Revive", function(p323)
			v1323(p323, "AutoRevive", "Auto Revive Crew", "autoRevive")
			p323:AddToggle("TpRevive", {
				Text = "Teleport To Downed Crew",
				Callback = v1309("tpRevive")
			})
			v1296(p323, "AutoFreeRevive", "Auto Use Free Revive", 1, t85.freeReviveStep)
			p323:AddButton({
				Text = "Use Free Revive",
				Func = function()
					t39.fire("FreeRevive", "UseFreeRevive")
				end
			})
			p323:AddButton({
				Text = "Use Spark As Ghost",
				Func = function()
					t39.fire("Ghost", "UseSparkAsGhost")
				end
			})
		end)
		v1292("Combat", "Danger", function(p324)
			v1296(p324, "AutoEscape", "Auto Escape Creature Grabs", 0.06, t72.escapeStep)
			v1323(p324, "AutoFlare", "Auto Flare The Stormwalker", "autoFlare")
		end)
		v1292("Explore", "Sparks", function(p325)
			v1323(p325, "AutoSparks", "Auto Collect Sparks", "autoSparks")
			v1323(p325, "AutoUseSpark", "Auto Use Spark On Lost Crew", "autoUseSpark")
		end)
		v1292("Explore", "Beacon", function(p326)
			v1297(p326:AddParagraph({
				Title = "Beacon",
				Content = "Updating..."
			}), function()
				local beacon = t39.controller("beacon")

				if beacon and v385(beacon.canHandleEmbers, beacon) then
					return string.format("%s\nCarrying Ember: %s\nStatus: %s\nEmbers Placed: %d", v385(beacon.describeProgress, beacon) or "Beacon active", beacon.carriedEmberId ~= nil and "Yes" or "No", t32.autoBeacon and (t72.beaconNote or "Working") or "Off", t31.beacon)
				end

				return "Not at the beacon yet (mile 100)"
			end, 0.5)
			v1323(p326, "AutoBeacon", "Auto Light The Beacon", "autoBeacon")
			p326:AddButton({
				Text = "Teleport To Beacon",
				Func = function()
					local beacon = t39.controller("beacon")
					local v1407 = beacon and t72.beaconTarget(beacon)

					if not v1407 then
						for _, v in ipairs(CollectionService:GetTagged("BeaconBowl")) do
							local v1410 = t72.partPos(v)

							if v1410 then
								v1407 = {
									pos = v1410
								}

								break
							end
						end
					end

					if v1407 then
						v445(t47.ground(v1407.pos + Vector3.new(6, 0, 0)) + Vector3.new(0, 3, 0))
					else
						v398("Ending", "Beacon not loaded yet.")
					end
				end
			})
		end)
		v1292("Lobby", "Game Over", function(p327)
			p327:AddToggle("AutoPlayAgain", {
				Text = "Auto Vote Play Again",
				Callback = v1309("autoPlayAgain")
			})
			p327:AddButton({
				Text = "Vote Play Again",
				Func = function()
					t39.fire("GameOver", "VotePlayAgain", true)
				end
			})
			p327:AddButton({
				Text = "Go To Lobby",
				Func = function()
					t39.fire("GameOver", "GoToLobby")
				end
			})
		end)
		v1292("Player", "Movement", function(p328)
			v1296(p328, "WalkOn", "Walk Speed", 0.2, function()
				local v1411 = v443()

				if v1411 then
					v1411.WalkSpeed = t32.walkSpeed
					t31.walkSet = true
				end
			end, function(p329)
				local v1412 = v443()

				if not p329 and v1412 and t31.walkSet then
					v1412.WalkSpeed = 16
					t31.walkSet = false
				end
			end)
			p328:AddSlider("WalkSpeed", {
				Text = "Walk Speed Value",
				Min = 16,
				Max = 100,
				Default = 16,
				Callback = v1309("walkSpeed")
			})
			v1296(p328, "JumpOn", "Jump Power", 0.2, function()
				local v1413 = v443()

				if v1413 then
					v1413.UseJumpPower = true
					v1413.JumpPower = t32.jumpPower
					t31.jumpSet = true
				end
			end, function(p330)
				local v1414 = v443()

				if not p330 and v1414 and t31.jumpSet then
					v1414.JumpPower = 50
					t31.jumpSet = false
				end
			end)
			p328:AddSlider("JumpPower", {
				Text = "Jump Power Value",
				Min = 50,
				Max = 200,
				Default = 50,
				Callback = v1309("jumpPower")
			})
			p328:AddToggle("InfJump", {
				Text = "Infinite Jump",
				Callback = v1309("infJump")
			})
			v1296(p328, "Fly", "Fly", 0, t57.step, function(p331)
				if not p331 then
					t57.stop()
				end
			end)
			p328:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Min = 20,
				Max = 200,
				Default = 60,
				Callback = v1309("flySpeed")
			})
			v1296(p328, "Noclip", "Noclip", 0, function()
				local v1415 = v440()
				local descendants = v1415 and v1415:GetDescendants() or {}

				for _, descendant in ipairs(descendants) do
					if descendant:IsA("BasePart") and descendant.CanCollide then
						t31.noclipParts[descendant] = true
						descendant.CanCollide = false
					end
				end
			end, function(p332)
				if not p332 then
					for k in pairs(t31.noclipParts) do
						if k.Parent then
							k.CanCollide = true
						end
					end

					table.clear(t31.noclipParts)
				end
			end)
		end)
		v1292("Player", "Protection", function(p333)
			p333:AddToggle("AntiAfk", {
				Text = "Anti AFK",
				Callback = function(p334)
					t32.antiAfk = p334

					if p334 then
						v392("AntiAfkPing", 60, function()
							t39.fire("Misc", "AntiAFK")
							t39.fire("Misc", "StillHere")
						end)
					else
						v397("AntiAfkPing")
					end
				end
			})
			p333:AddToggle("AutoReconnect", {
				Text = "Auto Reconnect On Kick",
				Callback = v1309("autoReconnect")
			})
		end)
		v1292("Teleport", "Raft", function(p335)
			p335:AddButton({
				Text = "Teleport To Raft",
				Func = function()
					local v1420 = v469()

					if v1420 then
						v445(v1420.CFrame * CFrame.new(0, v1420.Size.Y / 2 + 3.5, 0))
					else
						v398("Teleport", "No raft found.")
					end
				end
			})
		end)
		v1292("Teleport", "Places", function(p336)
			p336:AddButton({
				Text = "Teleport To Nearest Chest",
				Func = function()
					local v1421 = t60.nearest(t82.chestList())

					if v1421 then
						t31.spot = nil
						v445(v1421.pos + Vector3.new(0, 3, 0))
					else
						v398("Teleport", "No chest loaded nearby.")
					end
				end
			})
			p336:AddButton({
				Text = "Teleport To Nearest Ember",
				Func = function()
					local v1422 = t60.nearest(t82.emberList())

					if v1422 then
						t31.spot = nil
						v445(v1422.pos + Vector3.new(0, 2.5, 0))
					else
						v398("Teleport", "No ember loaded nearby.")
					end
				end
			})
			p336:AddButton({
				Text = "Teleport To Campfire",
				Func = function()
					task.spawn(t60.tpTo, t60.fireList(), 6, "campfire")
				end
			})
			p336:AddButton({
				Text = "Teleport To Trader",
				Func = function()
					task.spawn(t60.tpTo, t60.boatList(), 7, "trader")
				end
			})
		end)
		v1292("Teleport", "Players", function(p337)
			local PlayerPick = p337:AddDropdown("PlayerPick", {
				Text = "Player",
				Values = v1311(),
				Callback = v1309("playerPick")
			})

			p337:AddButton({
				Text = "Refresh Players",
				Func = function()
					PlayerPick:SetValues(v1311())
				end
			})
			p337:AddButton({
				Text = "Teleport To Player",
				Func = function()
					local playerPick = t32.playerPick and v1315(t32.playerPick)
					local HumanoidRootPart = playerPick and playerPick.Character and playerPick.Character:FindFirstChild("HumanoidRootPart")

					if not HumanoidRootPart then
						v398("Teleport", "Pick a player who is spawned.")

						return
					end

					v445(HumanoidRootPart.Position + Vector3.new(3, 1, 0))
				end
			})
		end)
		v1292("Visuals", "ESP", function(p338)
			v1296(p338, "EspCreatures", "Creature ESP", 0.2, t59.creatures, function(p339)
				if not p339 then
					t58.clear("creatures")
				end
			end)
			v1296(p338, "EspItems", "Item ESP", 0.5, t59.items, function(p340)
				if not p340 then
					t58.clear("items")
				end
			end)
			v1296(p338, "EspPlayers", "Player ESP", 0.3, t59.players, function(p341)
				if not p341 then
					t58.clear("players")
				end
			end)
			v1296(p338, "CampEsp", "Camp ESP", 0.5, function()
				t60.esp()
				t78.esp()
			end, function(p342)
				if not p342 then
					t58.clear("camp")
					t58.clear("folk")
				end
			end)

			for _, v in ipairs({
				{
					"EspChests",
					"Chest ESP",
					"espChests"
				},
				{
					"EspEmbers",
					"Ember ESP",
					"espEmbers"
				},
				{
					"EspRaft",
					"Raft ESP",
					"espRaft"
				},
				{
					"EspStorm",
					"Stormwalker ESP",
					"espStorm"
				}
			}) do
				p338:AddToggle(v[1], {
					Text = v[2],
					Callback = function(p343)
						t32[v[3]] = p343
						t82.refreshEsp()
					end
				})
			end
		end)
		v1292("Alerts", "Alerts", function(p344)
			for _, v in ipairs({
				{
					"AlertTrader",
					"Trader Alert",
					"alertTrader"
				},
				{
					"AlertPets",
					"Baby Pet Alert",
					"alertPets"
				},
				{
					"AlertFolk",
					"River Folk Alert",
					"alertFolk"
				},
				{
					"AlertSparks",
					"Spark Alert",
					"alertSparks"
				},
				{
					"AlertStorm",
					"Stormwalker Alert",
					"alertStorm"
				}
			}) do
				p344:AddToggle(v[1], {
					Text = v[2],
					Callback = function(p345)
						t32[v[3]] = p345
						t82.refreshAlerts()
					end
				})
			end
		end)
		v1292("Visuals", "World", function(p346)
			v1296(p346, "FullBright", "Full Bright", 1, function()
				v1258(true)
			end, function(p347)
				if not p347 then
					v1258(false)
				end
			end)
			p346:AddToggle("NoEffects", {
				Text = "Remove Particles",
				Callback = v1267
			})
		end)
		v1292("Lobby", "Play", function(p348)
			p348:AddToggle("AutoPlayNow", {
				Text = "Auto Play Now",
				Callback = function(p349)
					t32.autoPlayNow = p349
					t85.refreshLobby()
				end
			})
			p348:AddButton({
				Text = "Play Now",
				Func = function()
					t39.fire("Party", "PlayNow")
				end
			})
			p348:AddButton({
				Text = "Leave Party",
				Func = function()
					t39.fire("Party", "LeaveParty")
				end
			})
		end)
		v1292("Lobby", "Classes", function(p350)
			local Classes = t39.shared("Classes", "constants", "classes", "Classes")
			local CLASS_ORDER = Classes and Classes.CLASS_ORDER or {
				"lumberjack",
				"cook",
				"medic"
			}
			local t113 = {}
			local t114 = {}

			for _, v in ipairs(CLASS_ORDER) do
				local CLASSES = Classes and Classes.CLASSES and Classes.CLASSES[v]
				local v1437 = CLASSES

				if v1437 then
					v1437 = string.format("%s (%d Embers)", CLASSES.name or v, CLASSES.price or 0)
				end

				v1437 = v1437 or v
				t114[v1437] = v
				table.insert(t113, v1437)
			end

			p350:AddDropdown("ClassPick", {
				Text = "Class",
				Values = t113,
				Callback = function(p351)
					t32.classPick = t114[p351]
				end
			})
			p350:AddButton({
				Text = "Buy Class",
				Func = function()
					if t32.classPick then
						task.spawn(function()
							v398("Classes", t39.invoke("Class", "buyClass", t32.classPick) and "Bought!" or "Could not buy it.")
						end)
					end
				end
			})
			p350:AddButton({
				Text = "Equip Class",
				Func = function()
					if t32.classPick then
						task.spawn(function()
							t39.invoke("Class", "equipClass", t32.classPick)
						end)
					end
				end
			})

			for _, v in ipairs({
				{
					"AutoBuyClass",
					"Auto Buy Classes",
					"autoBuyClass"
				},
				{
					"AutoEquipClass",
					"Auto Equip Selected Class",
					"autoEquipClass"
				},
				{
					"AutoStars",
					"Auto Collect Class Stars",
					"autoStars"
				}
			}) do
				p350:AddToggle(v[1], {
					Text = v[2],
					Callback = function(p352)
						t32[v[3]] = p352
						t85.refreshLobby()
					end
				})
			end

			p350:AddButton({
				Text = "Collect Class Stars",
				Func = function()
					task.spawn(function()
						for _, v in ipairs(CLASS_ORDER) do
							t39.invoke("Class", "collectStar", v)
						end
					end)
				end
			})
		end)
		v1292("Lobby", "Rewards", function(p353)
			p353:AddToggle("AutoLobbyRewards", {
				Text = "Auto Claim Lobby Rewards",
				Callback = function(p354)
					t32.autoLobbyRewards = p354
					t85.refreshLobby()
				end
			})
			p353:AddButton({
				Text = "Claim Badges",
				Func = function()
					t39.fire("Badge", "ClaimBadges")
				end
			})
			p353:AddButton({
				Text = "Claim Journal Rewards",
				Func = function()
					task.spawn(function()
						for i = 0, 6 do
							t39.fire("Lore", "ClaimLore", i)
							task.wait(0.2)
						end
					end)
				end
			})
			p353:AddButton({
				Text = "Claim Free Revive",
				Func = function()
					t39.fire("FreeRevive", "ClaimFreeRevive")
				end
			})
			p353:AddButton({
				Text = "Claim All Pet Levels",
				Func = function()
					task.spawn(function()
						local v1443 = t82.claimPets()

						if v1443 == nil then
							v398("Lobby", "Pets menu not loaded. Use this in the lobby.")
						elseif v1443 == 0 then
							v398("Lobby", "No pet levels ready to claim.")
						else
							v398("Lobby", "Claimed " .. v1443 .. " pet level" .. (v1443 == 1 and "" or "s") .. ".")
						end
					end)
				end
			})
		end)
		v1292("Performance", "Performance", function(p355)
			p355:AddToggle("FpsCapOn", {
				Text = "FPS Cap",
				Callback = function(p356)
					t32.fpsCapOn = p356

					if not v1285(p356 and (t32.fps or 240) or 0) and p356 then
						v398("Performance", "Your executor does not support FPS cap.")
					end
				end
			})
			p355:AddSlider("FpsValue", {
				Text = "Max FPS",
				Min = 15,
				Max = 360,
				Default = 240,
				Callback = function(p357)
					t32.fps = p357

					if t32.fpsCapOn then
						v1285(p357)
					end
				end
			})
			p355:AddToggle("NoRender", {
				Text = "No Rendering",
				Callback = function(p358)
					pcall(function()
						RunService:Set3dRenderingEnabled(not p358)
					end)
				end
			})
		end)
		v1292("Server", "Server", function(p359)
			p359:AddButton({
				Text = "Rejoin",
				Func = v1284
			})
			p359:AddButton({
				Text = "Server Hop",
				Func = function()
					task.spawn(function()
						if not v1278(false) then
							v398("Server", "No other server found.")
						end
					end)
				end
			})
			p359:AddButton({
				Text = "Join Smallest Server",
				Func = function()
					task.spawn(function()
						if not v1278(true) then
							v398("Server", "No other server found.")
						end
					end)
				end
			})
		end)
		v1292("Server", "Utility", function(p360)
			p360:AddButton({
				Text = "Copy Job Id",
				Func = function()
					if type(setclipboard) == "function" then
						pcall(setclipboard, game.JobId)
						v398("Server", "Job Id copied.")
					end
				end
			})
			p360:AddButton({
				Text = "Reset Character",
				Func = function()
					local v1444 = v443()

					if v1444 then
						v1444.Health = 0
					end
				end
			})
		end)
	end

	task.spawn(function()
		local GameOver = t39.net("GameOver", "Events")
		local GameOver2 = GameOver and GameOver.GameOver

		if GameOver2 then
			local v1447 = v385(GameOver2.connect, GameOver2, function()
				if t32.autoPlayAgain then
					task.delay(3, function()
						t39.fire("GameOver", "VotePlayAgain", true)
					end)
				end
			end)

			if v1447 then
				table.insert(t35, v1447)
			end
		end
	end)
	v390(UserInputService.JumpRequest, function()
		if t32.infJump then
			local v1448 = v443()

			if v1448 then
				v1448:ChangeState(Enum.HumanoidStateType.Jumping)
			end
		end
	end)
	v390(LocalPlayer.Idled, function()
		if t32.antiAfk then
			pcall(function()
				VirtualUser:CaptureController()
				VirtualUser:ClickButton2(Vector2.new())
			end)
		end
	end)
	v390(GuiService.ErrorMessageChanged, function()
		if t32.autoReconnect then
			task.delay(4, v1284)
		end
	end)
	v390(LocalPlayer.CharacterAdded, function()
		t31.busy = nil
		t31.job = nil
		t31.spot = nil
		t31.fishState = "idle"
	end)
	table.insert(NX.unloadHooks, v1286)
	v365:CreateWindow({
		OnUnlocked = v1322
	})
end