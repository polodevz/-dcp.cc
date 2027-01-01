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
	local getupvalues_ = debug.getupvalues or getupvalues
	local setrawmetatable_ = setrawmetatable or debug.setmetatable or setmetatable
	local v7 = filtergc("function", {
		Constants = {
			"gmatch",
			"GetFullName"
		}
	})

	if type(v7) == "function" then
		v7 = { v7 }
	elseif type(v7) ~= "table" then
		v7 = {}
	end

	local n1 = 0

	for _, v in ipairs(v7) do
		local v11 = getupvalues_(v)

		if v11 then
			for _, v2 in pairs(v11) do
				if typeof(v2) == "table" then
					setrawmetatable_(v2, {
						__newindex = function(p1, p2, p3)
							local v14 = ("[Bypass] Blocked detection %* %*"):format(p2, p3)

							warn(v14)
						end
					})
					n1 += 1
				end
			end
		end
	end

	return n1 > 0
end

local v15 = false

for i = 1, 30 do
	local ok, result = pcall(v4)

	if ok and result then
		v15 = true
		print("[Neox Hub] Anti-Cheat Bypassed successfully!")

		break
	else
		task.wait(0.2)
	end
end

if not v15 then
	warn("[Neox Hub] Warning: Anti-cheat function not found yet, proceeding with fallback...")
end

task.wait(0.5)

if not game:IsLoaded() then
	game.Loaded:Wait()
end

local function v19()
	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local UserInputService = game:GetService("UserInputService")
	local HttpService = game:GetService("HttpService")
	local LocalPlayer = Players.LocalPlayer
	local ok, result = pcall(function()
		return getgenv()
	end)
	local _G_ = ok and type(result) == "table" and result or _G

	if type(_G_.NEOX_VOLLEYBOMB_Unload) == "function" then
		pcall(_G_.NEOX_VOLLEYBOMB_Unload)
	end

	local t1 = {
		TITLE = "NEOX HUB - Volley Bomb",
		LOGO = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
		DIR = "NEOX HUB/Volley Bomb",
		Registry = {},
		Toggles = {},
		pickers = {},
		connections = {},
		unloadHooks = {},
		alerts = true,
		alive = true
	}
	local v29 = typeof(readfile) == "function"

	v29 = v29 and typeof(writefile) == "function" and typeof(isfile) == "function" and typeof(isfolder) == "function" and typeof(makefolder) == "function"

	local function v30(p4)
		if not v29 then
			return
		end

		pcall(function()
			if not isfolder("NeoxHub") then
				makefolder("NeoxHub")
			end

			writefile("NeoxHub/WindUI.lua", p4)
		end)
	end
	local function v31(p5)
		if type(p5) == "string" then
			if not (#p5 < 10000) then
				local chunk = loadstring(p5)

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

	if v29 then
		pcall(function()
			if isfile("NeoxHub/WindUI.lua") then
				lua = readfile("NeoxHub/WindUI.lua")
			end
		end)
	end

	local v36 = v31(lua)

	if v36 then
		task.spawn(function()
			task.wait(15)

			local ok2, result2 = pcall(function()
				return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
			end)

			if ok2 and type(result2) == "string" and #result2 > 10000 and result2 ~= lua then
				v30(result2)
			end
		end)
	else
		local v39

		for i = 1, 4 do
			local ok2, result2 = pcall(function()
				return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
			end)
			local v43 = ok2 and v31(result2) or nil

			if v43 then
				v36 = v43
				v30(result2)

				break
			else
				v39 = ok2 and "bad source" or result2

				if i < 4 then
					task.wait(2)
				end
			end
		end

		if not v36 then
			error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v39), 0)
		end
	end

	t1.WindUI = v36
	pcall(function()
		v36:AddTheme({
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
			"Combat",
			"swords",
			"Main"
		},
		{
			"Positioning",
			"move",
			"Main"
		},
		{
			"Abilities",
			"wand-sparkles",
			"Main"
		},
		{
			"Round",
			"trophy",
			"Main"
		},
		{
			"Bounty",
			"target",
			"Main"
		},
		{
			"Player",
			"user",
			"Character"
		},
		{
			"Visuals",
			"eye",
			"Looks"
		},
		{
			"Rewards",
			"gift",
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
		AutoHit = true,
		SmartAim = true,
		AutoPosition = true,
		AutoJumpSpike = true
	}

	local function title(p6)
		local v49 = tostring(p6 or "")

		return t4[v49] or v49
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
		Combat = {
			{
				"Status",
				"activity",
				true
			},
			{
				"Auto Hit",
				"hand",
				true
			},
			{
				"Aimbot",
				"crosshair",
				true
			},
			{
				"Reach",
				"expand",
				true
			}
		},
		Positioning = {
			{
				"Auto Position",
				"footprints",
				true
			},
			{
				"Spikes",
				"zap",
				true
			},
			{
				"Saves",
				"shield",
				true
			}
		},
		Abilities = {
			{
				"Auto Ability",
				"sparkles",
				true
			},
			{
				"Ability Shop",
				"shopping-cart",
				true
			},
			{
				"Cosmetics",
				"palette",
				true
			}
		},
		Round = { {
			"Round",
			"trophy",
			true
		} },
		Bounty = {
			{
				"Bounty Target",
				"crosshair",
				true
			},
			{
				"Bounty Pass",
				"ticket",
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
		Visuals = {
			{
				"Ball",
				"circle-dot",
				true
			},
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
		Rewards = {
			{
				"Rewards",
				"gift",
				true
			},
			{
				"Packs",
				"package-open",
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

	local function v56(p7)
		if p7.obj then
			return p7.obj
		end

		local Server = t1.tabs[p7.tabName] or t1.tabs.Server
		local v58 = t6[p7.tabName .. "/" .. p7.header]

		if not v58 then
			t1.extraOrder += 10
			v58 = {
				order = t1.extraOrder,
				opened = false
			}
		end

		local function v59(p8)
			local ok2, result2 = pcall(function()
				return Server:Section({
					Title = p7.header,
					Icon = p8,
					Box = true,
					BoxBorder = true,
					Opened = v58.opened,
					TextSize = 17
				})
			end)

			if ok2 then
				if type(result2) == "table" then
					if type(result2.Toggle) == "function" then
						return result2
					end
				end
			end

			return nil
		end

		local icon = v58.icon and v59(v58.icon)

		icon = icon or v59(nil)

		if icon then
			pcall(function()
				icon.ElementFrame.LayoutOrder = v58.order
			end)
			p7.obj = icon
		else
			pcall(function()
				Server:Section({
					Title = p7.header
				})
			end)
			p7.obj = Server
		end

		return p7.obj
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
		t7[v] = function(p9, p10)
			local v65 = v56(p9)
			local v66 = v65[v](v65, p10)

			if v == "Button" then
				pcall(function()
					local ButtonIcon = v66.UIElements and v66.UIElements.ButtonIcon

					if ButtonIcon then
						ButtonIcon.Visible = false
					end
				end)
			end

			return v66
		end
	end

	t1.section = function(p11, p12)
		if not t1.tabs[p11] then
			p11 = "Server"
		end

		local v68 = p11 .. "/" .. p12
		local obj = t1.boxes[v68]

		if not obj then
			obj = setmetatable({
				tabName = p11,
				header = p12
			}, t7)
			t1.boxes[v68] = obj
		end

		return obj
	end

	local u70

	t1.tabs = {}
	t1.order = {}

	local t8 = {
		Options = {},
		Toggles = {},
		NX = t1
	}

	local function notify(p13, p14, p15, p16)
		if not t1.alive then
			return
		end

		local v73 = tostring(p14 or "")

		if v73 == "" or not t1.alerts and not p16 then
			return
		end

		pcall(function()
			v36:Notify({
				Title = tostring(p13 or "NEOX HUB"),
				Content = v73,
				Duration = tonumber(p15) or 4,
				Icon = "bell"
			})
		end)
	end

	t1.notify = notify
	t8.Notify = function(p17, p18, p19, p20)
		notify("NEOX HUB", p19, p20)
	end
	t8.T = function(p21, p22)
		return p22
	end

	local function v74(p23)
		local t9 = {}

		if type(p23) == "table" then
			for k, v in pairs(p23) do
				if type(k) == "number" then
					t9[tostring(v)] = true
				elseif v == true then
					t9[tostring(k)] = true
				end
			end
		end

		return t9
	end
	local function v78(p24, p25)
		local t10 = {}
		local v80, v81, v82 = ipairs(p25 or {})

		for _, v in v80, v81, v82 do
			if p24[v] then
				t10[#t10 + 1] = v
			end
		end

		local v85, v86, v87 = pairs(p24)
		local v88 = geniter(v85, v86, v87)

		while true do
			local v89 = table.pack(v88())

			if not v89[1] then
				break
			end

			local v90 = v89[2]

			if v89[3] and not table.find(t10, v90) then
				local exitTo

				repeat
					t10[#t10 + 1] = v90
					exitTo = nil

					while true do
						local v92 = table.pack(v88())

						if not v92[1] then
							break
						end

						v90 = v92[2]

						if v92[3] and not table.find(t10, v90) then
							exitTo = 1

							break
						end
					end
				until exitTo ~= 1

				return t10
			end
		end

		return t10
	end
	local function v93(p26, p27)
		p26.Value = p27

		if p26.building or not p26.Callback then
			return
		end

		local ok2, result2 = pcall(p26.Callback, p27)

		if not ok2 then
			warn("[NEOX HUB] " .. tostring(p26.Idx) .. ": " .. tostring(result2))
		end
	end
	local function v96(p28, p29)
		if p28.Blocked and p29 == true then
			return false
		end

		local v97, v98, v99 = ipairs(p28.Guards)
		local v100 = geniter(v97, v98, v99)
		local v101 = table.pack(v100())

		if not v101[1] then
			return true
		end

		local pcall_ = pcall
		local v103 = v101[3]
		local v104 = p29

		while true do
			local v105, v106 = pcall_(v103, v104)

			if v105 and v106 == false then
				break
			else
				local v107 = table.pack(v100())

				if not v107[1] then
					return true
				end

				pcall_ = pcall
				v103 = v107[3]
				v104 = p29
			end
		end

		return false
	end

	local t11 = {}

	t11.__index = t11
	t11.SetValue = function(p30, p31)
		local Type = p30.Type

		if Type == "Toggle" then
			local v110 = p31 == true

			if not v96(p30, v110) then
				v110 = false
			end

			p30.building = true
			pcall(function()
				p30.element:Set(v110)
			end)
			p30.building = false

			if p30.Value ~= v110 or not p30.Initialized then
				p30.Initialized = true
				v93(p30, v110)
			end
		elseif Type == "Slider" then
			local v111 = math.clamp(tonumber(p31) or p30.Default, p30.Min, p30.Max)

			p30.building = true
			pcall(function()
				p30.element:Set(v111)
			end)
			p30.building = false
			v93(p30, v111)
		elseif Type ~= "Dropdown" then
			local v112 = tostring(p31 or "")

			p30.building = true
			pcall(function()
				p30.element:Set(v112)
			end)
			p30.building = false
			v93(p30, v112)
		elseif p30.Multi then
			local v113 = v74(p31)

			p30.building = true
			pcall(function()
				p30.element:Select(v78(v113, p30.Values))
			end)
			p30.building = false
			v93(p30, v113)
		else
			if type(p31) == "number" then
				p31 = p30.Values[p31]
			end

			if p31 == nil then
				return
			end

			p30.building = true
			pcall(function()
				p30.element:Select(p31)
			end)
			p30.building = false
			v93(p30, p31)
		end
	end
	t11.SetValues = function(p32, p33)
		local values = type(p33) == "table" and p33

		p32.Values = values or {}
		p32.building = true
		pcall(function()
			p32.element:Refresh(p32.Values)
		end)

		if p32.Multi then
			pcall(function()
				p32.element:Select(v78(p32.Value or {}, p32.Values))
			end)
		elseif p32.Value == nil or not table.find(p32.Values, p32.Value) then
			p32.Value = nil
		else
			pcall(function()
				p32.element:Select(p32.Value)
			end)
		end

		p32.building = false
	end
	t11.Refresh = t11.SetValues
	t11.AddGuard = function(p34, p35)
		table.insert(p34.Guards, p35)

		return p34
	end
	t11.OnChanged = function(p36, p37)
		local Callback = p36.Callback

		p36.Callback = function(p38)
			if Callback then
				Callback(p38)
			end

			p37(p38)
		end

		return p36
	end
	t11.AddKeyPicker = function(p39, p40, p41)
		if p39.Type ~= "Toggle" or p39.picker then
			return p39
		end

		local Default = type(p41) == "table" and p41.Default

		p39.picker = {
			text = p39.title .. " Key",
			default = Default or nil,
			toggle = p39,
			key = tostring(p40 or p39.Idx .. "Key")
		}
		t1.pickers[#t1.pickers + 1] = p39.picker

		return p39
	end
	t11.Hide = function(p42)
		p42.Blocked = true

		if p42.Value == true then
			p42.building = true
			pcall(function()
				p42.element:Set(false)
			end)
			p42.building = false
			v93(p42, false)
		end

		if not pcall(function()
			p42.element:Destroy()
		end) then
			pcall(function()
				p42.element:Lock()
			end)
		end

		local box = p42.box

		if box then
			box.count = (box.count or 1) - 1

			if box.count <= 0 and box.obj and box.obj ~= t1.tabs[box.tabName] then
				pcall(function()
					box.obj:Destroy()
				end)
			end
		end

		if t1.Registry[p42.Idx] then
			t1.Registry[p42.Idx] = nil

			local v118 = table.find(t1.order, p42.Idx)

			if v118 then
				table.remove(t1.order, v118)
			end
		end

		if p42.picker then
			local v119 = table.find(t1.pickers, p42.picker)

			if v119 then
				table.remove(t1.pickers, v119)
			end

			p42.picker = nil
		end
	end

	local function v120(p43, p44, p45, p46, p47)
		local idx = tostring(p45)

		p43.Idx = idx
		p43.Type = p44
		p43.Default = p46
		p43.Guards = {}

		if t1.Registry[idx] then
			local n2 = 2

			while t1.Registry[idx .. "#" .. n2] do
				n2 += 1
			end

			idx ..= "#" .. n2
		end

		t1.Registry[idx] = {
			key = idx,
			kind = p44,
			obj = p43,
			default = p46,
			nosave = p47 == true,
			order = #t1.order + 1
		}
		t1.order[#t1.order + 1] = idx
		t8.Options[p43.Idx] = p43

		if p44 == "Toggle" then
			t8.Toggles[p43.Idx] = p43
		end

		return p43
	end

	local t12 = {}

	t12.__index = t12
	t12.AddToggle = function(p48, p49, p50)
		local v124 = p50 or {}
		local obj = setmetatable({
			Value = false,
			Callback = v124.Callback,
			building = true,
			title = title(v124.Text),
			Initialized = true
		}, t11)

		v120(obj, "Toggle", p49, false, v124.NoSave)
		obj.element = p48.tab:Toggle({
			Title = obj.title,
			Value = false,
			Callback = function(p51)
				local value = p51 == true

				if obj.building then
					obj.Value = value

					return
				end

				if value then
					if not v96(obj, true) then
						obj.building = true
						pcall(function()
							obj.element:Set(false)
						end)
						obj.building = false
						obj.Value = false

						return
					end
				end

				v93(obj, value)
			end
		})
		obj.building = false
		obj.box = p48.tab
		p48.tab.count = (p48.tab.count or 0) + 1

		if t5[obj.Idx] then
			obj:AddKeyPicker(obj.Idx .. "Key")
		end

		return obj
	end
	t12.AddCheckbox = t12.AddToggle
	t12.AddSlider = function(p52, p53, p54)
		local v127 = p54 or {}
		local v128 = tonumber(v127.Min) or 0
		local v129 = tonumber(v127.Max) or 100
		local v130 = math.clamp(tonumber(v127.Default) or v128, v128, v129)
		local v131 = tonumber(v127.Rounding) or 0
		local v132 = v131 > 0 and 10 ^ (-v131) or 1
		local obj = setmetatable({
			Value = v130,
			Min = v128,
			Max = v129,
			Callback = v127.Callback,
			building = true,
			title = title(v127.Text)
		}, t11)

		v120(obj, "Slider", p53, v130, v127.NoSave)
		obj.element = p52.tab:Slider({
			Title = obj.title,
			Step = v132,
			Value = {
				Min = v128,
				Max = v129,
				Default = v130
			},
			Callback = function(p55)
				local v134 = tonumber(p55) or v130
				local v135

				if v131 > 0 then
					local v136 = 10 ^ v131

					v135 = math.floor(v134 * v136 + 0.5) / v136
				else
					v135 = math.floor(v134 + 0.5)
				end

				v93(obj, v135)
			end
		})
		obj.building = false
		obj.box = p52.tab
		p52.tab.count = (p52.tab.count or 0) + 1

		return obj
	end
	t12.AddDropdown = function(p56, p57, p58)
		local v137 = p58 or {}
		local Values = type(v137.Values) == "table" and v137.Values

		Values = Values or {}

		local v139 = v137.Multi == true
		local v140 = v139 and {} or nil
		local obj = setmetatable({
			Value = v140,
			Values = Values,
			Multi = v139,
			Callback = v137.Callback,
			building = true,
			title = title(v137.Text)
		}, t11)

		v120(obj, "Dropdown", p57, v139 and v78(v140, Values) or v140, v137.NoSave)
		obj.element = p56.tab:Dropdown({
			Title = obj.title,
			Values = Values,
			Value = v139 and v78(v140, Values) or v140,
			Multi = v139,
			AllowNone = v139 or nil,
			SearchBarEnabled = v137.Searchable == true or #Values > 10 or nil,
			Callback = function(p59)
				if v139 then
					v93(obj, v74(p59))
				else
					if type(p59) == "table" then
						p59 = p59.Title or p59[1]
					end

					v93(obj, p59)
				end
			end
		})
		obj.building = false
		obj.box = p56.tab
		p56.tab.count = (p56.tab.count or 0) + 1

		return obj
	end
	t12.AddInput = function(p60, p61, p62)
		local v142 = p62 or {}
		local v143 = tostring(v142.Default or "")
		local obj = setmetatable({
			Value = v143,
			Callback = v142.Callback,
			building = true,
			title = title(v142.Text)
		}, t11)

		v120(obj, "Input", p61, v143, v142.NoSave)
		obj.element = p60.tab:Input({
			Title = obj.title,
			Value = v143,
			Placeholder = v142.Placeholder or v142.Numeric and "Number" or "",
			Callback = function(p63)
				local v145 = tostring(p63 or "")

				if v142.Numeric then
					if v145 ~= "" then
						if not tonumber(v145) then
							return
						end
					end
				end

				v93(obj, v145)
			end
		})
		obj.building = false
		obj.box = p60.tab
		p60.tab.count = (p60.tab.count or 0) + 1

		return obj
	end

	local function v146(p64, p65)
		local v147 = p65 or {}

		p64.tab.count = (p64.tab.count or 0) + 1

		local v148 = title(v147.Text)
		local Func = v147.Func or v147.Callback

		pcall(function()
			p64.tab:Button({
				Title = v148,
				Callback = function()
					if type(Func) ~= "function" then
						return
					end

					local ok2, result2 = pcall(Func)

					if not ok2 then
						warn("[NEOX HUB] " .. v148 .. ": " .. tostring(result2))
					end
				end
			})
		end)

		return setmetatable({}, {
			__index = {
				AddButton = function(p66, p67)
					return v146(p64, p67)
				end
			}
		})
	end

	t12.AddButton = function(p68, p69)
		return v146(p68, p69)
	end
	t12.AddParagraph = function(p70, p71)
		local v152 = p71 or {}
		local u153
		local u154 = tostring(v152.Content or v152.Desc or "")

		p70.tab.count = (p70.tab.count or 0) + 1
		pcall(function()
			u153 = p70.tab:Paragraph({
				Title = tostring(v152.Title or ""),
				Desc = u154
			})
		end)

		local function v155(p72)
			local v156 = tostring(p72)

			if u153 then
				if v156 ~= u154 then
					u154 = v156
					pcall(function()
						u153:SetDesc(v156)
					end)

					return
				end
			end
		end

		return {
			SetText = function(p73, p74)
				v155(p74)
			end,
			SetDesc = function(p75, p76)
				v155(p76)
			end,
			SetTitle = function(p77, p78)
				if u153 then
					pcall(function()
						u153:SetTitle(tostring(p78))
					end)
				end
			end
		}
	end
	t12.AddLabel = function(p79, p80)
		return p79:AddParagraph({
			Title = tostring(p80 or "")
		})
	end
	t12.AddDivider = function()
	end

	local function v157(p81)
		local v158 = t3[tostring(p81)]

		if v158 then
			return v158[1], v158[2]
		end

		return "Server", title(p81)
	end

	t1.card = function(p82, p83)
		return setmetatable({
			tab = t1.section(p82, p83)
		}, t12)
	end

	local t13 = {}

	t13.__index = t13
	t13.AddLeftGroupbox = function(p84, p85)
		local v160, v161 = v157(p85)

		return t1.card(v160, v161)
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

					local v167 = Api.HookMetamethod(proxy, "__index", function()
						return "hooked"
					end)
					local v168 = type(v167) == "function" and proxy.probe == "hooked" and v167(proxy, "probe") == "plain"

					return v168
				end
			end

			return false
		end,
		Connections = function()
			if not compat.Api.GetConnections then
				return false
			end

			local BindableEvent = Instance.new("BindableEvent")
			local n3 = 0

			local function v171()
				n3 += 1
			end

			local connection = BindableEvent.Event:Connect(v171)
			local v173, v174, v175 = ipairs(compat.Api.GetConnections(BindableEvent.Event))
			local v176 = geniter(v173, v174, v175)
			local v177

			repeat
				local v178 = table.pack(v176())

				if not v178[1] then
					connection:Disconnect()
					BindableEvent:Destroy()

					return n3 == 1
				end

				v177 = v178[3]
			until v177.Function == v171

			local exitTo

			repeat
				pcall(v177.Fire, v177)
				exitTo = nil

				while true do
					local v180 = table.pack(v176())

					if not v180[1] then
						break
					end

					v177 = v180[3]

					if v177.Function == v171 then
						exitTo = 1

						break
					end
				end
			until exitTo ~= 1

			connection:Disconnect()
			BindableEvent:Destroy()

			return n3 == 1
		end
	}

	compat.Caps = setmetatable({}, {
		__index = function(p86, p87)
			local v181 = t15[p87]

			if not v181 then
				return nil
			end

			local thread = coroutine.create(v181)
			local v183, v184 = coroutine.resume(thread)
			local v185 = v183 and coroutine.status(thread) == "dead" and v184 == true

			if coroutine.status(thread) == "suspended" then
				pcall(coroutine.close, thread)
			end

			rawset(p86, p87, v185)

			return v185
		end
	})
	compat.Has = function(p88)
		local v186 = type(p88) == "table" and p88 or { p88 }

		for _, v in ipairs(v186) do
			if not compat.Caps[v] then
				return false, v
			end
		end

		return true
	end
	compat.HookMeta = function(p89, p90, p91)
		if not compat.Caps.Namecall then
			return nil
		end

		local u189 = p91

		pcall(function()
			local v190 = compat.Api.NewCClosure(p91)

			if type(v190) == "function" then
				u189 = v190
			end
		end)

		local ok2, result2 = pcall(compat.Api.HookMetamethod, p89, p90, u189)

		if not ok2 or type(result2) ~= "function" then
			return nil
		end

		local function v193()
			compat.Api.HookMetamethod(p89, p90, result2)
		end

		table.insert(compat.Restores, v193)

		local function v194()
			local v195 = table.find(compat.Restores, v193)

			if not v195 then
				return
			end

			table.remove(compat.Restores, v195)
			pcall(v193)
		end

		return result2, v194
	end
	compat.RestoreAll = function()
		for i = #compat.Restores, 1, -1 do
			pcall(compat.Restores[i])
		end

		table.clear(compat.Restores)
	end

	local function v197(p92)
		if type(p92) == "string" then
			return t8.Options[p92]
		end

		return p92
	end

	compat.NeedCap = function(p93, p94)
		local v198 = v197(p93)

		if type(v198) == "table" and v198.Hide and not compat.Has(p94) then
			v198:Hide()
		end
	end
	compat.Block = function(p95)
		local v199 = v197(p95)

		if type(v199) == "table" then
			if v199.Hide then
				v199:Hide()
			end
		end
	end
	t8.Compat = compat
	table.insert(t1.unloadHooks, compat.RestoreAll)
	t8.Every = function(p96, p97, p98)
		task.spawn(function()
			if t1.alive then
				repeat
					pcall(p98)
					task.wait(p97)
				until not t1.alive
			end
		end)
	end
	t8.OnUnload = function(p99, p100)
		table.insert(t1.unloadHooks, 1, p100)
	end
	t8.Unload = function()
		t1.unload()
	end
	t8.LoadAutoloadConfig = function()
	end

	local function connect(p101, p102)
		local connection = p101:Connect(p102)

		t1.connections[#t1.connections + 1] = connection

		return connection
	end

	t1.connect = connect
	t8.CreateWindow = function(p103, p104)
		pcall(function()
			if type(getthreadidentity) == "function" then
				if type(setthreadidentity) == "function" and getthreadidentity() < 3 then
					setthreadidentity(8)
				end
			end
		end)
		u70 = v36:CreateWindow({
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
		t1.Window = u70
		pcall(function()
			u70:SetToggleKey(Enum.KeyCode.RightControl)
		end)
		pcall(function()
			v36:SetNotificationLower(true)
		end)

		local t16 = {}

		for _, v in ipairs(t2) do
			local v205 = v[3]
			local v206 = u70

			if v205 then
				if t16[v205] == nil then
					local ok2, result2 = pcall(function()
						return u70:Section({
							Title = v205,
							Opened = true
						})
					end)

					t16[v205] = ok2 and type(result2) == "table" and type(result2.Tab) == "function" and result2 or false
				end

				v206 = t16[v205] or u70
			end

			local ok2, result2 = pcall(function()
				return v206:Tab({
					Title = v[1],
					Icon = v[2]
				})
			end)

			if not ok2 or type(result2) ~= "table" then
				ok2, result2 = pcall(function()
					return v206:Tab({
						Title = v[1]
					})
				end)
			end

			if not ok2 or type(result2) ~= "table" then
				result2 = u70:Tab({
					Title = v[1]
				})
			end

			t1.tabs[v[1]] = result2
		end

		pcall(function()
			u70:OnDestroy(function()
				t1.windowGone = true

				if t1.unload then
					t1.unload()
				end
			end)
		end)
		t8.Window = setmetatable({}, t14)

		if type(p104) == "table" and type(p104.OnUnlocked) == "function" then
			local u211 = false

			task.spawn(function()
				local ok2, result2 = pcall(p104.OnUnlocked)

				if not ok2 then
					warn("[NEOX HUB] " .. tostring(result2))
				end

				u211 = true
			end)

			local v214 = os.clock() + 3

			while not u211 do
				if not (os.clock() < v214) then
					break
				end

				task.wait()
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
		local function v216(p105, p106)
			notify(p105, p106, 3, true)
		end

		local t18 = {
			start = os.clock(),
			fps = 0,
			frames = 0,
			fpsAt = 0,
			cache = {},
			PREMIUM_URL = "www.neoxsoftworks.eu/getneox",
			DISCORD = "https://neoxsoftworks.eu/discord",
			genv = function(p107)
				local ok2, result2 = pcall(function()
					return _G_[p107]
				end)
				local v220 = ok2 and result2 or nil

				return v220
			end,
			dur = function(p108)
				local v221 = math.max(0, math.floor(p108))

				if v221 < 60 then
					return v221 .. "s"
				end

				if v221 < 3600 then
					return string.format("%dm %ds", v221 // 60, v221 % 60)
				end

				if v221 < 86400 then
					return string.format("%dh %dm", v221 // 3600, v221 % 3600 // 60)
				end

				return string.format("%dd %dh", v221 // 86400, v221 % 86400 // 3600)
			end
		}

		t18.isPremium = function()
			local neoxKeyType = t18.genv("NEOX_KEY_TYPE")

			return neoxKeyType == "lifetime" or neoxKeyType == "1month"
		end
		t18.keyType = function()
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
		end
		t18.timeLeft = function()
			if t18.genv("NEOX_KEY_IS_LIFETIME") then
				return "Never"
			end

			local neoxKeyExpiry = t18.genv("NEOX_KEY_EXPIRY")

			if type(neoxKeyExpiry) ~= "number" then
				return "Unknown"
			end

			local v225 = math.floor(neoxKeyExpiry - os.time())

			if v225 <= 0 then
				return "Expired"
			end

			return t18.dur(v225)
		end
		t18.expiresOn = function()
			if t18.genv("NEOX_KEY_IS_LIFETIME") then
				return "Never"
			end

			local neoxKeyExpiry = t18.genv("NEOX_KEY_EXPIRY")

			if type(neoxKeyExpiry) == "number" then
				return os.date("%Y-%m-%d %H:%M", neoxKeyExpiry)
			end

			return "Unknown"
		end
		t18.field = function(p109, p110, p111)
			return string.format("<font color=\"rgb(%d,%d,%d)\">%s:</font> %s", math.floor(p111.R * 255), math.floor(p111.G * 255), math.floor(p111.B * 255), p109, tostring(p110))
		end
		t18.copy = function(p112, p113, p114)
			local setclipboard_ = setclipboard or toclipboard

			if type(setclipboard_) == "function" and pcall(setclipboard_, p112) then
				v216("Copied", p113)
			else
				v216("NEOX HUB", p114 or p112)
			end
		end
		t18.put = function(p115, p116, p117)
			if p115 and t18.cache[p116] ~= p117 then
				t18.cache[p116] = p117
				pcall(function()
					p115:SetDesc(p117)
				end)
			end
		end
		t18.executor = "Unknown"
		pcall(function()
			if type(identifyexecutor) == "function" then
				local v228, v229 = identifyexecutor()

				if type(v228) == "string" and v228 ~= "" then
					t18.executor = type(v229) == "string" and v229 ~= "" and v228 .. " " .. v229 or v228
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

		connect(RunService.Heartbeat, function()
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
			local v238 = tostring(game.JobId)

			if #v238 > 18 then
				v238 = string.sub(v238, 1, 18) .. "..."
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
				s2 = tostring(LocalPlayer.AccountAge) .. " days"
			end)

			local User = field("User", LocalPlayer.Name, color3)
			local Executor = field("Executor", t18.executor, color3)
			local Game = field("Game", "Volley Bomb [" .. tostring(game.PlaceId) .. "]", color32)
			local Server = field("Server", v238, color33)
			local Players2 = field("Players", #Players:GetPlayers() .. "/" .. tostring(Players.MaxPlayers), color33)
			local sessionTime = field("Session time", t18.dur(os.clock() - t18.start), color34)
			local keyType = field("Key Type", t18.keyType(), color32)
			local timeLeft = field("Time Left", t18.timeLeft(), color34)
			local expiresOn = field("Expires On", t18.expiresOn(), color33)
			local Usage = field("Usage", type(neoxKeyUsageCount) == "number" and tostring(neoxKeyUsageCount) or "-", color33)
			local Discord = field("Discord", type(neoxKeyDiscord) == "string" and neoxKeyDiscord ~= "" and neoxKeyDiscord or "Not Linked", color32)
			local v256 = field
			local s3 = "HWID"
			local v258 = type(neoxActiveHwid) == "string" and #neoxActiveHwid >= 4 and "****" .. string.sub(neoxActiveHwid, -4) or "Unknown"

			return User .. "\n" .. Executor .. "\n" .. Game .. "\n" .. Server .. "\n" .. Players2 .. "\n" .. sessionTime .. "\n" .. keyType .. "\n" .. timeLeft .. "\n" .. expiresOn .. "\n" .. Usage .. "\n" .. Discord .. "\n" .. v256(s3, v258, color33) .. "\n" .. field("Ping", s1, color3) .. "\n" .. field("FPS", tostring(t18.fps), color3) .. "\n" .. field("Account Age", s2, color33)
		end
		t18.session = Home2:Paragraph({
			Title = "Session",
			Desc = t18.sessionDesc()
		})
		t1.section("Home", "Community"):Button({
			Title = "Copy Discord Invite",
			Callback = function()
				t18.copy(t18.DISCORD, "Discord invite has been copied to your clipboard.", "neoxsoftworks.eu/discord")
			end
		})
		task.spawn(function()
			local exitTo

			while t1.alive do
				task.wait(1)

				if not t1.alive then
					exitTo = 1

					break
				elseif not u70 then
					exitTo = 2

					break
				elseif not u70.Closed then
					exitTo = 3

					break
				end
			end

			if exitTo ~= 1 then
				local exitTo2

				if exitTo == 2 then
					while true do
						pcall(function()
							t18.put(t18.session, "session", t18.sessionDesc())
						end)
						exitTo2 = nil

						while t1.alive do
							task.wait(1)

							if not t1.alive then
								exitTo2 = 1

								break
							elseif not u70 or not u70.Closed then
								exitTo2 = 2

								break
							end
						end

						if exitTo2 == 1 then
							break
						elseif exitTo2 == 2 then
							continue
						end

						break
					end
				elseif exitTo == 3 then
					while true do
						pcall(function()
							t18.put(t18.session, "session", t18.sessionDesc())
						end)
						exitTo2 = nil

						while t1.alive do
							task.wait(1)

							if not t1.alive then
								exitTo2 = 1

								break
							elseif not u70 or not u70.Closed then
								exitTo2 = 2

								break
							end
						end

						if exitTo2 == 1 then
							break
						elseif exitTo2 == 2 then
							continue
						end

						break
					end
				end
			end
		end)
		task.spawn(function()
			if t18.isPremium() then
				return
			end

			task.wait(20)

			local t19 = {}
			local now = os.clock()

			local function v263(p118, p119, p120)
				if t19[p118] then
					return
				end

				t19[p118] = true
				v216(p119, p120 .. "\nCopy the link in Home > Copy Premium Link.")
			end

			while t1.alive do
				local neoxKeyExpiry = t18.genv("NEOX_KEY_EXPIRY")
				local v265 = type(neoxKeyExpiry) == "number" and math.floor(neoxKeyExpiry - os.time()) or nil

				if not v265 or not (v265 > 0) then
					if os.clock() - now >= 1800 then
						v263("play", "Nice Session!", "You've been playing for 30+ minutes. Premium keeps it going all night with no key resets.")
					end

					task.wait(30)
				elseif v265 <= 900 then
					local exitTo

					repeat
						v263("15m", "Key Expiring Soon", "Your free key ends in about " .. math.max(1, math.floor(v265 / 60)) .. " minutes. Premium never stops your session.")
						exitTo = nil

						while true do
							if os.clock() - now >= 1800 then
								v263("play", "Nice Session!", "You've been playing for 30+ minutes. Premium keeps it going all night with no key resets.")
							end

							task.wait(30)

							if not t1.alive then
								break
							end

							local neoxKeyExpiry2 = t18.genv("NEOX_KEY_EXPIRY")

							v265 = type(neoxKeyExpiry2) == "number" and math.floor(neoxKeyExpiry2 - os.time()) or nil

							if not v265 or not (v265 > 0) then
								continue
							end

							if not (v265 <= 900) then
								if v265 <= 3600 then
									v263("60m", "Key Ends In 1 Hour", "Your free key has about 1 hour left. With Premium you never need a new key.")
								end

								continue
							end

							exitTo = 1

							break
						end
					until exitTo ~= 1

					return
				else
					if v265 <= 3600 then
						v263("60m", "Key Ends In 1 Hour", "Your free key has about 1 hour left. With Premium you never need a new key.")
					end

					if os.clock() - now >= 1800 then
						v263("play", "Nice Session!", "You've been playing for 30+ minutes. Premium keeps it going all night with no key resets.")
					end

					task.wait(30)
				end
			end
		end)

		local Settings = t1.card("Settings", "Appearance")
		local t20 = {}

		pcall(function()
			local t21 = {}

			for k, v in pairs(v36:GetThemes()) do
				local v273 = type(k) == "string" and k or type(v) == "string" and v

				v273 = v273 or type(v) == "table" and v.Name or nil

				if not (type(v273) ~= "string" or t21[v273]) then
					t21[v273] = true
					table.insert(t20, v273)
				end
			end
		end)
		table.sort(t20)

		local v274 = table.find(t20, "NEOX")

		if v274 then
			table.remove(t20, v274)
		end

		table.insert(t20, 1, "NEOX")
		Settings:AddDropdown("NX_Theme", {
			Text = "Theme",
			Values = t20,
			Default = 1,
			Callback = function(p121)
				pcall(function()
					v36:SetTheme(p121)
				end)
			end
		})
		Settings:AddToggle("NX_SeeThrough", {
			Text = "See-Through Window",
			Default = false,
			Callback = function(p122)
				pcall(function()
					u70:ToggleTransparency(p122)
				end)
			end
		})
		Settings:AddSlider("NX_MenuScale", {
			Text = "Window Scale",
			Min = 0.7,
			Max = 1.3,
			Default = 1,
			Rounding = 2,
			Callback = function(p123)
				pcall(function()
					u70:SetUIScale(p123)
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
			Callback = function(p124)
				local v276 = Enum.KeyCode[tostring(p124)]

				if v276 then
					pcall(function()
						u70:SetToggleKey(v276)
					end)
				end
			end
		})
		Settings2:AddToggle("NX_HideAlerts", {
			Text = "Hide Pop-up Alerts",
			Default = false,
			Callback = function(p125)
				t1.alerts = not p125
			end
		})

		if #t1.pickers > 0 then
			local Settings3 = t1.card("Settings", "Keybinds")

			for _, picker in ipairs(t1.pickers) do
				local v280 = table.clone(t17)
				local default = type(picker.default) == "string" and picker.default ~= "" and picker.default or "None"

				if not table.find(v280, default) then
					table.insert(v280, 2, default)
				end

				picker.bound = default ~= "None" and default or nil
				Settings3:AddDropdown(picker.key, {
					Text = picker.text,
					Values = v280,
					Default = default,
					Callback = function(p126)
						local bound = p126 and p126 ~= "None" and p126

						picker.bound = bound or nil
					end
				})
			end

			connect(UserInputService.InputBegan, function(p127, p128)
				if not p128 then
					if t1.alive and p127.UserInputType == Enum.UserInputType.Keyboard then
						local Name = p127.KeyCode.Name

						for _, picker in ipairs(t1.pickers) do
							if picker.bound == Name then
								if picker.toggle and not picker.toggle.Blocked then
									picker.toggle:SetValue(not picker.toggle.Value)
								end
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

		local t22 = {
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

		t22.canFiles = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
		t22.ensureFolders = function()
			if type(makefolder) ~= "function" then
				return false
			end

			for _, v in ipairs({
				"NEOX HUB",
				t1.DIR,
				t22.PROFILES
			}) do
				pcall(function()
					if type(isfolder) ~= "function" or not isfolder(v) then
						makefolder(v)
					end
				end)
			end

			return true
		end
		t22.clean = function(p129)
			return (string.gsub(string.gsub(string.gsub(tostring(p129 or ""), "[^%w%-_ ]", ""), "^%s+", ""), "%s+$", ""))
		end
		t22.path = function(p130)
			return t22.PROFILES .. "/" .. p130 .. ".json"
		end
		t22.list = function()
			local t23 = {}

			if type(listfiles) ~= "function" then
				return t23
			end

			local ok2, result2 = pcall(listfiles, t22.PROFILES)

			if not ok2 or type(result2) ~= "table" then
				return t23
			end

			for _, v in ipairs(result2) do
				local v295 = string.match(tostring(v), "([^/\\]+)%.json$")

				if v295 then
					table.insert(t23, v295)
				end
			end

			table.sort(t23)

			return t23
		end

		local function v296(p131)
			local Value = p131.obj.Value

			if p131.kind == "Color" then
				local ok2, result2 = pcall(function()
					return Value:ToHex()
				end)
				local v300 = ok2 and result2 or nil

				return v300
			end

			if p131.kind == "Dropdown" then
				if p131.obj.Multi then
					local t24 = {}
					local pairs_ = pairs
					local v303 = type(Value) == "table" and Value or {}

					for k, v in pairs_(v303) do
						if v then
							t24[#t24 + 1] = tostring(k)
						end
					end

					table.sort(t24)

					return t24
				end
			end

			local kind = type(Value)

			if kind ~= "boolean" then
				if kind ~= "number" and kind ~= "string" then
					return nil
				end
			end

			return Value
		end

		t22.payload = function()
			local t25 = {}

			for _, v in ipairs(t1.order) do
				local v310 = t1.Registry[v]
				local v311 = not v310.nosave and v296(v310) or nil

				if v311 ~= nil then
					t25[v] = {
						kind = v310.kind,
						value = v311
					}
				end
			end

			return t25
		end

		local t26 = {
			Input = 1,
			Dropdown = 2,
			Slider = 3,
			Color = 4,
			Toggle = 5
		}

		t22.apply = function(p132)
			if type(p132) ~= "table" then
				return 0
			end

			local t27 = {}

			for k, v in pairs(p132) do
				local v316 = t1.Registry[k]

				if v316 and not v316.nosave and type(v) == "table" and v.value ~= nil then
					table.insert(t27, {
						entry = v316,
						value = v.value
					})
				end
			end

			table.sort(t27, function(p133, p134)
				local v317 = t26[p133.entry.kind] or 6
				local v318 = t26[p134.entry.kind] or 6

				if v317 == v318 then
					return p133.entry.order < p134.entry.order
				end

				return v317 < v318
			end)

			local n4 = 0

			for _, v in ipairs(t27) do
				if v.entry.obj.Value ~= v.value or type(v.value) == "table" then
					if pcall(function()
						v.entry.obj:SetValue(v.value)
					end) then
						n4 += 1
					end
				else
					n4 += 1
				end
			end

			return n4
		end
		t22.encode = function(p135)
			local ok2, result2 = pcall(function()
				return HttpService:JSONEncode(p135)
			end)
			local v324 = ok2 and result2 or nil

			return v324
		end
		t22.decode = function(p136)
			local ok2, result2 = pcall(function()
				return HttpService:JSONDecode(p136)
			end)
			local v327 = ok2 and result2 or nil

			return v327
		end
		t22.ago = function(p137)
			if not p137 then
				return "never"
			end

			local v328 = math.max(0, math.floor(os.clock() - p137))

			if v328 < 60 then
				return v328 .. "s ago"
			end

			if v328 < 3600 then
				return math.floor(v328 / 60) .. "m ago"
			end

			return math.floor(v328 / 3600) .. "h ago"
		end
		t22.autoName = function()
			if not t22.canFiles then
				return nil
			end

			local ok2, result2 = pcall(isfile, t22.AUTOLOAD)

			if not ok2 or not result2 then
				return nil
			end

			local ok3, result3 = pcall(readfile, t22.AUTOLOAD)
			local v333 = ok3 and t22.clean(result3) or ""

			return v333 ~= "" and v333 or nil
		end
		t22.status = function()
			if not t22.statusRef then
				return
			end

			local v335 = "Current: " .. (t22.current or "none loaded")
			local v336 = "Last saved: " .. t22.ago(t22.savedAt)
			local autoLoad = t22.autoName() or "off"
			local t28 = {
				v335,
				v336,
				"Auto load: " .. autoLoad
			}

			if not t22.canFiles then
				t28 = {
					"Your executor cannot save files.",
					"Use Export / Import with the clipboard instead."
				}
			end

			pcall(function()
				t22.statusRef:SetDesc(table.concat(t28, "\n"))
			end)
		end
		t22.refresh = function(p138)
			if not t22.drop then
				return
			end

			local v338 = t22.list()

			pcall(function()
				t22.drop:Refresh(v338)
			end)

			if p138 and table.find(v338, p138) then
				t22.selected = p138
				pcall(function()
					t22.drop:Select(p138)
				end)
			end
		end
		t22.save = function(p139, p140)
			local v339 = t22.clean(p139)

			if v339 == "" then
				v216("Config", "Type a config name first.")

				return false
			end

			local v340 = t22.encode(t22.payload())

			if t22.canFiles and v340 then
				if t22.ensureFolders() and pcall(writefile, t22.path(v339), v340) then
					local now = os.clock()

					t22.current = v339
					t22.savedAt = now
					t22.savedText = v340

					if not p140 then
						v216("Config Saved", "Saved as \"" .. v339 .. "\".")
					end

					t22.refresh(v339)
					t22.status()

					return true
				end
			end

			v216("Save Failed", t22.canFiles and "Could not write the config file." or "Your executor does not support saving files.")

			return false
		end
		t22.load = function(p141, p142)
			local v342 = t22.clean(p141)
			local ok2, result2 = pcall(readfile, t22.path(v342))
			local v345 = ok2 and t22.decode(result2) or nil

			if type(v345) ~= "table" then
				if not p142 then
					v216("Load Failed", "Could not read \"" .. v342 .. "\".")
				end

				return false
			end

			local v346 = t22.apply(v345)

			t22.current = v342
			t22.savedText = t22.encode(t22.payload())

			if not p142 then
				v216("Config Loaded", "\"" .. v342 .. "\": applied " .. v346 .. " settings.")
			end

			t22.status()

			return true, v346
		end

		local function v347()
			if t22.selected then
				return true
			end

			v216("Config", "Pick a config in Select Config first.")

			return false
		end

		t22.statusRef = t1.section("Config", "Status"):Paragraph({
			Title = "Profile Status",
			Desc = ""
		})

		local Config = t1.section("Config", "My Configs")

		t22.drop = Config:Dropdown({
			Title = "Select Config",
			Values = t22.list(),
			Value = nil,
			Callback = function(p143)
				local v349 = type(p143) == "table" and p143[1] or p143

				t22.selected = v349 and t22.clean(v349) or nil
			end
		})
		Config:Input({
			Title = "Config Name",
			Value = "",
			Placeholder = "e.g. Main",
			Callback = function(p144)
				t22.typed = tostring(p144 or "")
			end
		})
		Config:Button({
			Title = "Save As New / Update",
			Callback = function()
				local selected = t22.clean(t22.typed)

				if selected == "" then
					selected = t22.selected or ""
				end

				t22.save(selected)
			end
		})
		Config:Button({
			Title = "Load Selected",
			Callback = function()
				if v347() then
					t22.load(t22.selected)
				end
			end
		})
		Config:Button({
			Title = "Overwrite Selected",
			Callback = function()
				if v347() then
					t22.save(t22.selected)
				end
			end
		})
		Config:Button({
			Title = "Rename Selected",
			Callback = function()
				if not v347() then
					return
				end

				local selected = t22.selected
				local v352 = t22.clean(t22.typed)

				if v352 == "" or v352 == selected then
					v216("Config", "Type the new name in Config Name first.")

					return
				end

				local ok2, result2 = pcall(readfile, t22.path(selected))

				if ok2 and type(result2) == "string" then
					if pcall(writefile, t22.path(v352), result2) then
						if type(delfile) == "function" then
							pcall(delfile, t22.path(selected))
						end

						if t22.autoName() == selected then
							pcall(writefile, t22.AUTOLOAD, v352)
						end

						if t22.current == selected then
							t22.current = v352
						end

						v216("Config", "Renamed to \"" .. v352 .. "\".")
						t22.refresh(v352)
						t22.status()

						return
					end
				end

				v216("Rename Failed", "Could not rename that config.")
			end
		})
		Config:Button({
			Title = "Delete Selected",
			Callback = function()
				if not v347() then
					return
				end

				local selected = t22.selected
				local ok2, result2 = pcall(isfile, t22.path(selected))

				if not t22.canFiles or type(delfile) ~= "function" or not ok2 or not result2 then
					v216("Delete Failed", "Could not delete that config.")

					return
				end

				pcall(delfile, t22.path(selected))

				if t22.autoName() == selected then
					pcall(delfile, t22.AUTOLOAD)
				end

				if t22.current == selected then
					t22.current = nil
				end

				v216("Config", "Deleted \"" .. selected .. "\".")
				t22.selected = nil
				t22.refresh()
				t22.status()
			end
		})

		local Config2 = t1.section("Config", "Automatic")

		Config2:Toggle({
			Title = "Auto Load Selected Config On Start",
			Value = t22.autoName() ~= nil,
			Callback = function(p145)
				if t22.building then
					return
				end

				if p145 and t22.autoName() and not t22.selected and not t22.current then
					return
				end

				if p145 then
					local selected = t22.selected or t22.current

					if not selected then
						v216("Config", "Pick or save a config first, then turn this on.")

						return
					end

					t22.ensureFolders()
					pcall(writefile, t22.AUTOLOAD, selected)
					v216("Config", "\"" .. selected .. "\" will load when the script starts.")
				elseif t22.canFiles and type(delfile) == "function" then
					pcall(delfile, t22.AUTOLOAD)
				end

				t22.status()
			end
		})
		Config2:Toggle({
			Title = "Auto Save Current Config",
			Value = false,
			Callback = function(p146)
				if t22.building then
					return
				end

				t22.autoSave = p146 == true

				if t22.autoSave and not t22.current then
					v216("Config", "Load or save a config first; auto save keeps that one up to date.")
				end
			end
		})

		local Config3 = t1.section("Config", "Clipboard")

		Config3:Button({
			Title = "Export Settings To Clipboard",
			Callback = function()
				local v361 = t22.encode(t22.payload())
				local setclipboard_ = setclipboard or toclipboard

				if v361 then
					if type(setclipboard_) == "function" and pcall(setclipboard_, v361) then
						v216("Exported", "Settings copied to clipboard.")

						return
					end
				end

				v216("Export Failed", "Your executor does not support the clipboard.")
			end
		})
		Config3:Input({
			Title = "Paste Settings",
			Value = "",
			Placeholder = "Paste exported settings here",
			Callback = function(p147)
				t22.importText = tostring(p147 or "")
			end
		})
		Config3:Button({
			Title = "Import Pasted Settings",
			Callback = function()
				local v363 = string.match(tostring(t22.importText or ""), "^%s*(.-)%s*$")

				if v363 == "" then
					v216("Import Failed", "Paste exported settings into the box first.")

					return
				end

				local v364 = t22.decode(v363)

				if type(v364) ~= "table" then
					v216("Import Failed", "That is not valid exported settings.")

					return
				end

				local v365 = t22.apply(v364)

				if v365 ~= 0 then
					v216("Imported", "Applied " .. v365 .. " settings. Save them as a config to keep them.")

					return
				end

				v216("Import Failed", "Nothing in there matched this script.")
			end
		})
		t1.section("Config", "Reset"):Button({
			Title = "Reset All Settings To Default",
			Callback = function()
				if os.clock() - t22.resetArmed > 4 then
					t22.resetArmed = os.clock()
					v216("Reset", "Tap again within 4 seconds to reset every setting to default.")

					return
				end

				t22.resetArmed = 0

				local t29 = {}

				for _, v in ipairs(t1.order) do
					local v369 = t1.Registry[v]

					if not (v369.default == nil or v369.nosave) then
						local default = v369.default

						if v369.kind == "Color" then
							local ok2, result2 = pcall(function()
								return default:ToHex()
							end)

							default = ok2 and result2 or nil
						end

						if default ~= nil then
							t29[v] = {
								kind = v369.kind,
								value = default
							}
						end
					end
				end

				local v373 = t22.apply(t29)

				t22.current = nil
				t22.status()
				v216("Reset", "Reset " .. v373 .. " settings to default.")
			end
		})
		t22.building = false
		t22.status()
		task.spawn(function()
			while t1.alive do
				task.wait(60)

				if not t1.alive then
					break
				end

				if t22.autoSave then
					if t22.current and t22.canFiles then
						local v374 = t22.encode(t22.payload())

						if v374 and v374 ~= t22.savedText then
							t22.save(t22.current, true)
						end
					end
				end

				t22.status()
			end
		end)
		pcall(function()
			u70:SelectTab(1)
		end)
		v216(t1.TITLE, "Loaded Successfully! Press RightControl to hide or show the menu.")
		task.delay(1, function()
			if not t1.alive then
				return
			end

			local v375 = t22.autoName()

			if not v375 then
				return
			end

			local v376, v377 = t22.load(v375, true)

			if v376 then
				t22.refresh(v375)
				v216("Config Auto-Loaded", "\"" .. v375 .. "\": applied " .. tostring(v377) .. " settings.")
			end
		end)
	end
	t1.unload = function()
		if not t1.alive then
			return
		end

		for _, v in ipairs(t1.order) do
			local v380 = t1.Registry[v]

			if v380.kind == "Toggle" and v380.obj.Value == true and v380.default ~= true then
				pcall(function()
					v380.obj:SetValue(false)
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
				u70:Destroy()
			end)
		end

		if _G_.NEOX_VOLLEYBOMB_Unload == t1.unload then
			_G_.NEOX_VOLLEYBOMB_Unload = nil
		end
	end
	_G_.NEOX_VOLLEYBOMB_Unload = t1.unload

	return t8
end

local v385 = v19()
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
local NX = v385.NX
local LocalPlayer = Players.LocalPlayer
local t30 = {
	alive = true,
	startAt = os.clock(),
	hits = 0,
	spikes = 0,
	perfect = 0,
	bumps = 0,
	serves = 0,
	saves = 0,
	spikeUntil = 0,
	serveSeen = nil,
	lastAbility = 0,
	lastDive = 0,
	bcAt = 0,
	lightSaved = nil,
	fxHidden = {},
	noclipParts = {},
	marker = nil,
	dots = {},
	lastAim = "None",
	moneyStart = nil
}
local t31 = {
	autoHit = false,
	autoServe = false,
	serveDelay = 0.6,
	smartAim = false,
	aimSamples = 48,
	focusTarget = nil,
	reach = 0,
	autoPosition = false,
	tpUnder = false,
	returnCenter = false,
	autoJumpSpike = false,
	autoDive = false,
	autoAbility = false,
	abilityPick = nil,
	ballPick = nil,
	explosionPick = nil,
	packPick = nil,
	votePick = nil,
	bountyAim = false,
	autoBountyTier = false,
	autoBountySpin = false,
	autoBoost = false,
	walkSpeed = 16,
	jumpPower = 50,
	infJump = false,
	jumpShockwave = false,
	antiAfk = false,
	autoReconnect = false,
	landingMarker = false,
	trajectory = false,
	ballEsp = false,
	fps = 240,
	fpsCapOn = false
}
local t32 = {}
local t33 = {}
local t34 = {}

local function v403(p148, ...)
	local ok, result, result2, result3 = pcall(p148, ...)

	if ok then
		return result, result2, result3
	end

	return nil
end
local function v408(p149, p150)
	local connection = p149:Connect(p150)

	table.insert(t32, connection)

	return connection
end
local function v410(p151, p152, p153)
	if t33[p151] then
		return
	end

	local t35 = {}

	t33[p151] = t35
	task.spawn(function()
		while t30.alive do
			if t33[p151] == t35 then
				local ok, result = pcall(p153)

				if not ok then
					warn("[NEOX HUB] " .. p151 .. ": " .. tostring(result))
				end

				if t33[p151] == t35 then
					local v414 = type(p152) == "function" and p152() or p152

					if v414 and v414 > 0 then
						task.wait(v414)
					else
						task.wait()
					end

					continue
				end
			end

			break
		end
	end)
end
local function v415(p154)
	t33[p154] = nil
end
local function v416(p155, p156)
	NX.notify(p155, p156, 4)
end
local function v417(p157)
	return Vector3.new(p157.X, 0, p157.Z)
end
local function v418(p158)
	local v419 = tonumber(p158) or 0

	if math.abs(v419) >= 1000000 then
		return string.format("%.2fM", v419 / 1000000)
	end

	if math.abs(v419) >= 1000 then
		return string.format("%.1fK", v419 / 1000)
	end

	return tostring(math.floor(v419))
end

local t36 = {
	path = function(...)
		local v421 = ReplicatedStorage
		local v422, v423, v424 = ipairs({ ... })
		local v425 = geniter(v422, v423, v424)

		while true do
			local v426 = table.pack(v425())

			if not v426[1] then
				break
			end

			local v427 = v426[3]
			local v428 = v421

			if v428 then
				local exitTo

				repeat
					local v430 = v421:FindFirstChild(v427)

					exitTo = nil

					while true do
						v421 = v430

						local v431 = table.pack(v425())

						if not v431[1] then
							break
						end

						v427 = v431[3]
						v430 = v421

						if v430 then
							exitTo = 1

							break
						end
					end
				until exitTo ~= 1

				return v421
			else
				v421 = v428
			end
		end

		return v421
	end,
	module = function(p159)
		if p159 and p159:IsA("ModuleScript") then
			local ok, result = pcall(require, p159)

			if ok then
				return result
			end
		end

		return nil
	end
}

local function v434(p160, ...)
	local t37 = { ... }

	local function v436()
		if t34[p160] == nil then
			t34[p160] = t36.module(t36.path(table.unpack(t37))) or false
		end

		return t34[p160] or nil
	end

	return v436
end

local Ball = v434("Ball", "Shared", "Modules", "Ball")
local AbilityInfo = v434("AbilityInfo", "Data", "Info", "Abilities")
local PackInfo = v434("PackInfo", "Data", "Info", "Packs")
local QuestInfo = v434("QuestInfo", "Data", "Info", "Quests")
local AchievementInfo = v434("AchievementInfo", "Data", "Info", "AchievementConfig")
local TeamInfo = v434("TeamInfo", "Data", "Info", "Teammodes")
local DailyInfo = v434("DailyInfo", "Data", "DailyRewards")

t36.netFolder = function()
	local Packages = t36.path("Packages", "Net")

	if Packages and Packages:FindFirstChild("RE/HitBall") then
		return Packages
	end

	local Packages2 = t36.path("Packages")
	local descendants = Packages2 and Packages2:GetDescendants()

	descendants = descendants or {}

	for _, descendant in ipairs(descendants) do
		if descendant.Name == "RE/HitBall" then
			return descendant.Parent
		end
	end

	return Packages
end
t36.remote = function(p161, p162)
	local v449 = t36.netFolder()

	return v449 and v449:FindFirstChild(p161 .. "/" .. p162)
end
t36.fire = function(p163, ...)
	local re = t36.remote("RE", p163)

	if not re then
		return false
	end

	local v451 = table.pack(...)

	local function v452()
		re:FireServer(table.unpack(v451, 1, v451.n))
	end

	return pcall(v452)
end
t36.invoke = function(p164, ...)
	local rf = t36.remote("RF", p164)

	if not rf then
		return false
	end

	local v454 = table.pack(...)
	local v455 = table.pack(pcall(function()
		return rf:InvokeServer(table.unpack(v454, 1, v454.n))
	end))

	if not v455[1] then
		return false
	end

	return table.unpack(v455, 2, v455.n)
end
t36.data = function()
	if t36.rep and not t36.rep.Destroyed then
		return t36.rep
	end

	local v456 = t36.module(t36.path("Packages", "replion")) or t36.module(t36.path("Packages", "Replion"))
	local v457

	if v456 then
		v457 = v403(function()
			return v456:GetReplion("PlayerData")
		end)

		if not v457 and v456.Client then
			v457 = v403(function()
				return v456.Client:GetReplion("PlayerData")
			end)
		end
	end

	t36.rep = v457

	return v457
end
t36.get = function(p165)
	local v458 = t36.data()

	if not v458 then
		return nil
	end

	local ok, result = pcall(function()
		return v458:Get(p165)
	end)
	local v461 = ok and result or nil

	return v461
end

local function v462(p166)
	if type(getgc) ~= "function" then
		return nil
	end

	local ok, result = pcall(getgc, true)

	if not ok then
		return nil
	end

	for _, v in ipairs(result) do
		if type(v) == "table" and p166(v) then
			return v
		end
	end

	return nil
end

t36.bc = function()
	local bc = t34.bc

	if bc and type(bc._balls) == "table" and next(bc._balls) then
		return bc
	end

	if os.clock() - t30.bcAt < 2 and bc then
		return bc
	end

	t30.bcAt = os.clock()

	local v468 = t36.module(t36.path("Shared", "Controllers", "BallController"))

	if type(v468) == "table" and type(v468._balls) == "table" and next(v468._balls) then
		t34.bc = v468

		return v468
	end

	t34.bc = v462(function(p167)
		return type(rawget(p167, "_balls")) == "table" and rawget(p167, "HitModifiers") ~= nil and rawget(p167, "Focused") ~= nil and next(p167._balls) ~= nil
	end) or v468

	return t34.bc
end
t36.ac = function()
	if t34.ac then
		return t34.ac
	end

	local v469 = t36.module(t36.path("Shared", "Controllers", "AbilityController"))

	if type(v469) == "table" and v469.ActivateEquipped then
		t34.ac = v469
	end

	return t34.ac
end

local function v470()
	return LocalPlayer.Character
end
local function v471()
	local v472 = v470()

	return v472 and v472:FindFirstChild("HumanoidRootPart")
end
local function v473()
	local v474 = v470()

	return v474 and v474:FindFirstChildOfClass("Humanoid")
end
local function v475()
	return LocalPlayer:GetAttribute("InRound") or "Main"
end
local function v476()
	return LocalPlayer:GetAttribute("InRound") ~= nil
end

local t38

t38 = {
	ball = function()
		local v478 = t36.bc()

		if v478 then
			if type(v478._balls) == "table" then
				local v479 = v478._balls[v475()]

				if v479 and v479.State then
					return v478, v479, v479.State
				end

				return v478
			end
		end

		return nil
	end,
	myRole = function()
		return LocalPlayer:GetAttribute("Role")
	end,
	others = function()
		local t39 = {}
		local v481 = t38.myRole()
		local attribute = LocalPlayer:GetAttribute("Team")
		local v483 = v475()

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and player:GetAttribute("InRound") == v483 then
				local HumanoidRootPart = player.Character and player.Character:FindFirstChild("HumanoidRootPart")

				if HumanoidRootPart then
					table.insert(t39, {
						name = player.DisplayName,
						user = player.Name,
						model = player.Character,
						pos = HumanoidRootPart.Position,
						enemy = not (v481 ~= nil and player:GetAttribute("Role") == v481 or attribute ~= nil and player:GetAttribute("Team") == attribute)
					})
				end
			end
		end

		for _, v in ipairs(CollectionService:GetTagged("Bot")) do
			if v:IsDescendantOf(workspace) then
				if v:GetAttribute("Arena") == v483 then
					local v489 = v403(function()
						return v:GetPivot().Position
					end)

					if v489 then
						table.insert(t39, {
							name = v.Name,
							user = v.Name,
							model = v,
							pos = v489,
							enemy = not (v481 ~= nil and v:GetAttribute("Role") == v481),
							bot = true
						})
					end
				end
			end
		end

		return t39
	end
}
t38.zoneInfo = function(p168)
	local v490 = Ball()
	local t40 = {}
	local v492 = v471()

	if v490 then
		if p168 then
			local v493 = v492 and v490.ZoneAt(p168, v492.Position)

			if v493 then
				t40[v493] = {
					kind = "me"
				}
			end

			for _, v in ipairs(t38.others()) do
				local v496 = v490.ZoneAt(p168, v.pos)

				if v496 then
					local v497 = t40[v496]

					if not v497 then
						t40[v496] = {
							kind = v.enemy and "enemy" or "ally",
							pos = v.pos,
							name = v.name,
							user = v.user
						}
					elseif not (v497.kind ~= "enemy" or v.enemy) then
						v497.kind = "ally"
					end
				end
			end

			return t40, v493
		end
	end

	return t40, nil
end
t38.settle = function(p169)
	local v498 = Ball()
	local v499 = p169

	for i = 1, 4 do
		if v499 and v499.Reflect then
			local v501 = v403(v498.Bounce, v499)

			if v501 then
				v499 = v501

				continue
			end
		end

		break
	end

	return v499
end
t38.landing = function(p170, p171)
	local v502 = Ball()

	if v502 and p170 and not p170.Dead and not p170.Magnet then
		if not p170.Tornado then
			local v503 = t38.settle(p170)
			local v504 = v403(v502.At, v503, v503.EndTime)

			if not v504 then
				return nil
			end

			local v505 = p171 and v502.ZoneAt(p171, v504)
			local v506 = v505
			local v507 = true

			if v505 and not v505:GetAttribute("Occupied") then
				v506 = v403(v502.BounceTarget, p171, v504)
				v507 = false
			end

			return v504, v506, v507, v503
		end
	end

	return nil
end

local t41 = {
	score = function(p172, p173, p174, p175, p176, p177, p178, p179)
		local v509 = Ball()
		local ok, result, result2 = pcall(v509.Inside, p174, p175, p177)

		if not ok then
			return -9999
		end

		local ok2, result3 = pcall(v509.Hits[p172], p173.Multipliers, result, result2, p179, p176, {
			Boost = 1
		})

		if ok2 then
			if type(result3) == "table" then
				local v515, v516, v517, v518 = t38.landing(result3, p174)

				if not v515 then
					return -600
				end

				if not v516 then
					return -500
				end

				local v519 = p178[v516]

				if not v519 then
					return 40
				end

				if v519.kind ~= "enemy" then
					return -1000
				end

				local v520 = 300 + (v517 and 120 or 0)

				if v519.pos then
					v520 += math.min((v417(v515) - v417(v519.pos)).Magnitude, 30) * 5
				end

				local v521 = v520 - math.max((v518.EndTime or p179) - p179, 0) * 15

				if t31.focusTarget and (v519.name == t31.focusTarget or v519.user == t31.focusTarget) then
					v521 += 600
				end

				if t31.bountyAim and t30.bountyUser and v519.user == t30.bountyUser then
					v521 += 800
				end

				return v521, v519.name
			end
		end

		return -9999
	end
}

t41.best = function(p180, p181, p182, p183, p184, p185)
	local v522 = t38.zoneInfo(p182)
	local serverTimeNow = workspace:GetServerTimeNow()
	local v524 = p185
	local v525 = math.clamp(math.floor(t31.aimSamples), 8, 96)
	local v526, v527 = t41.score(p180, p181, p182, p183, p184, p185, v522, serverTimeNow)

	for i = 0, v525 - 1 do
		local v529 = i / v525 * math.pi * 2
		local vector3 = Vector3.new(math.cos(v529), 0, math.sin(v529))
		local v531, v532 = t41.score(p180, p181, p182, p183, p184, vector3, v522, serverTimeNow)

		if v526 < v531 then
			v526 = v531
			v524 = vector3
			v527 = v532
		end
	end

	return v524, v526, v527
end

local t42

t42 = {
	try = function(p186)
		local v534 = Ball()
		local v535, v536, v537 = t38.ball()
		local v538 = v470()
		local v539 = v471()
		local Head = v538 and v538:FindFirstChild("Head")

		if not v534 or not v537 or not v539 or not Head or v537.Dead then
			return false
		end

		local serverTimeNow = workspace:GetServerTimeNow()
		local Zones = v536.Zones

		if not Zones then
			return false
		end

		local v543 = v534.Contain(v534.At(v537, serverTimeNow))
		local v544, v545 = v534.Resolve(p186, Head.Position, v543, v534.Jump(v538, v539.Position), v537.Magnet == LocalPlayer)

		if v537.Server ~= (v544 == "Toss" and LocalPlayer or nil) then
			return false
		end

		if serverTimeNow - (v535._lastHit or 0) < v534.Cooldown(v544) then
			return false
		end

		local v546 = v534.ZoneAt(Zones, v539.Position)

		if v546 ~= v534.ZoneAt(Zones, v543) then
			return false
		end

		if v537.HitZone and v537.HitZone == v546 and v537.HitBy ~= LocalPlayer then
			if serverTimeNow - (v537.HitAt or 0) < v534.TeamCooldown then
				return false
			end
		end

		local Position = v539.Position
		local v548 = v534.Reach(v544, Position, v538)
		local v549, Unit, v551, v552, v553, t43, pairs_, HitModifiers, ok, result, result2, ok2, result3, re

		if v534.InRange(v544, v548, v543) then
			if not v534.CanTouch(v537, v546) then
				return false
			end

			v549 = v539.CFrame.LookVector * Vector3.new(1, 0, 1)

			local Unit2 = v549.Magnitude > 0 and v549.Unit or Vector3.new(0, 0, 1)

			Unit = Unit2

			if t31.smartAim and v544 ~= "Toss" then
				v551, v552, v553 = t41.best(v544, v537, Zones, v543, v545, Unit)

				if v551 then
					Unit = v551.Unit

					local v564 = v553 or "?"

					t30.lastAim = v564 .. " (" .. math.floor(v552) .. ")"
				end
			end

			t43 = {
				Boost = 1
			}
			pairs_ = pairs
			HitModifiers = v535.HitModifiers or {}

			for k in pairs_(HitModifiers) do
				pcall(k, v544, t43)
			end

			ok, result, result2 = pcall(v534.Inside, Zones, v543, Unit)

			if not ok then
				return false
			end

			ok2, result3 = pcall(v534.Hits[v544], v537.Multipliers, result, result2, serverTimeNow, v545, t43)

			if not ok2 or type(result3) ~= "table" then
				return false
			end

			result3.Trail = t43.Trail
			result3.Serve = v537.Toss
			result3.Kind = v544
			v535._lastHit = serverTimeNow
			pcall(v535.SetState, v535, result3)
			re = t36.remote("RE", "HitBall")

			if not re then
				return false
			end

			re:FireServer(v544, Unit, Position, serverTimeNow, nil)
			pcall(function()
				v535._balls[v475()].HitTween:Play()
			end)

			if v544 == "Spike" then
				local pcall_ = pcall
				local ShowSpikeRating = v535.ShowSpikeRating
				local v568 = v535
				local v569 = v539
				local v570 = v545 or 0

				pcall_(ShowSpikeRating, v568, v569, v570)
				t30.spikes += 1

				local v571 = v545 or 0

				if v571 >= 0.9 then
					t30.perfect += 1
				end
			elseif v544 == "Toss" then
				t30.serves += 1
			else
				t30.bumps += 1
			end

			t30.hits += 1

			return true
		end

		if not (t31.reach <= 0) then
			if v544 ~= "Toss" then
				local v572 = v543 - v548
				local v573 = v572.Magnitude - (v534.Ranges[v544] + v534.Radius) + 0.4

				if t31.reach < v573 then
					return false
				end

				local v574 = Position + v572.Unit * v573

				if v534.ZoneAt(Zones, v574) ~= v546 then
					return false
				end

				Position = v574

				if not v534.InRange(v544, v534.Reach(v544, Position, v538), v543) then
					return false
				end

				if not v534.CanTouch(v537, v546) then
					return false
				end

				v549 = v539.CFrame.LookVector * Vector3.new(1, 0, 1)
				Unit = v549.Magnitude > 0 and v549.Unit or Vector3.new(0, 0, 1)

				if t31.smartAim and v544 ~= "Toss" then
					v551, v552, v553 = t41.best(v544, v537, Zones, v543, v545, Unit)

					if v551 then
						Unit = v551.Unit
						t30.lastAim = (v553 or "?") .. " (" .. math.floor(v552) .. ")"
					end
				end

				t43 = {
					Boost = 1
				}
				pairs_ = pairs
				HitModifiers = v535.HitModifiers or {}

				for k in pairs_(HitModifiers) do
					pcall(k, v544, t43)
				end

				ok, result, result2 = pcall(v534.Inside, Zones, v543, Unit)

				if not ok then
					return false
				end

				ok2, result3 = pcall(v534.Hits[v544], v537.Multipliers, result, result2, serverTimeNow, v545, t43)

				if not ok2 or type(result3) ~= "table" then
					return false
				end

				result3.Trail = t43.Trail
				result3.Serve = v537.Toss
				result3.Kind = v544
				v535._lastHit = serverTimeNow
				pcall(v535.SetState, v535, result3)
				re = t36.remote("RE", "HitBall")

				if not re then
					return false
				end

				re:FireServer(v544, Unit, Position, serverTimeNow, nil)
				pcall(function()
					v535._balls[v475()].HitTween:Play()
				end)

				if v544 == "Spike" then
					pcall(v535.ShowSpikeRating, v535, v539, v545 or 0)
					t30.spikes += 1

					if (v545 or 0) >= 0.9 then
						t30.perfect += 1
					end
				elseif v544 == "Toss" then
					t30.serves += 1
				else
					t30.bumps += 1
				end

				t30.hits += 1

				return true
			end
		end

		return false
	end,
	step = function()
		local v576 = Ball()
		local v577, v578, v579 = t38.ball()
		local v580 = v471()
		local v581 = v473()

		if v576 and v579 then
			if not v579.Dead and v580 and v581 and not (v581.Health <= 0) then
				if v577._diving then
					return
				end

				if v579.Server == LocalPlayer then
					if t31.autoServe then
						t30.serveSeen = t30.serveSeen or os.clock()

						if t31.serveDelay <= os.clock() - t30.serveSeen and t42.try("Toss") then
							t30.serveSeen = nil
						end
					end

					return
				end

				t30.serveSeen = nil

				if v579.Server ~= nil or not t31.autoHit then
					return
				end

				local Zones = v578.Zones

				if not Zones then
					return
				end

				local serverTimeNow = workspace:GetServerTimeNow()
				local v584 = v576.Contain(v576.At(v579, serverTimeNow))
				local v585 = v576.ZoneAt(Zones, v580.Position)

				if not v585 or v576.ZoneAt(Zones, v584) ~= v585 then
					return
				end

				if v581.FloorMaterial ~= Enum.Material.Air then
					if os.clock() < t30.spikeUntil and t31.autoJumpSpike and v584.Y - v576.Ground(v584).Y > 5 then
						return
					end

					t42.try("Bump")

					return
				end

				local v586 = v470()
				local v587 = v586

				if v587 then
					local Head = v586:FindFirstChild("Head")

					if (Head and select(1, v576.Resolve("Spike", Head.Position, v584, v576.Jump(v586, v580.Position), v579.Magnet == LocalPlayer))) ~= "Spike" then
						if not t31.autoJumpSpike or not (v580.AssemblyLinearVelocity.Y > 1) then
							t42.try("Bump")

							return
						end

						if v584.Y - v576.Ground(v584).Y > 5 then
							return
						end

						t42.try("Bump")

						return
					end
				elseif v587 ~= "Spike" then
					if t31.autoJumpSpike and v580.AssemblyLinearVelocity.Y > 1 and v584.Y - v576.Ground(v584).Y > 5 then
						return
					end

					t42.try("Bump")

					return
				end

				t42.try("Spike")

				return
			end
		end
	end
}

local t44

t44 = {
	intercept = function(p187, p188, p189, p190)
		local v590 = Ball()
		local serverTimeNow = workspace:GetServerTimeNow()
		local v592 = t38.settle(p187)
		local v593 = math.min(v592.EndTime or serverTimeNow, serverTimeNow + 6)
		local v594 = serverTimeNow

		while v594 <= v593 do
			local v595 = v590.At(v592, v594)

			if v590.ZoneAt(p188, v595) == p189 and v590.VelocityAt(v592, v594).Y <= 0 and v595.Y <= p190 + 3 then
				return v595, v594 - serverTimeNow
			end

			v594 += 0.05
		end

		local v596 = v590.At(v592, v592.EndTime)

		if v590.ZoneAt(p188, v596) == p189 then
			return v596, (v592.EndTime or serverTimeNow) - serverTimeNow
		end

		return nil
	end,
	clampZone = function(p191, p192, p193)
		local v597 = p191.CFrame:PointToObjectSpace(p192)
		local v598 = p191.Size.X / 2 - p193
		local v599 = p191.Size.Z / 2 - p193

		return p191.CFrame:PointToWorldSpace(Vector3.new(math.clamp(v597.X, -v598, v598), v597.Y, math.clamp(v597.Z, -v599, v599)))
	end,
	step = function()
		local v600 = Ball()
		local v601, v602, v603 = t38.ball()
		local v604 = v471()
		local v605 = v473()
		local v606 = v470()
		local Head = v606 and v606:FindFirstChild("Head")

		if not v600 or not v603 or v603.Dead or not v604 or not v605 or not Head or not v602.Zones or v605.Health <= 0 then
			return
		end

		if not v601._diving then
			if not (v603.Server == LocalPlayer or v603.Magnet) then
				local Zones = v602.Zones
				local v609 = v600.ZoneAt(Zones, v604.Position)

				if not v609 then
					return
				end

				local v610 = t44.intercept(v603, Zones, v609, Head.Position.Y)

				if v610 then
					local v611 = t44.clampZone(v609, v610, 1.2)
					local vector3 = Vector3.new(v611.X, v604.Position.Y, v611.Z)

					if (v417(vector3) - v417(v604.Position)).Magnitude < 1.2 then
						return
					end

					if t31.tpUnder then
						v604.CFrame = CFrame.new(vector3) * (v604.CFrame - v604.CFrame.Position)
					else
						v605:MoveTo(vector3)
					end
				elseif t31.returnCenter then
					local vector3 = Vector3.new(v609.Position.X, v604.Position.Y, v609.Position.Z)

					if (v417(vector3) - v417(v604.Position)).Magnitude > 3 then
						v605:MoveTo(vector3)
					end
				end

				return
			end
		end
	end
}

local t45 = {
	step = function()
		local v615 = Ball()
		local v616, v617, v618 = t38.ball()
		local v619 = v471()
		local v620 = v473()
		local v621 = v470()
		local Head = v621 and v621:FindFirstChild("Head")

		if not v615 or not v618 or v618.Dead or not v619 or not v620 or not Head or not v617.Zones then
			return
		end

		if v616._diving or os.clock() < t30.spikeUntil or v620.FloorMaterial == Enum.Material.Air then
			return
		end

		if v618.Server ~= nil then
			return
		end

		local Zones = v617.Zones
		local v624 = v615.ZoneAt(Zones, v619.Position)

		if not v624 then
			return
		end

		local JumpPower = v620.UseJumpPower and v620.JumpPower or math.sqrt(2 * workspace.Gravity * v620.JumpHeight)

		if JumpPower <= 0 then
			return
		end

		local v626 = JumpPower / workspace.Gravity
		local serverTimeNow = workspace:GetServerTimeNow()
		local v628 = v615.Ranges.Spike + v615.Radius + math.max(t31.reach, 0) * 0.8

		for _, v in ipairs({
			0.75,
			0.9,
			1,
			1.12,
			1.25
		}) do
			local v631 = v626 * v
			local v632 = v615.At(v618, serverTimeNow + v631)

			if v615.ZoneAt(Zones, v632) ~= v624 then
				continue
			end

			local v633 = Head.Position + Vector3.new(0, JumpPower * v631 - 0.5 * workspace.Gravity * v631 * v631, 0)
			local v634 = v632.Y - v633.Y

			if v634 >= -0.3 and v634 <= v615.SpikeSweetSpot + 1.5 and (v632 - v633).Magnitude <= v628 then
				t30.spikeUntil = os.clock() + v626 * 1.8
				v620.Jump = true
				v620:ChangeState(Enum.HumanoidStateType.Jumping)

				return
			end
		end
	end
}
local t46 = {
	keyFor = function(p194, p195)
		local v636 = t36.get({
			"Settings",
			p194
		})
		local Key = type(v636) == "table" and v636.Key or p195
		local ok, result = pcall(function()
			return Enum.KeyCode[Key]
		end)

		if not ok or not result then
			return Enum.KeyCode[p195]
		end

		return result
	end
}

t46.press = function(p196, p197)
	local v640 = t46.keyFor(p196, p197)

	if UserInputService:GetFocusedTextBox() then
		return false
	end

	return (pcall(function()
		local VirtualInputManager = game:GetService("VirtualInputManager")

		VirtualInputManager:SendKeyEvent(true, v640, false, game)
		task.wait()
		VirtualInputManager:SendKeyEvent(false, v640, false, game)
	end))
end

local t47 = {
	step = function()
		local v643 = Ball()
		local v644 = t36.ac()
		local v645, v646, v647 = t38.ball()
		local v648 = v471()
		local v649 = v473()
		local v650 = v470()
		local Head = v650 and v650:FindFirstChild("Head")

		if not v643 or not v644 or not v647 or v647.Dead or not v648 or not v649 or not Head or not v646.Zones then
			return
		end

		if not v645._diving and v647.Server == nil then
			if v649.FloorMaterial ~= Enum.Material.Air and not (os.clock() - t30.lastDive < 0.8) then
				local Zones = v646.Zones
				local v653 = v643.ZoneAt(Zones, v648.Position)

				if not v653 then
					return
				end

				local v654, v655 = t44.intercept(v647, Zones, v653, Head.Position.Y)

				if not v654 or not v655 then
					return
				end

				local Magnitude = (v417(v654) - v417(v648.Position)).Magnitude
				local v657 = v643.Ranges.Bump + v643.Radius + math.max(t31.reach, 0)

				if Magnitude <= v657 or Magnitude > 30 then
					return
				end

				local v658 = (Magnitude - v657) / math.max(v649.WalkSpeed, 1)

				if v655 > 0.55 or v658 < v655 then
					return
				end

				v648.CFrame = CFrame.lookAt(v648.Position, v648.Position + v417(v654 - v648.Position).Unit)
				t30.lastDive = os.clock()

				if t46.press("Dive", "E") then
					t30.saves += 1
				elseif not t30.diveWarned then
					t30.diveWarned = true
					v416("Auto Dive", "Your executor can't send key presses, so Auto Dive can't run safely.")
				end

				return
			end
		end
	end
}
local t48 = {
	equipped = function()
		return t36.get("EquippedAbility")
	end
}

t48.step = function()
	local v660 = t36.ac()
	local v661 = t48.equipped()

	if v660 and v661 then
		if v476() then
			local v662 = t36.module(t36.path("Shared", "Modules", "Abilities", v661))

			if type(v662) ~= "table" or v662.Type == "Passive" then
				return
			end

			local v663 = v403(v660.Remaining, v660, v661)

			if v663 and v663 > 0 then
				return
			end

			local v664 = Ball()
			local _, v666, v667 = t38.ball()
			local v668 = v471()

			if not v664 or not v667 or v667.Dead or not v668 or not v666.Zones then
				return
			end

			local Zones = v666.Zones
			local v670 = v664.ZoneAt(Zones, v668.Position)

			if not v670 then
				return
			end

			local serverTimeNow = workspace:GetServerTimeNow()
			local v672 = v664.ZoneAt(Zones, v664.At(v667, serverTimeNow))
			local _, v674 = t38.landing(v667, Zones)

			if v672 == v670 or v674 == v670 or v667.Server == LocalPlayer then
				local v675 = t36.module(t36.path("Shared", "Utils", "AbilityUtils"))

				if v675 and v675.UsedUp and v403(v675.UsedUp, LocalPlayer, v661) then
					return
				end

				pcall(v660.ActivateEquipped, v660)
			end

			return
		end
	end
end

local function v676(p198, p199)
	local t49 = {}

	if type(p198) == "table" then
		for k, v in pairs(p198) do
			if type(k) == "string" and (not p199 or p199(k, v)) then
				table.insert(t49, k)
			end
		end
	end

	table.sort(t49)

	return t49
end
local function v680(p200)
	local t50 = {}
	local v682 = t36.get("Owned" .. p200)

	if type(v682) == "table" then
		for k, v in pairs(v682) do
			if type(k) == "string" and v then
				table.insert(t50, k)
			elseif type(v) == "string" then
				table.insert(t50, v)
			end
		end
	end

	table.sort(t50)

	return t50
end

local t51

t51 = {
	quests = function()
		local v686 = QuestInfo() or {}

		for k in pairs(v686) do
			t36.fire("ClaimQuest", k)
			task.wait(0.15)
		end
	end,
	achievements = function()
		local ClaimedAchievements = t36.get("ClaimedAchievements") or {}
		local v689 = AchievementInfo()

		v689 = v689 or {}

		for _, v in ipairs(v689) do
			local ipairs_ = ipairs
			local Achievements = type(v) == "table" and v.Achievements or {}

			for _, Achievement in ipairs_(Achievements) do
				if Achievement.Id and not ClaimedAchievements[Achievement.Id] and not table.find(ClaimedAchievements, Achievement.Id) then
					t36.fire("ClaimAchievement", Achievement.Id)
					task.wait(0.1)
				end
			end
		end
	end,
	daily = function()
		local ClaimedDailyRewards = t36.get("ClaimedDailyRewards") or {}
		local n5 = 1
		local v698 = DailyInfo() or {}

		for i = n5, #v698 do
			if not table.find(ClaimedDailyRewards, i) then
				t36.fire("ClaimDayReward", i)
				task.wait(0.2)
			end
		end
	end,
	spin = function()
		local v700 = tonumber(t36.get("Spins")) or 0

		if v700 + (tonumber(t36.get("LuckySpins")) or 0) <= 0 then
			return false
		end

		if not t36.invoke("RequestSpin") then
			return false
		end

		task.wait(0.5)
		t36.invoke("RequestRewardFromSpin")

		return true
	end,
	all = function()
		t51.daily()
		t51.quests()
		t51.achievements()
		t36.fire("ClaimLikeReward")
		t51.spin()
	end
}

local t52

t52 = {
	info = function()
		return t36.module(t36.path("Data", "Events", "BountyEvent"))
	end,
	get = function(p201)
		return t36.get({
			"Events",
			"Bounty",
			p201
		})
	end,
	active = function()
		local v702 = t52.info()
		local v703 = v702

		if v703 then
			v703 = workspace:GetServerTimeNow() < (tonumber(v702.EndTime) or 0)
		end

		return v703
	end,
	nextTier = function()
		local v704 = t52.info()
		local v705 = (tonumber(t52.get("Tier")) or 0) + 1

		return v705, v704 and v704.Tiers and v704.Tiers[v705]
	end
}
t52.buyTier = function()
	if not t52.active() then
		return false
	end

	local Skip = t52.get("Skip")

	if type(Skip) == "table" and next(Skip) then
		return false
	end

	local v707, v708 = t52.nextTier()
	local v709 = tonumber(t52.get("Coins")) or 0

	if v708 then
		if (tonumber(v708.Cost) or math.huge) <= v709 then
			t36.fire("ClaimBountyTier", v707)
			task.wait(1)

			return true
		end
	end

	return false
end
t52.freeSpins = function()
	return (tonumber(t52.get("Spins")) or 0) + (tonumber(t52.get("PaidSpins")) or 0)
end
t52.spin = function()
	if not t52.active() or t52.freeSpins() <= 0 then
		return false
	end

	t36.fire("BountySpin")
	task.wait(6)

	return true
end
t52.targetName = function()
	local bountyTarget = t30.bountyTarget

	if typeof(bountyTarget) ~= "Instance" or not bountyTarget.Parent and not bountyTarget:IsA("Player") then
		return nil
	end

	if bountyTarget:IsA("Player") then
		return bountyTarget.DisplayName
	end

	return tostring(bountyTarget:GetAttribute("DisplayName") or bountyTarget.Name)
end
t51.boost = function()
	local v711 = tonumber(t36.get({
		"Boosts",
		"Coins"
	})) or 0
	local v712 = tonumber(t36.get({
		"Boosts",
		"CoinsSeconds"
	})) or 0

	if v711 > 0 and v712 <= 0 then
		t36.fire("UseBoost")
		task.wait(1)

		return true
	end

	return false
end

local t53 = {
	marker = function()
		local marker = t30.marker

		if not marker then
			marker = Instance.new("Part")
			marker.Name = "NeoxLandingMarker"
			marker.Shape = Enum.PartType.Cylinder
			marker.Anchored = true
			marker.CanCollide = false
			marker.CanQuery = false
			marker.CanTouch = false
			marker.Material = Enum.Material.Neon
			marker.Size = Vector3.new(0.3, 7, 7)
			marker.Transparency = 0.35
			marker.Parent = workspace
			t30.marker = marker
		elseif not marker.Parent then
			marker = Instance.new("Part")
			marker.Name = "NeoxLandingMarker"
			marker.Shape = Enum.PartType.Cylinder
			marker.Anchored = true
			marker.CanCollide = false
			marker.CanQuery = false
			marker.CanTouch = false
			marker.Material = Enum.Material.Neon
			marker.Size = Vector3.new(0.3, 7, 7)
			marker.Transparency = 0.35
			marker.Parent = workspace
			t30.marker = marker

			return marker
		end

		return marker
	end,
	dot = function(p202)
		local Part = t30.dots[p202]

		if not Part or not Part.Parent then
			Part = Instance.new("Part")
			Part.Name = "NeoxTrajectory"
			Part.Shape = Enum.PartType.Ball
			Part.Anchored = true
			Part.CanCollide = false
			Part.CanQuery = false
			Part.CanTouch = false
			Part.Material = Enum.Material.Neon
			Part.Size = Vector3.new(0.45, 0.45, 0.45)
			Part.Color = Color3.fromRGB(196, 181, 253)
			Part.Parent = workspace
			t30.dots[p202] = Part
		end

		return Part
	end,
	clearDots = function()
		local v716, v717, v718 = pairs(t30.dots)
		local v719 = geniter(v716, v717, v718)
		local v720 = table.pack(v719())

		if v720[1] then
			local v721 = v720[3]

			while true do
				pcall(function()
					v721:Destroy()
				end)

				local v722 = table.pack(v719())

				if not v722[1] then
					break
				end

				v721 = v722[3]
			end
		end

		table.clear(t30.dots)
	end,
	clearMarker = function()
		if t30.marker then
			pcall(function()
				t30.marker:Destroy()
			end)
			t30.marker = nil
		end
	end
}

t53.step = function()
	local v723 = Ball()
	local _, v725, v726 = t38.ball()

	if v723 then
		if v726 and not v726.Dead and v725 and v725.Zones then
			local Zones = v725.Zones

			if t31.landingMarker then
				local v728, v729 = t38.landing(v726, Zones)
				local v730 = t53.marker()

				if v728 then
					local v731 = t38.zoneInfo(Zones)
					local v732 = v729 and v731[v729]
					local color3 = Color3.fromRGB(255, 220, 60)

					if v732 and v732.kind == "me" then
						color3 = Color3.fromRGB(255, 60, 60)
					elseif v732 and v732.kind == "ally" then
						color3 = Color3.fromRGB(80, 170, 255)
					elseif v732 and v732.kind == "enemy" then
						color3 = Color3.fromRGB(80, 255, 120)
					end

					local v734 = v723.Ground(v728)

					v730.Color = color3
					v730.Transparency = 0.35
					v730.CFrame = CFrame.new(v734 + Vector3.new(0, 0.15, 0)) * CFrame.Angles(0, 0, 1.5707963267948966)
				else
					v730.Transparency = 1
				end
			end

			if t31.trajectory then
				local serverTimeNow = workspace:GetServerTimeNow()
				local v736 = t38.settle(v726)
				local v737 = math.min(v736.EndTime or serverTimeNow, serverTimeNow + 4)

				for i = 1, 24 do
					local v739 = t53.dot(i)
					local v740 = v403(v723.At, v736, serverTimeNow + (v737 - serverTimeNow) * (i / 24))

					if v740 and serverTimeNow < v737 then
						v739.Transparency = 0.2
						v739.Position = v740
					else
						v739.Transparency = 1
					end
				end
			end

			return
		end
	end

	if t30.marker then
		t30.marker.Transparency = 1
	end

	for _, dot in pairs(t30.dots) do
		dot.Transparency = 1
	end
end

local t54 = {
	items = {}
}

t54.mark = function(p203, p204, p205, p206, p207)
	local v744 = p203 .. ":" .. p204
	local v745 = t54.items[v744]

	if not v745 then
		v745 = {
			hl = Instance.new("Highlight")
		}
		v745.hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		v745.hl.FillTransparency = 0.6
		v745.bb = Instance.new("BillboardGui")
		v745.bb.AlwaysOnTop = true
		v745.bb.Size = UDim2.fromOffset(220, 30)
		v745.bb.StudsOffset = Vector3.new(0, 4, 0)
		v745.label = Instance.new("TextLabel")
		v745.label.BackgroundTransparency = 1
		v745.label.Size = UDim2.fromScale(1, 1)
		v745.label.Font = Enum.Font.GothamBold
		v745.label.TextSize = 13
		v745.label.TextStrokeTransparency = 0.4
		v745.label.Parent = v745.bb

		local folder = t54.folder

		if not folder or not folder.Parent then
			folder = Instance.new("Folder")
			folder.Name = "NeoxVolleyEsp"
			folder.Parent = workspace.CurrentCamera or workspace
			t54.folder = folder
		end

		v745.hl.Parent = folder
		v745.bb.Parent = folder
		v745.group = p203
		t54.items[v744] = v745
	end

	v745.seen = true
	v745.hl.Adornee = p205
	v745.hl.FillColor = p207
	v745.hl.OutlineColor = p207

	local Head = p205

	if p205:IsA("Model") then
		Head = p205:FindFirstChild("Head") or p205:FindFirstChild("HumanoidRootPart") or p205.PrimaryPart or p205:FindFirstChildWhichIsA("BasePart", true)
	end

	v745.bb.Adornee = Head
	v745.label.Text = p206
	v745.label.TextColor3 = p207
end
t54.sweep = function(p208)
	for k, item in pairs(t54.items) do
		if item.group == p208 then
			if item.seen then
				item.seen = false
			else
				item.hl:Destroy()
				item.bb:Destroy()
				t54.items[k] = nil
			end
		end
	end
end
t54.clear = function(p209)
	for k, item in pairs(t54.items) do
		if p209 == nil or item.group == p209 then
			item.hl:Destroy()
			item.bb:Destroy()
			t54.items[k] = nil
		end
	end
end

local function v752(p210)
	local v753 = v471()

	return v753 and math.floor((p210 - v753.Position).Magnitude) or 0
end
local function v754(p211)
	if p211 then
		if not t30.lightSaved then
			t30.lightSaved = {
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
	elseif t30.lightSaved then
		for k, v in pairs(t30.lightSaved) do
			pcall(function()
				Lighting[k] = v
			end)
		end

		t30.lightSaved = nil
	end
end
local function v757(p212)
	if p212 then
		for _, descendant in ipairs(workspace:GetDescendants()) do
			if (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Beam") or descendant:IsA("Smoke") or descendant:IsA("Fire") or descendant:IsA("Sparkles")) and descendant.Enabled then
				t30.fxHidden[descendant] = true
				descendant.Enabled = false
			end
		end
	else
		for k in pairs(t30.fxHidden) do
			if k.Parent then
				pcall(function()
					k.Enabled = true
				end)
			end
		end

		table.clear(t30.fxHidden)
	end
end
local function v761(p213)
	local v762 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p213)
	local ok, result = pcall(function()
		return game:HttpGet(v762)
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
local function v767(p214)
	pcall(function()
		TeleportService:TeleportToPlaceInstance(game.PlaceId, p214, LocalPlayer)
	end)
end
local function v768(p215)
	local t55 = {}
	local v770 = v761
	local v771 = p215 and "Asc" or "Desc"

	for _, v in ipairs(v770(v771)) do
		if v.id ~= game.JobId then
			if (v.playing or 0) < (v.maxPlayers or 0) then
				if p215 then
					if not ((v.playing or 0) > 0) then
						continue
					end
				end

				table.insert(t55, v)
			end
		end
	end

	if #t55 == 0 then
		return false
	end

	v767(p215 and t55[1].id or t55[math.random(1, #t55)].id)

	return true
end
local function v774()
	if #Players:GetPlayers() <= 1 then
		pcall(function()
			TeleportService:Teleport(game.PlaceId, LocalPlayer)
		end)
	else
		v767(game.JobId)
	end
end
local function v775(p216)
	if type(setfpscap) ~= "function" then
		return false
	end

	pcall(setfpscap, p216)

	return true
end
local function v776()
	local v777 = v471()
	local v778 = v473()

	if not v777 or not v778 or v778.FloorMaterial == Enum.Material.Air then
		return
	end

	for _, child in ipairs(workspace:GetChildren()) do
		if child.Name ~= "Shockwave" or not child:IsA("BasePart") then
			continue
		end

		local v781 = child.Size.X / 2
		local Magnitude = (v417(child.Position) - v417(v777.Position)).Magnitude

		if v781 - 1 < Magnitude and Magnitude - v781 < 7 then
			v778.Jump = true
			v778:ChangeState(Enum.HumanoidStateType.Jumping)

			return
		end
	end
end
local function v783()
	t30.alive = false
	table.clear(t33)

	for k in pairs(t31) do
		if type(t31[k]) == "boolean" then
			t31[k] = false
		end
	end

	t53.clearDots()
	t53.clearMarker()
	v754(false)
	v757(false)
	t54.clear()

	if t54.folder then
		pcall(function()
			t54.folder:Destroy()
		end)
	end

	local v785 = v473()

	if v785 and t30.walkSet then
		v785.WalkSpeed = 16
	end

	if v785 and t30.jumpSet then
		v785.JumpPower = 50
	end

	pcall(function()
		RunService:Set3dRenderingEnabled(true)
	end)

	for _, v in ipairs(t32) do
		pcall(function()
			v:Disconnect()
		end)
	end

	table.clear(t32)
end
local function v788(p217, p218, p219)
	local v789 = NX.card(p217, p218)
	local ok, result = pcall(p219, v789)

	if not ok then
		warn("[NEOX HUB] " .. p217 .. "/" .. p218 .. ": " .. tostring(result))
		pcall(function()
			v789:AddParagraph({
				Title = "This section hit an error",
				Content = tostring(result)
			})
		end)
	end
end
local function v792(p220, p221, p222, p223, p224, p225)
	local _

	return p220:AddToggle(p221, {
		Text = p222,
		Callback = function(p226)
			if p226 then
				v410(p221, p223, p224)
			else
				v415(p221)
			end

			if p225 then
				p225(p226)
			end
		end
	})
end
local function v797(p227, p228, p229)
	task.spawn(function()
		local v798

		while t30.alive do
			local ok, result = pcall(p228)

			if ok and type(result) == "string" and result ~= v798 then
				v798 = result
				pcall(function()
					p227:SetText(result)
				end)
			end

			task.wait(p229 or 0.5)
		end
	end)
end
local function v801(p230)
	local function v802(p231)
		t31[p230] = p231
	end

	return v802
end
local function v803()
	local t56 = {}

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			table.insert(t56, player.DisplayName)
		end
	end

	table.sort(t56)

	return t56
end
local function v807(p232)
	for _, player in ipairs(Players:GetPlayers()) do
		if player.DisplayName == p232 or player.Name == p232 then
			return player
		end
	end

	return nil
end
local function v810()
	v788("Combat", "Status", function(p233)
		v797(p233:AddParagraph({
			Title = "Live",
			Content = "Updating..."
		}), function()
			local v811 = Ball()
			local _, v813, v814 = t38.ball()
			local moneyStart = tonumber(t36.get("Money")) or 0

			if not t30.moneyStart and moneyStart > 0 then
				t30.moneyStart = moneyStart
			end

			local s4 = "No ball"
			local s5 = "-"
			local s6 = "-"

			if v811 and v814 and v813 then
				local serverTimeNow = workspace:GetServerTimeNow()

				if v814.Dead then
					s4 = "Dead (between points)"
				else
					local v820 = v403(v811.VelocityAt, v814, serverTimeNow)
					local format = string.format
					local s7 = "%s  |  Speed %d"
					local v823 = v814.Server and "Serving: " .. tostring(v814.Server)

					if not v823 then
						v823 = tostring(v814.Kind or "Flying")
					end

					s4 = format(s7, v823, v820 and math.floor(v820.Magnitude) or 0)

					if v813.Zones then
						local v824, v825, v826, v827 = t38.landing(v814, v813.Zones)
						local v828 = t38.zoneInfo(v813.Zones)
						local v829 = v825 and v828[v825]
						local name = v829 and (v829.kind == "me" and "YOU" or v829.name or v829.kind) or "Nobody"

						if v824 then
							if v827 then
								s5 = string.format("%s in %.1fs%s", name, math.max((v827.EndTime or serverTimeNow) - serverTimeNow, 0), v826 and "" or " (bounce)")
							end
						end
					end
				end

				if v814.HitZone then
					s6 = string.format("%d / %d", v814.Hits or 0, v811.GetMaxHits())
				end
			end

			return string.format([[Arena: %s
Ball: %s
Lands On: %s
Touches Used: %s
Hits: %d  (Spikes %d, Perfect %d, Bumps %d, Serves %d)
Dive Saves: %d
Last Aim: %s
Money: %s  (+%s)]], v476() and v475() or "Lobby", s4, s5, s6, t30.hits, t30.spikes, t30.perfect, t30.bumps, t30.serves, t30.saves, t30.lastAim, v418(moneyStart), v418(moneyStart - (t30.moneyStart or moneyStart)))
		end, 0.3)
		p233:AddButton({
			Text = "Reset Stats",
			Func = function()
				t30.hits = 0
				t30.spikes = 0
				t30.perfect = 0
				t30.bumps = 0
				t30.serves = 0
				t30.saves = 0
				t30.moneyStart = nil
			end
		})
	end)
	v788("Combat", "Auto Hit", function(p234)
		v792(p234, "AutoHit", "Auto Hit", 0, t42.step, v801("autoHit"))
		p234:AddToggle("AutoServe", {
			Text = "Auto Serve",
			Callback = function(p235)
				t31.autoServe = p235

				if p235 then
					v410("ServeLoop", 0, function()
						if not t31.autoHit then
							t42.step()
						end
					end)
				else
					v415("ServeLoop")
				end
			end
		})
		p234:AddSlider("ServeDelay", {
			Text = "Serve Delay",
			Min = 0,
			Max = 3,
			Default = 0.6,
			Rounding = 1,
			Callback = v801("serveDelay")
		})
		p234:AddButton({
			Text = "Hit Ball Now",
			Func = function()
				local v831 = v473()
				local v832 = v831 and v831.FloorMaterial == Enum.Material.Air
				local _, _, v835 = t38.ball()

				if v835 and v835.Server == LocalPlayer then
					t42.try("Toss")
				elseif not t42.try(v832 and "Spike" or "Bump") then
					v416("Auto Hit", "Ball is not in your reach right now.")
				end
			end
		})
	end)
	v788("Combat", "Aimbot", function(p236)
		p236:AddToggle("SmartAim", {
			Text = "Smart Aim (Land On Enemies)",
			Callback = v801("smartAim")
		})
		p236:AddSlider("AimSamples", {
			Text = "Aim Precision",
			Min = 8,
			Max = 96,
			Default = 48,
			Callback = v801("aimSamples")
		})

		local FocusTarget = p236:AddDropdown("FocusTarget", {
			Text = "Focus Player",
			Values = v803(),
			Callback = v801("focusTarget")
		})

		p236:AddButton({
			Text = "Refresh Players",
			Func = function()
				FocusTarget:SetValues(v803())
			end
		})
		p236:AddButton({
			Text = "Clear Focus",
			Func = function()
				t31.focusTarget = nil
				FocusTarget:SetValues(v803())
			end
		})
	end)
	v788("Combat", "Reach", function(p237)
		p237:AddSlider("ReachBoost", {
			Text = "Reach Boost (Studs)",
			Min = 0,
			Max = 12,
			Default = 0,
			Rounding = 1,
			Callback = v801("reach")
		})
	end)
	v788("Positioning", "Auto Position", function(p238)
		v792(p238, "AutoPosition", "Auto Move To Ball", 0, t44.step, function(p239)
			t31.autoPosition = p239

			if not p239 then
				local v837 = v473()
				local v838 = v471()

				if v837 and v838 then
					v837:MoveTo(v838.Position)
				end
			end
		end)
		p238:AddToggle("TpUnder", {
			Text = "Teleport Under Ball",
			Callback = v801("tpUnder")
		})
		p238:AddToggle("ReturnCenter", {
			Text = "Return To Square Center",
			Callback = v801("returnCenter")
		})
	end)
	v788("Positioning", "Spikes", function(p240)
		v792(p240, "AutoJumpSpike", "Auto Jump Spike", 0, t45.step, v801("autoJumpSpike"))
	end)
	v788("Positioning", "Saves", function(p241)
		v792(p241, "AutoDive", "Auto Dive Save", 0, t47.step, v801("autoDive"))
	end)
	v788("Abilities", "Auto Ability", function(p242)
		v797(p242:AddParagraph({
			Title = "Equipped",
			Content = "Updating..."
		}), function()
			local v839 = t48.equipped()
			local v840 = t36.ac()
			local v841 = v839 and v840 and v403(v840.Remaining, v840, v839)

			return string.format("Ability: %s\nCooldown: %s", tostring(v839 or "None"), v841 and (v841 > 0 and string.format("%.1fs", v841) or "Ready") or "-")
		end, 0.5)
		v792(p242, "AutoAbility", "Auto Use Ability", 0.15, t48.step, v801("autoAbility"))
		p242:AddButton({
			Text = "Use Ability Now",
			Func = function()
				local v842 = t36.ac()

				if v842 then
					pcall(v842.ActivateEquipped, v842)
				end
			end
		})
	end)
	v788("Abilities", "Ability Shop", function(p243)
		local v843 = v676(AbilityInfo())
		local t57 = {}
		local t58 = {}

		for _, v in ipairs(v843) do
			local v848 = v .. " (" .. v418(AbilityInfo()[v].Price or 0) .. ")"

			t58[v848] = v
			table.insert(t57, v848)
		end

		table.sort(t57, function(p244, p245)
			return ((AbilityInfo()[t58[p244]] or {}).Price or 0) < ((AbilityInfo()[t58[p245]] or {}).Price or 0)
		end)
		p243:AddDropdown("AbilityPick", {
			Text = "Ability",
			Values = t57,
			Callback = function(p246)
				t31.abilityPick = t58[p246]
			end
		})
		p243:AddButton({
			Text = "Buy Ability",
			Func = function()
				if not t31.abilityPick then
					v416("Abilities", "Pick an ability first.")

					return
				end

				t36.fire("BuyAbility", t31.abilityPick)
			end
		})
		p243:AddButton({
			Text = "Equip Ability",
			Func = function()
				if t31.abilityPick then
					t36.fire("EquipAbility", t31.abilityPick)
				end
			end
		})
		p243:AddButton({
			Text = "Buy Best Affordable Ability",
			Func = function()
				local v849 = tonumber(t36.get("Money")) or 0
				local v850
				local Price

				for _, v in ipairs(v843) do
					local v854 = AbilityInfo()[v]

					if not t36.get({
						"OwnedAbilities",
						v
					}) and v854.Price and v854.Price <= v849 and (not Price or Price < v854.Price) then
						Price = v854.Price
						v850 = v
					end
				end

				if v850 then
					t36.fire("BuyAbility", v850)
					task.wait(0.5)
					t36.fire("EquipAbility", v850)
					v416("Abilities", "Bought and equipped " .. v850 .. ".")
				else
					v416("Abilities", "Nothing new you can afford.")
				end
			end
		})
	end)
	v788("Abilities", "Cosmetics", function(p247)
		local BallPick = p247:AddDropdown("BallPick", {
			Text = "Ball Skin",
			Values = v680("Balls"),
			Callback = v801("ballPick")
		})

		p247:AddButton({
			Text = "Equip Ball Skin",
			Func = function()
				if t31.ballPick then
					t36.fire("EquipBall", t31.ballPick)
				end
			end
		})

		local ExplosionPick = p247:AddDropdown("ExplosionPick", {
			Text = "Explosion",
			Values = v680("Explosions"),
			Callback = v801("explosionPick")
		})

		p247:AddButton({
			Text = "Equip Explosion",
			Func = function()
				if t31.explosionPick then
					t36.fire("EquipExplosion", t31.explosionPick)
				end
			end
		})
		p247:AddButton({
			Text = "Refresh Owned",
			Func = function()
				BallPick:SetValues(v680("Balls"))
				ExplosionPick:SetValues(v680("Explosions"))
			end
		})
	end)
	v788("Round", "Round", function(p248)
		v797(p248:AddParagraph({
			Title = "Round Info",
			Content = "Updating..."
		}), function()
			return string.format("Mode: %s  |  Teams: %s\nTouches: %s\nYou: %s  |  AFK: %s", tostring(workspace:GetAttribute("Gamemode") or "-"), tostring(workspace:GetAttribute("Teammode") or "-"), tostring(workspace:GetAttribute("MaxHits") or "-"), v476() and "In " .. v475() or "Lobby", LocalPlayer:GetAttribute("AFK") and "ON" or "OFF")
		end, 1)
		p248:AddDropdown("VotePick", {
			Text = "Team Mode Vote",
			Values = v676(TeamInfo()),
			Callback = v801("votePick")
		})
		p248:AddButton({
			Text = "Vote",
			Func = function()
				if t31.votePick then
					t36.fire("VoteTeammode", t31.votePick)
				end
			end
		})
		v792(p248, "AutoVote", "Auto Vote", 1, function()
			if t31.votePick then
				if workspace:GetAttribute("Voting") then
					if t30.votedFor ~= workspace:GetAttribute("Voting") then
						t30.votedFor = workspace:GetAttribute("Voting")
						t36.fire("VoteTeammode", t31.votePick)
					end
				end
			end
		end)
		p248:AddButton({
			Text = "Toggle AFK Mode",
			Func = function()
				t36.fire("ToggleAFK")
			end
		})
		p248:AddButton({
			Text = "Go To Practice",
			Func = function()
				local GameObjects = workspace:FindFirstChild("GameObjects")
				local EnterPractice = GameObjects and GameObjects:FindFirstChild("EnterPractice", true)
				local v859 = v471()

				if EnterPractice and v859 then
					v859.CFrame = CFrame.new(EnterPractice.Position + Vector3.new(0, 3, 0))
				end
			end
		})
		p248:AddButton({
			Text = "Exit Practice",
			Func = function()
				t36.fire("ExitPractice")
			end
		})
	end)
	v788("Bounty", "Bounty Target", function(p249)
		v797(p249:AddParagraph({
			Title = "Target",
			Content = "Updating..."
		}), function()
			if t52.active() then
				return "Your Target: " .. (t52.targetName() or "None right now (needs 4+ players in a round)") .. "\nReward: +100 Bounty Coins when your target is eliminated" .. "\nSmart Aim Priority: " .. (t31.bountyAim and (t31.smartAim and "ON" or "ON (turn on Smart Aim)") or "OFF")
			end

			return "The Bounty event has ended."
		end, 0.5)
		p249:AddToggle("BountyAim", {
			Text = "Prioritize Bounty Target",
			Callback = v801("bountyAim")
		})
	end)
	v788("Bounty", "Bounty Pass", function(p250)
		v797(p250:AddParagraph({
			Title = "Bounty Pass",
			Content = "Updating..."
		}), function()
			local v860, v861 = t52.nextTier()
			local v862 = t52.info()
			local v863 = v862

			if v863 then
				v863 = math.max(0, (tonumber(v862.EndTime) or 0) - workspace:GetServerTimeNow())
			end

			v863 = v863 or 0

			return "Bounty Coins: " .. v418(t52.get("Coins")) .. "\nNext Tier: " .. (v861 and "#" .. v860 .. " " .. tostring(v861.Name) .. " (" .. v418(v861.Cost) .. " coins)" or "All tiers unlocked") .. "\nFree Spins: " .. v418(t52.freeSpins()) .. "\nEvent Ends In: " .. math.floor(v863 / 86400) .. "d " .. math.floor(v863 % 86400 / 3600) .. "h"
		end, 1)
		v792(p250, "AutoBountyTier", "Auto Unlock Bounty Tiers", 3, t52.buyTier, v801("autoBountyTier"))
		v792(p250, "AutoBountySpin", "Auto Use Free Bounty Spins", 3, t52.spin, v801("autoBountySpin"))
		p250:AddButton({
			Text = "Unlock Next Tier Now",
			Func = function()
				task.spawn(function()
					if not t52.buyTier() then
						v416("Bounty", "Not enough Bounty Coins for the next tier.")
					end
				end)
			end
		})
		p250:AddButton({
			Text = "Use Free Spin Now",
			Func = function()
				task.spawn(function()
					if not t52.spin() then
						v416("Bounty", "No free Bounty spins left.")
					end
				end)
			end
		})
	end)
	v788("Player", "Movement", function(p251)
		v792(p251, "WalkOn", "Walk Speed", 0.2, function()
			local v864 = v473()

			if v864 then
				v864.WalkSpeed = t31.walkSpeed
				t30.walkSet = true
			end
		end, function(p252)
			local v865 = v473()

			if not p252 and v865 and t30.walkSet then
				v865.WalkSpeed = 16
				t30.walkSet = false
			end
		end)
		p251:AddSlider("WalkSpeed", {
			Text = "Walk Speed Value",
			Min = 16,
			Max = 80,
			Default = 16,
			Callback = v801("walkSpeed")
		})
		v792(p251, "JumpOn", "Jump Power", 0.2, function()
			local v866 = v473()

			if v866 then
				v866.UseJumpPower = true
				v866.JumpPower = t31.jumpPower
				t30.jumpSet = true
			end
		end, function(p253)
			local v867 = v473()

			if not p253 and v867 and t30.jumpSet then
				v867.JumpPower = 50
				t30.jumpSet = false
			end
		end)
		p251:AddSlider("JumpPower", {
			Text = "Jump Power Value",
			Min = 50,
			Max = 150,
			Default = 50,
			Callback = v801("jumpPower")
		})
		p251:AddToggle("InfJump", {
			Text = "Infinite Jump",
			Callback = v801("infJump")
		})
	end)
	v788("Player", "Protection", function(p254)
		v792(p254, "JumpShockwave", "Auto Jump Shockwaves", 0, v776, v801("jumpShockwave"))
		p254:AddToggle("AntiAfk", {
			Text = "Anti AFK",
			Callback = v801("antiAfk")
		})
		p254:AddToggle("AutoReconnect", {
			Text = "Auto Reconnect On Kick",
			Callback = v801("autoReconnect")
		})
	end)
	v788("Visuals", "Ball", function(p255)
		p255:AddToggle("LandingMarker", {
			Text = "Landing Prediction",
			Callback = function(p256)
				t31.landingMarker = p256

				if not p256 then
					t53.clearMarker()
				end
			end
		})
		p255:AddToggle("Trajectory", {
			Text = "Ball Trajectory",
			Callback = function(p257)
				t31.trajectory = p257

				if not p257 then
					t53.clearDots()
				end
			end
		})
		v792(p255, "BallEsp", "Ball ESP", 0.2, function()
			local _, v869, v870 = t38.ball()
			local Part = v869 and v869.Part

			if Part and Part.Parent and v870 and not v870.Dead then
				t54.mark("ball", "ball", Part, string.format("BALL  [%dm]", v752(Part.Position)), Color3.fromRGB(255, 90, 90))
			end

			t54.sweep("ball")
		end, function(p258)
			if not p258 then
				t54.clear("ball")
			end
		end)
	end)
	v788("Visuals", "ESP", function(p259)
		v792(p259, "EspEnemies", "Player ESP", 0.3, function()
			for i, v in ipairs(t38.others()) do
				if v.model and v.model.Parent then
					local color3 = v.enemy and Color3.fromRGB(255, 120, 90) or Color3.fromRGB(90, 200, 255)

					t54.mark("players", v.user .. i, v.model, string.format("%s%s  [%dm]", v.name, v.enemy and "" or " (ALLY)", v752(v.pos)), color3)
				end
			end

			t54.sweep("players")
		end, function(p260)
			if not p260 then
				t54.clear("players")
			end
		end)
	end)
	v788("Visuals", "World", function(p261)
		v792(p261, "FullBright", "Full Bright", 1, function()
			v754(true)
		end, function(p262)
			if not p262 then
				v754(false)
			end
		end)
		p261:AddToggle("NoEffects", {
			Text = "Remove Particles",
			Callback = v757
		})
	end)
	v788("Rewards", "Rewards", function(p263)
		p263:AddButton({
			Text = "Claim Everything",
			Func = function()
				task.spawn(function()
					t51.all()
					v416("Rewards", "Claimed everything available.")
				end)
			end
		})
		p263:AddButton({
			Text = "Claim Daily Rewards",
			Func = function()
				task.spawn(t51.daily)
			end
		})
		p263:AddButton({
			Text = "Claim Quests",
			Func = function()
				task.spawn(t51.quests)
			end
		})
		p263:AddButton({
			Text = "Claim Achievements",
			Func = function()
				task.spawn(t51.achievements)
			end
		})
		p263:AddButton({
			Text = "Use Free Spin",
			Func = function()
				task.spawn(function()
					if not t51.spin() then
						v416("Rewards", "No spins left.")
					end
				end)
			end
		})
		v792(p263, "AutoClaim", "Auto Claim Rewards", 60, t51.all)
		v792(p263, "AutoBoost", "Auto Use 2x Cash Boost", 10, t51.boost, v801("autoBoost"))
	end)
	v788("Rewards", "Packs", function(p264)
		local v875 = v676(PackInfo(), function(p265, p266)
			return type(p266) == "table" and p266.Enabled ~= false and tonumber(p266.Price) ~= nil
		end)
		local t59 = {}
		local t60 = {}

		for _, v in ipairs(v875) do
			local v880 = v .. " (" .. v418((PackInfo()[v] or {}).Price or 0) .. ")"

			t60[v880] = v
			table.insert(t59, v880)
		end

		p264:AddDropdown("PackPick", {
			Text = "Pack",
			Values = t59,
			Callback = function(p267)
				t31.packPick = t60[p267]
			end
		})
		p264:AddButton({
			Text = "Open Pack",
			Func = function()
				if not t31.packPick then
					v416("Packs", "Pick a pack first.")

					return
				end

				task.spawn(function()
					t36.invoke("BuyPack", t31.packPick)
				end)
			end
		})
		v792(p264, "AutoPack", "Auto Open Packs", 2, function()
			local packPick = t31.packPick

			if packPick then
				packPick = (PackInfo() or {})[t31.packPick]
			end

			local v882 = tonumber(t36.get("Money")) or 0

			if packPick then
				if (packPick.Price or math.huge) <= v882 then
					t36.invoke("BuyPack", t31.packPick)
				end
			end
		end)
	end)
	v788("Performance", "Performance", function(p268)
		p268:AddToggle("FpsCapOn", {
			Text = "FPS Cap",
			Callback = function(p269)
				t31.fpsCapOn = p269

				if not v775(p269 and (t31.fps or 240) or 0) and p269 then
					v416("Performance", "Your executor does not support FPS cap.")
				end
			end
		})
		p268:AddSlider("FpsValue", {
			Text = "Max FPS",
			Min = 15,
			Max = 360,
			Default = 240,
			Callback = function(p270)
				t31.fps = p270

				if t31.fpsCapOn then
					v775(p270)
				end
			end
		})
		p268:AddToggle("NoRender", {
			Text = "No Rendering",
			Callback = function(p271)
				pcall(function()
					RunService:Set3dRenderingEnabled(not p271)
				end)
			end
		})
	end)
	v788("Server", "Server", function(p272)
		p272:AddButton({
			Text = "Rejoin",
			Func = v774
		})
		p272:AddButton({
			Text = "Server Hop",
			Func = function()
				task.spawn(function()
					if not v768(false) then
						v416("Server", "No other server found.")
					end
				end)
			end
		})
		p272:AddButton({
			Text = "Join Smallest Server",
			Func = function()
				task.spawn(function()
					if not v768(true) then
						v416("Server", "No other server found.")
					end
				end)
			end
		})
	end)
	v788("Server", "Utility", function(p273)
		p273:AddButton({
			Text = "Copy Job Id",
			Func = function()
				if type(setclipboard) == "function" then
					pcall(setclipboard, game.JobId)
					v416("Server", "Job Id copied.")
				end
			end
		})
		p273:AddButton({
			Text = "Reset Character",
			Func = function()
				local v883 = v473()

				if v883 then
					v883.Health = 0
				end
			end
		})
	end)
end

v408(RunService.RenderStepped, function()
	if t31.landingMarker or t31.trajectory then
		pcall(t53.step)
	end
end)
task.spawn(function()
	for i = 1, 30 do
		local re = t36.remote("RE", "Bounty")

		if not re then
			task.wait(2)

			continue
		end

		v408(re.OnClientEvent, function(p274)
			t30.bountyTarget = p274

			if typeof(p274) == "Instance" then
				t30.bountyUser = p274.Name
			else
				t30.bountyUser = nil
			end
		end)

		return
	end
end)
v408(UserInputService.JumpRequest, function()
	if t31.infJump then
		local v886 = v473()

		if v886 then
			v886:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end
end)
v408(LocalPlayer.Idled, function()
	if t31.antiAfk then
		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)
	end
end)
v408(GuiService.ErrorMessageChanged, function()
	if t31.autoReconnect then
		task.delay(4, v774)
	end
end)
v408(LocalPlayer.CharacterAdded, function()
	t30.spikeUntil = 0
	t30.serveSeen = nil
end)
table.insert(NX.unloadHooks, v783)
v385:CreateWindow({
	OnUnlocked = v810
})