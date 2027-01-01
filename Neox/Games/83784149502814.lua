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

	if type(_G_.NEOX_BXNG_Unload) == "function" then
		pcall(_G_.NEOX_BXNG_Unload)
	end

	local t2 = {
		TITLE = "NEOX HUB - BloxNG",
		LOGO = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
		DIR = "NEOX HUB/BloxNG",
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

			if ok2 and type(result2) == "string" and #result2 > 10000 and result2 ~= lua then
				v28(result2)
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
			end

			v37 = ok2 and "bad source" or result2

			if i < 4 then
				task.wait(2)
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
			"Driving",
			"car",
			"Main"
		},
		{
			"Police",
			"siren",
			"Main"
		},
		{
			"Money",
			"dollar-sign",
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
		SpeedBoost = true,
		CarFly = true,
		SkillFarm = true,
		DriveFarm = true,
		AutoGetaway = true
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
		Driving = {
			{
				"Status",
				"activity",
				true
			},
			{
				"Speed",
				"gauge",
				true
			},
			{
				"Car Fly",
				"plane",
				true
			},
			{
				"Protection",
				"shield",
				true
			},
			{
				"Engine",
				"fuel",
				true
			},
			{
				"Traffic",
				"car-front",
				true
			},
			{
				"Instant",
				"zap",
				true
			}
		},
		Police = {
			{
				"Status",
				"activity",
				true
			},
			{
				"Chase",
				"siren",
				true
			},
			{
				"Getaway",
				"rocket",
				true
			},
			{
				"Escape",
				"shield",
				true
			}
		},
		Money = {
			{
				"Overview",
				"coins",
				true
			},
			{
				"Skill Farm",
				"repeat",
				true
			},
			{
				"Drive Farm",
				"route",
				true
			},
			{
				"Rewards",
				"gift",
				true
			},
			{
				"Codes",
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
		Teleport = {
			{
				"Maps",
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
				"ESP",
				"eye",
				true
			},
			{
				"World",
				"sun",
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

		local icon = v56.icon and v57(v56.icon)

		icon = icon or v57(nil)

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

		local v71 = p11
		local v72 = tostring(v71 or "")

		if v72 == "" or not t2.alerts and not p13 then
			return
		end

		pcall(function()
			v34:Notify({
				Title = tostring(p10 or "NEOX HUB"),
				Content = v72,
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

	local function v73(p20)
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
	local function v77(p21, p22)
		local t11 = {}
		local v79 = p22 or {}

		for _, v in ipairs(v79) do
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
	local function v84(p23, p24)
		p23.Value = p24

		if not p23.building then
			if p23.Callback then
				local ok2, result2 = pcall(p23.Callback, p24)

				if not ok2 then
					v4("[NEOX HUB] " .. tostring(p23.Idx) .. ": " .. tostring(result2))
				end

				return
			end
		end
	end
	local function v87(p25, p26)
		if p25.Blocked and p26 == true then
			return false
		end

		local v88, v89, v90 = ipairs(p25.Guards)
		local v91 = geniter(v88, v89, v90)
		local v92 = table.pack(v91())

		if not v92[1] then
			return true
		end

		local v93 = v92[3]

		while true do
			local ok2, result2 = pcall(v93, p26)

			if ok2 and result2 == false then
				break
			end

			local v96 = table.pack(v91())

			if not v96[1] then
				return true
			end

			v93 = v96[3]
		end

		return false
	end

	local t12 = {}

	t12.__index = t12
	t12.SetValue = function(p27, p28)
		local Type = p27.Type

		if Type == "Toggle" then
			local v99 = p28 == true

			if not v87(p27, v99) then
				v99 = false
			end

			p27.building = true
			pcall(function()
				p27.element:Set(v99)
			end)
			p27.building = false

			if not (p27.Value == v99 and p27.Initialized) then
				p27.Initialized = true
				v84(p27, v99)
			end
		elseif Type == "Slider" then
			local v100 = math.clamp(tonumber(p28) or p27.Default, p27.Min, p27.Max)

			p27.building = true
			pcall(function()
				p27.element:Set(v100)
			end)
			p27.building = false
			v84(p27, v100)
		elseif Type ~= "Dropdown" then
			local v101 = tostring(p28 or "")

			p27.building = true
			pcall(function()
				p27.element:Set(v101)
			end)
			p27.building = false
			v84(p27, v101)
		elseif p27.Multi then
			local v102 = v73(p28)

			p27.building = true
			pcall(function()
				p27.element:Select(v77(v102, p27.Values))
			end)
			p27.building = false
			v84(p27, v102)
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
			v84(p27, p28)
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
				p29.element:Select(v77(p29.Value or {}, p29.Values))
			end)
		elseif p29.Value ~= nil and table.find(p29.Values, p29.Value) then
			pcall(function()
				p29.element:Select(p29.Value)
			end)
		else
			p29.Value = nil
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
		t2.pickers[#t2.pickers + 1] = p36.picker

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
			v84(p39, false)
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

			local v105 = table.find(t2.order, p39.Idx)

			if v105 then
				table.remove(t2.order, v105)
			end
		end

		if p39.picker then
			local v106 = table.find(t2.pickers, p39.picker)

			if v106 then
				table.remove(t2.pickers, v106)
			end

			p39.picker = nil
		end
	end

	local function v107(p40, p41, p42, p43, p44)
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
		local v111 = p47

		v111 = v111 or {}

		local obj = setmetatable({
			Value = false,
			Callback = v111.Callback,
			building = true,
			title = title(v111.Text),
			Initialized = true
		}, t12)

		v107(obj, "Toggle", p46, false, v111.NoSave)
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
					if not v87(obj, true) then
						obj.building = true
						pcall(function()
							obj.element:Set(false)
						end)
						obj.building = false
						obj.Value = false

						return
					end
				end

				v84(obj, value)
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
		local v114 = p51 or {}
		local v115 = tonumber(v114.Min) or 0
		local v116 = tonumber(v114.Max) or 100
		local v117 = math.clamp(tonumber(v114.Default) or v115, v115, v116)
		local v118 = tonumber(v114.Rounding) or 0
		local v119 = v118 > 0 and 10 ^ (-v118) or 1
		local obj = setmetatable({
			Value = v117,
			Min = v115,
			Max = v116,
			Callback = v114.Callback,
			building = true,
			title = title(v114.Text)
		}, t12)

		v107(obj, "Slider", p50, v117, v114.NoSave)
		obj.element = p49.tab:Slider({
			Title = obj.title,
			Step = v119,
			Value = {
				Min = v115,
				Max = v116,
				Default = v117
			},
			Callback = function(p52)
				local v121 = tonumber(p52) or v117
				local v122

				if v118 > 0 then
					local v123 = 10 ^ v118

					v122 = math.floor(v121 * v123 + 0.5) / v123
				else
					v122 = math.floor(v121 + 0.5)
				end

				v84(obj, v122)
			end
		})
		obj.building = false
		obj.box = p49.tab
		p49.tab.count = (p49.tab.count or 0) + 1

		return obj
	end
	t13.AddDropdown = function(p53, p54, p55)
		local v124 = p55 or {}
		local Values = type(v124.Values) == "table" and v124.Values or {}
		local v126 = v124.Multi == true
		local v127 = v126 and {} or nil
		local obj = setmetatable({
			Value = v127,
			Values = Values,
			Multi = v126,
			Callback = v124.Callback,
			building = true,
			title = title(v124.Text)
		}, t12)
		local v129 = v107

		v129(obj, "Dropdown", p54, v126 and v77(v127, Values) or v127, v124.NoSave)

		local tab = p53.tab
		local v131 = tab
		local Dropdown = tab.Dropdown
		local t14 = {
			Title = obj.title,
			Values = Values,
			Value = v126 and v77(v127, Values) or v127,
			Multi = v126,
			AllowNone = v126 or nil
		}
		local searchBarEnabled = v124.Searchable == true or #Values > 10

		t14.SearchBarEnabled = searchBarEnabled or nil
		t14.Callback = function(p56)
			if v126 then
				v84(obj, v73(p56))
			else
				if type(p56) == "table" then
					p56 = p56.Title or p56[1]
				end

				v84(obj, p56)
			end
		end
		obj.element = Dropdown(v131, t14)
		obj.building = false
		obj.box = p53.tab
		p53.tab.count = (p53.tab.count or 0) + 1

		return obj
	end
	t13.AddInput = function(p57, p58, p59)
		local v135 = p59 or {}
		local v136 = tostring(v135.Default or "")
		local obj = setmetatable({
			Value = v136,
			Callback = v135.Callback,
			building = true,
			title = title(v135.Text)
		}, t12)

		v107(obj, "Input", p58, v136, v135.NoSave)
		obj.element = p57.tab:Input({
			Title = obj.title,
			Value = v136,
			Placeholder = v135.Placeholder or v135.Numeric and "Number" or "",
			Callback = function(p60)
				local v138 = tostring(p60 or "")

				if v135.Numeric and not (v138 == "" or tonumber(v138)) then
					return
				end

				v84(obj, v138)
			end
		})
		obj.building = false
		obj.box = p57.tab
		p57.tab.count = (p57.tab.count or 0) + 1

		return obj
	end

	local function v139(p61, p62)
		local v140 = p62 or {}

		p61.tab.count = (p61.tab.count or 0) + 1

		local v141 = title(v140.Text)
		local Func = v140.Func or v140.Callback

		pcall(function()
			p61.tab:Button({
				Title = v141,
				Callback = function()
					if type(Func) ~= "function" then
						return
					end

					local ok2, result2 = pcall(Func)

					if not ok2 then
						v4("[NEOX HUB] " .. v141 .. ": " .. tostring(result2))
					end
				end
			})
		end)

		return setmetatable({}, {
			__index = {
				AddButton = function(p63, p64)
					return v139(p61, p64)
				end
			}
		})
	end

	t13.AddButton = function(p65, p66)
		return v139(p65, p66)
	end
	t13.AddParagraph = function(p67, p68)
		local v145 = p68 or {}
		local u146
		local desc = tostring(v145.Content or v145.Desc or "")

		p67.tab.count = (p67.tab.count or 0) + 1
		pcall(function()
			local tab = p67.tab
			local v149 = tab
			local Paragraph = tab.Paragraph
			local t15 = {
				Title = tostring(v145.Title or ""),
				Desc = desc
			}

			u146 = Paragraph(v149, t15)
		end)

		local function v152(p69)
			local v153 = tostring(p69)

			if not u146 or v153 == desc then
				return
			end

			desc = v153
			pcall(function()
				u146:SetDesc(v153)
			end)
		end

		return {
			SetText = function(p70, p71)
				v152(p71)
			end,
			SetDesc = function(p72, p73)
				v152(p73)
			end,
			SetTitle = function(p74, p75)
				if u146 then
					pcall(function()
						u146:SetTitle(tostring(p75))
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

	local function v154(p78)
		local v155 = t4[tostring(p78)]

		if v155 then
			return v155[1], v155[2]
		end

		return "Server", title(p78)
	end

	t2.card = function(p79, p80)
		return setmetatable({
			tab = t2.section(p79, p80)
		}, t13)
	end

	local t16 = {}

	t16.__index = t16
	t16.AddLeftGroupbox = function(p81, p82)
		local v157, v158 = v154(p82)

		return t2.card(v157, v158)
	end
	t16.AddRightGroupbox = t16.AddLeftGroupbox

	local t17 = {}

	t17.__index = t17
	t17.AddTabSection = function()
	end
	t17.AddTab = function()
		return setmetatable({}, t16)
	end
	t17.AddSettingsTab = function()
		return setmetatable({}, t16)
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
	local t18 = {
		Namecall = function()
			local Api = compat.Api

			if not Api.HookMetamethod or not Api.GetNamecallMethod then
				return false
			end

			local proxy = newproxy(true)

			getmetatable(proxy).__index = function()
				return "plain"
			end

			local v164 = Api.HookMetamethod(proxy, "__index", function()
				return "hooked"
			end)
			local v165 = type(v164) == "function" and proxy.probe == "hooked" and v164(proxy, "probe") == "plain"

			return v165
		end,
		Connections = function()
			if not compat.Api.GetConnections then
				return false
			end

			local BindableEvent = Instance.new("BindableEvent")
			local n2 = 0

			local function v168()
				n2 += 1
			end

			local connection = BindableEvent.Event:Connect(v168)

			for _, v in ipairs(compat.Api.GetConnections(BindableEvent.Event)) do
				if v.Function == v168 then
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
			local v172 = t18[p84]

			if not v172 then
				return nil
			end

			local thread = coroutine.create(v172)
			local v174, v175 = coroutine.resume(thread)
			local v176 = v174 and coroutine.status(thread) == "dead" and v175 == true

			if coroutine.status(thread) == "suspended" then
				pcall(coroutine.close, thread)
			end

			rawset(p83, p84, v176)

			return v176
		end
	})
	compat.Has = function(p85)
		local v177 = type(p85) == "table" and p85 or { p85 }

		for _, v in ipairs(v177) do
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

		local u180 = p88

		pcall(function()
			local v181 = compat.Api.NewCClosure(p88)

			if type(v181) == "function" then
				u180 = v181
			end
		end)

		local ok2, result2 = pcall(compat.Api.HookMetamethod, p86, p87, u180)

		if ok2 and type(result2) == "function" then
			local function v184()
				compat.Api.HookMetamethod(p86, p87, result2)
			end

			table.insert(compat.Restores, v184)

			local function v185()
				local v186 = table.find(compat.Restores, v184)

				if not v186 then
					return
				end

				table.remove(compat.Restores, v186)
				pcall(v184)
			end

			return result2, v185
		end

		return nil
	end
	compat.RestoreAll = function()
		for i = #compat.Restores, 1, -1 do
			pcall(compat.Restores[i])
		end

		table.clear(compat.Restores)
	end

	local function v188(p89)
		if type(p89) == "string" then
			return t9.Options[p89]
		end

		return p89
	end

	compat.NeedCap = function(p90, p91)
		local v189 = v188(p90)

		if type(v189) == "table" and v189.Hide and not compat.Has(p91) then
			v189:Hide()
		end
	end
	compat.Block = function(p92)
		local v190 = v188(p92)

		if type(v190) == "table" then
			if v190.Hide then
				v190:Hide()
			end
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
			if type(getthreadidentity) == "function" then
				if type(setthreadidentity) == "function" and getthreadidentity() < 3 then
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

		local t19 = {}

		for _, v in ipairs(t3) do
			local v196 = v[3]
			local v197 = u68

			if v196 then
				if t19[v196] == nil then
					local ok2, result2 = pcall(function()
						return u68:Section({
							Title = v196,
							Opened = true
						})
					end)
					local v200 = ok2 and type(result2) == "table"

					t19[v196] = v200 and type(result2.Tab) == "function" and result2 or false
				end

				v197 = t19[v196] or u68
			end

			local ok2, result2 = pcall(function()
				return v197:Tab({
					Title = v[1],
					Icon = v[2]
				})
			end)

			if not ok2 or type(result2) ~= "table" then
				ok2, result2 = pcall(function()
					return v197:Tab({
						Title = v[1]
					})
				end)
			end

			if not ok2 or type(result2) ~= "table" then
				result2 = u68:Tab({
					Title = v[1]
				})
			end

			t2.tabs[v[1]] = result2
		end

		pcall(function()
			u68:OnDestroy(function()
				t2.windowGone = true

				if t2.unload then
					t2.unload()
				end
			end)
		end)
		t9.Window = setmetatable({}, t17)

		if type(p101) == "table" and type(p101.OnUnlocked) == "function" then
			local u203 = false

			local function v204()
				local ok2, result2 = pcall(p101.OnUnlocked)

				if not ok2 then
					v4("[NEOX HUB] " .. tostring(result2))
				end

				u203 = true
			end

			task.spawn(v204)

			local v207 = os.clock() + 3

			while not u203 and os.clock() < v207 do
				task.wait()
			end
		end

		t9:Finish()

		return t9.Window
	end

	local t20 = {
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
		local function v209(p102, p103)
			notify(p102, p103, 3, true)
		end

		local t21

		t21 = {
			start = os.clock(),
			fps = 0,
			frames = 0,
			fpsAt = 0,
			cache = {},
			PREMIUM_URL = "www.neoxsoftworks.eu/getneox",
			DISCORD = "https://neoxsoftworks.eu/discord",
			genv = function(p104)
				local function v211()
					return _G_[p104]
				end

				local ok2, result2 = pcall(v211)
				local v214 = ok2 and result2 or nil

				return v214
			end,
			dur = function(p105)
				local v215 = math.max(0, math.floor(p105))

				if v215 < 60 then
					return v215 .. "s"
				end

				if v215 < 3600 then
					return string.format("%dm %ds", v215 // 60, v215 % 60)
				end

				if v215 < 86400 then
					return string.format("%dh %dm", v215 // 3600, v215 % 3600 // 60)
				end

				return string.format("%dd %dh", v215 // 86400, v215 % 86400 // 3600)
			end,
			isPremium = function()
				local neoxKeyType = t21.genv("NEOX_KEY_TYPE")

				return neoxKeyType == "lifetime" or neoxKeyType == "1month"
			end
		}
		t21.keyType = function()
			local neoxKeyType = t21.genv("NEOX_KEY_TYPE")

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
		t21.timeLeft = function()
			if t21.genv("NEOX_KEY_IS_LIFETIME") then
				return "Never"
			end

			local neoxKeyExpiry = t21.genv("NEOX_KEY_EXPIRY")

			if type(neoxKeyExpiry) ~= "number" then
				return "Unknown"
			end

			local v219 = math.floor(neoxKeyExpiry - os.time())

			if v219 <= 0 then
				return "Expired"
			end

			return t21.dur(v219)
		end

		local s1 = "expiresOn"

		local function v221()
			if t21.genv("NEOX_KEY_IS_LIFETIME") then
				return "Never"
			end

			local neoxKeyExpiry = t21.genv("NEOX_KEY_EXPIRY")

			if type(neoxKeyExpiry) == "number" then
				return os.date("%Y-%m-%d %H:%M", neoxKeyExpiry)
			end

			return "Unknown"
		end

		t21[s1] = v221
		t21.field = function(p106, p107, p108)
			return string.format("<font color=\"rgb(%d,%d,%d)\">%s:</font> %s", math.floor(p108.R * 255), math.floor(p108.G * 255), math.floor(p108.B * 255), p106, tostring(p107))
		end
		t21.copy = function(p109, p110, p111)
			local setclipboard_ = setclipboard or toclipboard

			if type(setclipboard_) == "function" and pcall(setclipboard_, p109) then
				v209("Copied", p110)
			else
				v209("NEOX HUB", p111 or p109)
			end
		end
		t21.put = function(p112, p113, p114)
			if p112 and t21.cache[p113] ~= p114 then
				t21.cache[p113] = p114
				pcall(function()
					p112:SetDesc(p114)
				end)
			end
		end
		t21.executor = "Unknown"
		pcall(function()
			if type(identifyexecutor) == "function" then
				local v224, v225 = identifyexecutor()

				if type(v224) == "string" and v224 ~= "" then
					local v226 = type(v225) == "string" and v225 ~= ""

					t21.executor = v226 and v224 .. " " .. v225 or v224
				end
			end
		end)

		local Home = t2.section("Home", "Membership")

		if t21.isPremium() then
			Home:Paragraph({
				Title = "NEOX HUB | PREMIUM ACTIVE",
				Desc = "Thank you for supporting NEOX HUB!\nNo ads, no key resets. Enjoy the match.",
				Image = t2.LOGO,
				ImageSize = 60
			})
		else
			Home:Paragraph({
				Title = "NEOX HUB | GO PREMIUM",
				Desc = "You are on the free 10 hour key.\n\n" .. "With Premium you get:\n" .. "  - No ads, no new key every 10 hours\n" .. "  - Play all night without your key running out\n" .. "  - Monthly or Lifetime (never expires)\n" .. "  - You support new features and fixes\n\n" .. "Get it at: " .. t21.PREMIUM_URL,
				Image = t2.LOGO,
				ImageSize = 60
			})
			Home:Button({
				Title = "Copy Premium Link",
				Callback = function()
					t21.copy("https://" .. t21.PREMIUM_URL, "Premium link copied! Paste it in your browser.", "Go to " .. t21.PREMIUM_URL)
				end
			})
		end

		local Home2 = t2.section("Home", "Account")

		connect(RunService.Heartbeat, function()
			t21.frames += 1

			local now = os.clock()

			if now - t21.fpsAt >= 1 then
				t21.fps = t21.frames
				t21.frames = 0
				t21.fpsAt = now
			end
		end)
		t21.sessionDesc = function()
			local field = t21.field
			local color3 = Color3.fromRGB(100, 230, 160)
			local color32 = Color3.fromRGB(120, 180, 255)
			local color33 = Color3.fromRGB(160, 165, 180)
			local color34 = Color3.fromRGB(255, 175, 90)
			local v235 = tostring(game.JobId)

			if #v235 > 18 then
				v235 = string.sub(v235, 1, 18) .. "..."
			end

			local neoxKeyUsageCount = t21.genv("NEOX_KEY_USAGE_COUNT")
			local neoxKeyDiscord = t21.genv("NEOX_KEY_DISCORD")
			local neoxActiveHwid = t21.genv("NEOX_ACTIVE_HWID")
			local s2 = "-"

			pcall(function()
				local value = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()

				if type(value) == "number" then
					s2 = math.floor(value) .. "ms"
				end
			end)

			local s3 = "Unknown"

			pcall(function()
				s3 = tostring(LocalPlayer.AccountAge) .. " days"
			end)

			local User = field("User", LocalPlayer.Name, color3)
			local Executor = field("Executor", t21.executor, color3)
			local Game = field("Game", "BloxNG [" .. tostring(game.PlaceId) .. "]", color32)
			local Server = field("Server", v235, color33)
			local Players2 = field("Players", #Players:GetPlayers() .. "/" .. tostring(Players.MaxPlayers), color33)
			local sessionTime = field("Session time", t21.dur(os.clock() - t21.start), color34)
			local keyType = field("Key Type", t21.keyType(), color32)
			local timeLeft = field("Time Left", t21.timeLeft(), color34)
			local expiresOn = field("Expires On", t21.expiresOn(), color33)
			local Usage = field("Usage", type(neoxKeyUsageCount) == "number" and tostring(neoxKeyUsageCount) or "-", color33)
			local Discord = field("Discord", type(neoxKeyDiscord) == "string" and neoxKeyDiscord ~= "" and neoxKeyDiscord or "Not Linked", color32)
			local v253 = field
			local s4 = "HWID"
			local v255 = type(neoxActiveHwid) == "string" and #neoxActiveHwid >= 4 and "****" .. string.sub(neoxActiveHwid, -4) or "Unknown"

			return User .. "\n" .. Executor .. "\n" .. Game .. "\n" .. Server .. "\n" .. Players2 .. "\n" .. sessionTime .. "\n" .. keyType .. "\n" .. timeLeft .. "\n" .. expiresOn .. "\n" .. Usage .. "\n" .. Discord .. "\n" .. v253(s4, v255, color33) .. "\n" .. field("Ping", s2, color3) .. "\n" .. field("FPS", tostring(t21.fps), color3) .. "\n" .. field("Account Age", s3, color33)
		end
		t21.session = Home2:Paragraph({
			Title = "Session",
			Desc = t21.sessionDesc()
		})
		t2.section("Home", "Community"):Button({
			Title = "Copy Discord Invite",
			Callback = function()
				t21.copy(t21.DISCORD, "Discord invite has been copied to your clipboard.", "neoxsoftworks.eu/discord")
			end
		})
		task.spawn(function()
			while t2.alive do
				task.wait(1)

				if not t2.alive then
					break
				elseif not u68 or not u68.Closed then
					pcall(function()
						t21.put(t21.session, "session", t21.sessionDesc())
					end)
				end
			end
		end)
		task.spawn(function()
			if t21.isPremium() then
				return
			end

			task.wait(20)

			local t22 = {}
			local now = os.clock()

			local function v258(p115, p116, p117)
				if t22[p115] then
					return
				end

				t22[p115] = true
				v209(p116, p117 .. "\nCopy the link in Home > Copy Premium Link.")
			end

			while t2.alive do
				local neoxKeyExpiry = t21.genv("NEOX_KEY_EXPIRY")
				local v260 = type(neoxKeyExpiry) == "number" and math.floor(neoxKeyExpiry - os.time()) or nil

				if v260 and v260 > 0 then
					if v260 <= 900 then
						v258("15m", "Key Expiring Soon", "Your free key ends in about " .. math.max(1, math.floor(v260 / 60)) .. " minutes. Premium never stops your session.")
					elseif v260 <= 3600 then
						v258("60m", "Key Ends In 1 Hour", "Your free key has about 1 hour left. With Premium you never need a new key.")
					end
				end

				if os.clock() - now >= 1800 then
					v258("play", "Nice Session!", "You've been playing for 30+ minutes. Premium keeps it going all night with no key resets.")
				end

				task.wait(30)
			end
		end)

		local Settings = t2.card("Settings", "Appearance")
		local t23 = {}

		pcall(function()
			local t24 = {}

			for k, v in pairs(v34:GetThemes()) do
				local Name = type(k) == "string" and k or type(v) == "string" and v or type(v) == "table" and v.Name or nil

				if not (type(Name) ~= "string" or t24[Name]) then
					t24[Name] = true
					table.insert(t23, Name)
				end
			end
		end)
		table.sort(t23)

		local v267 = table.find(t23, "NEOX")

		if v267 then
			table.remove(t23, v267)
		end

		table.insert(t23, 1, "NEOX")
		Settings:AddDropdown("NX_Theme", {
			Text = "Theme",
			Values = t23,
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
				local v269 = Enum.KeyCode[tostring(p121)]

				if v269 then
					pcall(function()
						u68:SetToggleKey(v269)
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
				local v273 = table.clone(t20)
				local default = type(picker.default) == "string" and picker.default ~= "" and picker.default or "None"

				if not table.find(v273, default) then
					table.insert(v273, 2, default)
				end

				picker.bound = default ~= "None" and default or nil
				Settings3:AddDropdown(picker.key, {
					Text = picker.text,
					Values = v273,
					Default = default,
					Callback = function(p123)
						local bound = p123 and p123 ~= "None" and p123

						picker.bound = bound or nil
					end
				})
			end

			connect(UserInputService.InputBegan, function(p124, p125)
				if not p125 then
					if t2.alive then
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

		local t25 = {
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

		t25.canFiles = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
		t25.ensureFolders = function()
			if type(makefolder) ~= "function" then
				return false
			end

			for _, v in ipairs({
				"NEOX HUB",
				t2.DIR,
				t25.PROFILES
			}) do
				pcall(function()
					if type(isfolder) ~= "function" then
						makefolder(v)
					elseif not isfolder(v) then
						makefolder(v)

						return
					end
				end)
			end

			return true
		end
		t25.clean = function(p126)
			return (string.gsub(string.gsub(string.gsub(tostring(p126 or ""), "[^%w%-_ ]", ""), "^%s+", ""), "%s+$", ""))
		end
		t25.path = function(p127)
			return t25.PROFILES .. "/" .. p127 .. ".json"
		end
		t25.list = function()
			local t26 = {}

			if type(listfiles) ~= "function" then
				return t26
			end

			local ok2, result2 = pcall(listfiles, t25.PROFILES)

			if ok2 then
				if type(result2) == "table" then
					for _, v in ipairs(result2) do
						local v288 = string.match(tostring(v), "([^/\\]+)%.json$")

						if v288 then
							table.insert(t26, v288)
						end
					end

					table.sort(t26)

					return t26
				end
			end

			return t26
		end

		local function v289(p128)
			local Value = p128.obj.Value

			if p128.kind == "Color" then
				local ok2, result2 = pcall(function()
					return Value:ToHex()
				end)
				local v293 = ok2 and result2 or nil

				return v293
			end

			if p128.kind ~= "Dropdown" or not p128.obj.Multi then
				local kind = type(Value)

				if kind == "boolean" or kind == "number" or kind == "string" then
					return Value
				end

				return nil
			end

			local t27 = {}
			local v296 = type(Value) == "table" and Value or {}

			for k, v in pairs(v296) do
				if v then
					t27[#t27 + 1] = tostring(k)
				end
			end

			table.sort(t27)

			return t27
		end

		t25.payload = function()
			local t28 = {}

			for _, v in ipairs(t2.order) do
				local v302 = t2.Registry[v]
				local v303 = not v302.nosave and v289(v302) or nil

				if v303 ~= nil then
					t28[v] = {
						kind = v302.kind,
						value = v303
					}
				end
			end

			return t28
		end

		local t29 = {
			Input = 1,
			Dropdown = 2,
			Slider = 3,
			Color = 4,
			Toggle = 5
		}

		t25.apply = function(p129)
			if type(p129) ~= "table" then
				return 0
			end

			local t30 = {}

			for k, v in pairs(p129) do
				local v308 = t2.Registry[k]

				if v308 and not v308.nosave and type(v) == "table" and v.value ~= nil then
					table.insert(t30, {
						entry = v308,
						value = v.value
					})
				end
			end

			table.sort(t30, function(p130, p131)
				local v309 = t29[p130.entry.kind] or 6
				local v310 = t29[p131.entry.kind] or 6

				if v309 == v310 then
					return p130.entry.order < p131.entry.order
				end

				return v309 < v310
			end)

			local n3 = 0

			for _, v in ipairs(t30) do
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
		t25.encode = function(p132)
			local ok2, result2 = pcall(function()
				return HttpService:JSONEncode(p132)
			end)
			local v316 = ok2 and result2 or nil

			return v316
		end
		t25.decode = function(p133)
			local ok2, result2 = pcall(function()
				return HttpService:JSONDecode(p133)
			end)
			local v319 = ok2 and result2 or nil

			return v319
		end
		t25.ago = function(p134)
			if not p134 then
				return "never"
			end

			local v320 = math.max(0, math.floor(os.clock() - p134))

			if v320 < 60 then
				return v320 .. "s ago"
			end

			if v320 < 3600 then
				return math.floor(v320 / 60) .. "m ago"
			end

			return math.floor(v320 / 3600) .. "h ago"
		end
		t25.autoName = function()
			if not t25.canFiles then
				return nil
			end

			local ok2, result2 = pcall(isfile, t25.AUTOLOAD)

			if not ok2 or not result2 then
				return nil
			end

			local ok3, result3 = pcall(readfile, t25.AUTOLOAD)
			local v325 = ok3 and t25.clean(result3) or ""

			return v325 ~= "" and v325 or nil
		end
		t25.status = function()
			if not t25.statusRef then
				return
			end

			local v327 = "Current: " .. (t25.current or "none loaded")
			local v328 = "Last saved: " .. t25.ago(t25.savedAt)
			local autoLoad = t25.autoName() or "off"
			local t31 = {
				v327,
				v328,
				"Auto load: " .. autoLoad
			}

			if not t25.canFiles then
				t31 = {
					"Your executor cannot save files.",
					"Use Export / Import with the clipboard instead."
				}
			end

			pcall(function()
				t25.statusRef:SetDesc(table.concat(t31, "\n"))
			end)
		end
		t25.refresh = function(p135)
			if not t25.drop then
				return
			end

			local v330 = t25.list()

			pcall(function()
				t25.drop:Refresh(v330)
			end)

			if p135 and table.find(v330, p135) then
				t25.selected = p135
				pcall(function()
					t25.drop:Select(p135)
				end)
			end
		end
		t25.save = function(p136, p137)
			local v331 = t25.clean(p136)

			if v331 == "" then
				v209("Config", "Type a config name first.")

				return false
			end

			local v332 = t25.encode(t25.payload())

			if t25.canFiles then
				if v332 and t25.ensureFolders() and pcall(writefile, t25.path(v331), v332) then
					local now = os.clock()

					t25.current = v331
					t25.savedAt = now
					t25.savedText = v332

					if not p137 then
						v209("Config Saved", "Saved as \"" .. v331 .. "\".")
					end

					t25.refresh(v331)
					t25.status()

					return true
				end
			end

			v209("Save Failed", t25.canFiles and "Could not write the config file." or "Your executor does not support saving files.")

			return false
		end
		t25.load = function(p138, p139)
			local v334 = t25.clean(p138)
			local ok2, result2 = pcall(readfile, t25.path(v334))
			local v337 = ok2 and t25.decode(result2) or nil

			if type(v337) ~= "table" then
				if not p139 then
					v209("Load Failed", "Could not read \"" .. v334 .. "\".")
				end

				return false
			end

			local v338 = t25.apply(v337)

			t25.current = v334
			t25.savedText = t25.encode(t25.payload())

			if not p139 then
				v209("Config Loaded", "\"" .. v334 .. "\": applied " .. v338 .. " settings.")
			end

			t25.status()

			return true, v338
		end

		local function v339()
			if t25.selected then
				return true
			end

			v209("Config", "Pick a config in Select Config first.")

			return false
		end

		t25.statusRef = t2.section("Config", "Status"):Paragraph({
			Title = "Profile Status",
			Desc = ""
		})

		local Config = t2.section("Config", "My Configs")

		t25.drop = Config:Dropdown({
			Title = "Select Config",
			Values = t25.list(),
			Value = nil,
			Callback = function(p140)
				local v341 = type(p140) == "table" and p140[1] or p140

				t25.selected = v341 and t25.clean(v341) or nil
			end
		})
		Config:Input({
			Title = "Config Name",
			Value = "",
			Placeholder = "e.g. Main",
			Callback = function(p141)
				t25.typed = tostring(p141 or "")
			end
		})
		Config:Button({
			Title = "Save As New / Update",
			Callback = function()
				local selected = t25.clean(t25.typed)

				if selected == "" then
					selected = t25.selected or ""
				end

				t25.save(selected)
			end
		})
		Config:Button({
			Title = "Load Selected",
			Callback = function()
				if v339() then
					t25.load(t25.selected)
				end
			end
		})
		Config:Button({
			Title = "Overwrite Selected",
			Callback = function()
				if v339() then
					t25.save(t25.selected)
				end
			end
		})
		Config:Button({
			Title = "Rename Selected",
			Callback = function()
				if not v339() then
					return
				end

				local selected = t25.selected
				local v344 = t25.clean(t25.typed)

				if v344 == "" or v344 == selected then
					v209("Config", "Type the new name in Config Name first.")

					return
				end

				local ok2, result2 = pcall(readfile, t25.path(selected))

				if not ok2 or type(result2) ~= "string" or not pcall(writefile, t25.path(v344), result2) then
					v209("Rename Failed", "Could not rename that config.")

					return
				end

				if type(delfile) == "function" then
					pcall(delfile, t25.path(selected))
				end

				if t25.autoName() == selected then
					pcall(writefile, t25.AUTOLOAD, v344)
				end

				if t25.current == selected then
					t25.current = v344
				end

				v209("Config", "Renamed to \"" .. v344 .. "\".")
				t25.refresh(v344)
				t25.status()
			end
		})
		Config:Button({
			Title = "Delete Selected",
			Callback = function()
				if not v339() then
					return
				end

				local selected = t25.selected
				local ok2, result2 = pcall(isfile, t25.path(selected))

				if t25.canFiles and type(delfile) == "function" and ok2 then
					if result2 then
						pcall(delfile, t25.path(selected))

						if t25.autoName() == selected then
							pcall(delfile, t25.AUTOLOAD)
						end

						if t25.current == selected then
							t25.current = nil
						end

						v209("Config", "Deleted \"" .. selected .. "\".")
						t25.selected = nil
						t25.refresh()
						t25.status()

						return
					end
				end

				v209("Delete Failed", "Could not delete that config.")
			end
		})

		local Config2 = t2.section("Config", "Automatic")

		Config2:Toggle({
			Title = "Auto Load Selected Config On Start",
			Value = t25.autoName() ~= nil,
			Callback = function(p142)
				if t25.building then
					return
				end

				if p142 and t25.autoName() and not t25.selected and not t25.current then
					return
				end

				if p142 then
					local selected = t25.selected or t25.current

					if not selected then
						v209("Config", "Pick or save a config first, then turn this on.")

						return
					end

					t25.ensureFolders()
					pcall(writefile, t25.AUTOLOAD, selected)
					v209("Config", "\"" .. selected .. "\" will load when the script starts.")
				elseif t25.canFiles and type(delfile) == "function" then
					pcall(delfile, t25.AUTOLOAD)
				end

				t25.status()
			end
		})
		Config2:Toggle({
			Title = "Auto Save Current Config",
			Value = false,
			Callback = function(p143)
				if t25.building then
					return
				end

				t25.autoSave = p143 == true

				if t25.autoSave then
					if not t25.current then
						v209("Config", "Load or save a config first; auto save keeps that one up to date.")
					end
				end
			end
		})

		local Config3 = t2.section("Config", "Clipboard")

		Config3:Button({
			Title = "Export Settings To Clipboard",
			Callback = function()
				local v353 = t25.encode(t25.payload())
				local setclipboard_ = setclipboard

				setclipboard_ = setclipboard_ or toclipboard

				if v353 and type(setclipboard_) == "function" and pcall(setclipboard_, v353) then
					v209("Exported", "Settings copied to clipboard.")

					return
				end

				v209("Export Failed", "Your executor does not support the clipboard.")
			end
		})
		Config3:Input({
			Title = "Paste Settings",
			Value = "",
			Placeholder = "Paste exported settings here",
			Callback = function(p144)
				t25.importText = tostring(p144 or "")
			end
		})
		Config3:Button({
			Title = "Import Pasted Settings",
			Callback = function()
				local v355 = string.match(tostring(t25.importText or ""), "^%s*(.-)%s*$")

				if v355 == "" then
					v209("Import Failed", "Paste exported settings into the box first.")

					return
				end

				local v356 = t25.decode(v355)

				if type(v356) ~= "table" then
					v209("Import Failed", "That is not valid exported settings.")

					return
				end

				local v357 = t25.apply(v356)

				if v357 == 0 then
					v209("Import Failed", "Nothing in there matched this script.")

					return
				end

				v209("Imported", "Applied " .. v357 .. " settings. Save them as a config to keep them.")
			end
		})
		t2.section("Config", "Reset"):Button({
			Title = "Reset All Settings To Default",
			Callback = function()
				if os.clock() - t25.resetArmed > 4 then
					t25.resetArmed = os.clock()
					v209("Reset", "Tap again within 4 seconds to reset every setting to default.")

					return
				end

				t25.resetArmed = 0

				local t32 = {}

				for _, v in ipairs(t2.order) do
					local v361 = t2.Registry[v]

					if v361.default ~= nil then
						if not v361.nosave then
							local default = v361.default

							if v361.kind == "Color" then
								local ok2, result2 = pcall(function()
									return default:ToHex()
								end)

								default = ok2 and result2 or nil
							end

							if default ~= nil then
								t32[v] = {
									kind = v361.kind,
									value = default
								}
							end
						end
					end
				end

				local v365 = t25.apply(t32)

				t25.current = nil
				t25.status()
				v209("Reset", "Reset " .. v365 .. " settings to default.")
			end
		})
		t25.building = false
		t25.status()
		task.spawn(function()
			while t2.alive do
				task.wait(60)

				if not t2.alive then
					break
				end

				if t25.autoSave and t25.current then
					if t25.canFiles then
						local v366 = t25.encode(t25.payload())

						if v366 and v366 ~= t25.savedText then
							t25.save(t25.current, true)
						end
					end
				end

				t25.status()
			end
		end)
		pcall(function()
			u68:SelectTab(1)
		end)
		v209(t2.TITLE, "Loaded Successfully! Press RightControl to hide or show the menu.")
		task.delay(1, function()
			if not t2.alive then
				return
			end

			local v367 = t25.autoName()

			if not v367 then
				return
			end

			local v368, v369 = t25.load(v367, true)

			if v368 then
				t25.refresh(v367)
				v209("Config Auto-Loaded", "\"" .. v367 .. "\": applied " .. tostring(v369) .. " settings.")
			end
		end)
	end
	t2.unload = function()
		if not t2.alive then
			return
		end

		for _, v in ipairs(t2.order) do
			local v372 = t2.Registry[v]

			if v372.kind == "Toggle" and v372.obj.Value == true and v372.default ~= true then
				pcall(function()
					v372.obj:SetValue(false)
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

		if _G_.NEOX_BXNG_Unload == t2.unload then
			_G_.NEOX_BXNG_Unload = nil
		end
	end
	_G_.NEOX_BXNG_Unload = t2.unload

	return t9
end

local v377 = v17()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")
local GuiService = game:GetService("GuiService")
local NX = v377.NX
local LocalPlayer = Players.LocalPlayer
local t33 = {
	alive = true,
	fxHidden = {},
	noclipParts = {},
	tried = {},
	startMoney = nil,
	stats = {
		banks = 0,
		repairs = 0,
		chases = 0,
		saves = 0,
		claims = 0,
		getaways = 0
	}
}
local t34 = {
	speedBoost = false,
	boostPower = 60,
	topSpeed = 220,
	carFly = false,
	carFlySpeed = 150,
	unbreakable = false,
	infFuel = false,
	ghostTraffic = false,
	ghostPolice = false,
	driveFarm = false,
	farmRadius = 250,
	farmSpeed = 200,
	farmHeight = 40,
	autoGetaway = false,
	cashOutAt = 3000,
	policeEsp = false,
	playerEsp = false,
	antiFlip = false,
	autoRepair = false,
	repairAt = 40,
	wantedPick = nil,
	autoChase = false,
	bustProtect = false,
	skillFarm = false,
	skillEvery = 60,
	autoDaily = false,
	code = "",
	mapPick = nil,
	playerPick = nil,
	walkSpeed = 16,
	jumpPower = 50,
	infJump = false,
	antiAfk = false,
	autoReconnect = false
}

local function v391(p145)
	return t34[p145] == true
end

local t35 = {}
local t36 = {}

local function v394(p146, ...)
	local ok, result, result2, result3 = pcall(p146, ...)

	if ok then
		return result, result2, result3
	end

	return nil
end
local function v399(p147, p148)
	local connection = p147:Connect(function(...)
		pcall(p148, ...)
	end)

	table.insert(t35, connection)

	return connection
end
local function v401(p149, p150, p151)
	if t36[p149] then
		return
	end

	local t37 = {}

	t36[p149] = t37
	task.spawn(function()
		while t33.alive and t36[p149] == t37 do
			pcall(p151)

			if t36[p149] ~= t37 then
				break
			end

			if p150 and p150 > 0 then
				task.wait(p150)
			else
				task.wait()
			end
		end
	end)
end
local function v403(p152)
	t36[p152] = nil
end
local function v404(p153, p154)
	NX.notify(p153, p154, 4)
end
local function v405()
	return LocalPlayer.Character
end
local function v406()
	local v407 = v405()

	return v407 and v407:FindFirstChild("HumanoidRootPart")
end
local function v408()
	local v409 = v405()

	return v409 and v409:FindFirstChildOfClass("Humanoid")
end
local function v410(p155, p156)
	local v411 = t33.tried[p155]

	if v411 then
		if os.clock() < v411 then
			return true
		end
	end

	if p156 then
		t33.tried[p155] = os.clock() + p156
	end

	return false
end
local function v412()
	return tonumber(LocalPlayer:GetAttribute("Money")) or 0
end
local function v413(p157)
	local v414 = math.floor((tonumber(p157) or 0) + 0.5)

	return (v414 < 0 and "-$" or "$") .. tostring(math.abs(v414)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
end

local t38 = {
	remote = function(p158)
		local SoftBody = ReplicatedStorage:FindFirstChild("SoftBody")
		local Remotes = SoftBody and SoftBody:FindFirstChild("Remotes")

		return Remotes and Remotes:FindFirstChild(p158)
	end
}

t38.fire = function(p159, ...)
	local v418 = t38.remote(p159)

	if v418 then
		if v418:IsA("RemoteEvent") then
			pcall(v418.FireServer, v418, ...)

			return true
		end
	end

	return false
end
t38.invoke = function(p160, ...)
	local v419 = t38.remote(p160)

	if v419 then
		if v419:IsA("RemoteFunction") then
			local ok, result, result2 = pcall(v419.InvokeServer, v419, ...)

			if ok then
				return result, result2
			end

			return false, "No reply"
		end
	end

	return false, "Missing"
end
t38.command = function(...)
	return t38.fire("CarCommand", ...)
end

local t39 = {}
local t40 = {
	seat = function()
		local v425 = v408()
		local SeatPart = v425 and v425.SeatPart

		if SeatPart then
			if SeatPart:IsA("VehicleSeat") then
				return SeatPart
			end
		end

		return nil
	end,
	mine = function()
		local CrashTest = workspace:FindFirstChild("CrashTest")
		local Cars = CrashTest and CrashTest:FindFirstChild("Cars")
		local children = Cars and Cars:GetChildren()

		children = children or {}

		for _, child in ipairs(children) do
			if child:IsA("Model") and child:FindFirstChild("Hull") and (child:GetAttribute("SimOwner") == LocalPlayer.UserId or child:GetAttribute("Owner") == LocalPlayer.UserId) then
				return child
			end
		end

		return nil
	end
}

t40.model = function()
	local v432 = t40.seat()
	local Parent = v432 and v432.Parent

	if Parent and Parent:FindFirstChild("Hull") then
		t40.last = Parent

		return Parent, true
	end

	local last = t40.last

	if last and last.Parent and last:FindFirstChild("Hull") then
		return last, false
	end

	if not v410("findcar", 3) then
		t40.last = t40.mine()

		if t40.last then
			return t40.last, false
		end
	end

	return nil, false
end
t40.hull = function()
	local v435, v436 = t40.model()

	return v435 and v435:FindFirstChild("Hull"), v436, v435
end
t40.speed = function()
	local v437 = t40.hull()

	return v437 and v437.AssemblyLinearVelocity.Magnitude or 0
end
t40.damage = function()
	local v438 = t40.model()

	return v438 and tonumber(v438:GetAttribute("Damage")) or 0
end
t40.pivot = function(p161)
	local v439 = t40.model()

	if not v439 then
		return false
	end

	local Hull = v439:FindFirstChild("Hull")

	for _, descendant in ipairs(v439:GetDescendants()) do
		if descendant:IsA("BasePart") then
			descendant.AssemblyLinearVelocity = Vector3.zero
			descendant.AssemblyAngularVelocity = Vector3.zero
		end
	end

	local ok = pcall(function()
		v439:PivotTo(p161)
	end)

	if ok and Hull then
		Hull.AssemblyLinearVelocity = Vector3.zero
	end

	return ok
end
t40.throttle = function()
	local v444 = t40.seat()
	local ThrottleFloat = v444 and v444.ThrottleFloat or 0

	if not (ThrottleFloat ~= 0 or UserInputService:GetFocusedTextBox()) then
		if UserInputService:IsKeyDown(Enum.KeyCode.W) then
			ThrottleFloat = 1

			return ThrottleFloat
		elseif UserInputService:IsKeyDown(Enum.KeyCode.Up) then
			ThrottleFloat = 1
		elseif UserInputService:IsKeyDown(Enum.KeyCode.S) or UserInputService:IsKeyDown(Enum.KeyCode.Down) then
			ThrottleFloat = -1
		end
	end

	return ThrottleFloat
end
t40.boostStep = function(p162)
	local v446, v447 = t40.hull()

	if not v446 or not v447 or t39.lv then
		return
	end

	local v448 = t40.throttle()

	if v448 <= 0 then
		return
	end

	local LookVector = v446.CFrame.LookVector
	local vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)

	if vector3.Magnitude < 0.2 then
		return
	end

	local Unit = vector3.Unit
	local AssemblyLinearVelocity = v446.AssemblyLinearVelocity
	local v453 = AssemblyLinearVelocity:Dot(Unit)
	local v454 = tonumber(t34.topSpeed) or 220

	if v454 <= v453 then
		return
	end

	v446.AssemblyLinearVelocity = AssemblyLinearVelocity + Unit * math.min((tonumber(t34.boostPower) or 60) * v448 * p162, v454 - v453)
end
t39.stop = function()
	for _, v in ipairs({
		"lv",
		"ao",
		"att"
	}) do
		if t39[v] then
			pcall(function()
				t39[v]:Destroy()
			end)
			t39[v] = nil
		end
	end

	t39.hull = nil
end
t39.drive = function(p163, p164, p165)
	if t39.hull ~= p163 or not t39.lv or not t39.lv.Parent then
		t39.stop()

		local Attachment = Instance.new("Attachment")

		Attachment.Name = "NX_MoveAtt"
		Attachment.Parent = p163

		local LinearVelocity = Instance.new("LinearVelocity")

		LinearVelocity.Name = "NX_MoveLV"
		LinearVelocity.Attachment0 = Attachment
		LinearVelocity.RelativeTo = Enum.ActuatorRelativeTo.World
		LinearVelocity.MaxForce = math.huge
		LinearVelocity.VectorVelocity = Vector3.zero
		LinearVelocity.Parent = p163

		local AlignOrientation = Instance.new("AlignOrientation")

		AlignOrientation.Name = "NX_MoveAO"
		AlignOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
		AlignOrientation.Attachment0 = Attachment
		AlignOrientation.MaxTorque = math.huge
		AlignOrientation.Responsiveness = 60
		AlignOrientation.CFrame = p163.CFrame.Rotation
		AlignOrientation.Parent = p163
		t39.att = Attachment
		t39.lv = LinearVelocity
		t39.ao = AlignOrientation
		t39.hull = p163
	end

	t39.lv.VectorVelocity = p164

	if p165 then
		local vector3 = Vector3.new(p165.X, 0, p165.Z)

		if vector3.Magnitude > 0.1 then
			t39.ao.CFrame = CFrame.lookAt(Vector3.zero, vector3.Unit)
		end
	end
end

local t41 = {
	step = function()
		local v462, v463 = t40.hull()

		if v462 then
			if v463 then
				local CurrentCamera = workspace.CurrentCamera
				local LookVector = CurrentCamera.CFrame.LookVector
				local RightVector = CurrentCamera.CFrame.RightVector
				local vector3 = Vector3.zero

				if not UserInputService:GetFocusedTextBox() then
					if UserInputService:IsKeyDown(Enum.KeyCode.W) then
						vector3 += LookVector
					end

					if UserInputService:IsKeyDown(Enum.KeyCode.S) then
						vector3 -= LookVector
					end

					if UserInputService:IsKeyDown(Enum.KeyCode.A) then
						vector3 -= RightVector
					end

					if UserInputService:IsKeyDown(Enum.KeyCode.D) then
						vector3 += RightVector
					end

					if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
						vector3 += Vector3.yAxis
					end

					if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
						vector3 -= Vector3.yAxis
					end
				end

				if vector3.Magnitude == 0 then
					local v468 = t40.seat()

					if v468 then
						vector3 = LookVector * v468.ThrottleFloat + RightVector * v468.SteerFloat
					end
				end

				local drive = t39.drive
				local v470 = v462
				local v471 = vector3.Magnitude > 0

				if v471 then
					v471 = vector3.Unit * (tonumber(t34.carFlySpeed) or 150)
				end

				drive(v470, v471 or Vector3.zero, LookVector)

				return
			end
		end

		t39.stop()
	end
}
local t42 = {
	center = nil,
	angle = 0
}

t42.reset = function()
	t42.center = nil
end
t42.step = function(p166)
	local v473, v474 = t40.hull()

	if not v473 or not v474 then
		t42.note = "Waiting: get in your car"
		t39.stop()
		t42.center = nil

		return
	end

	local v475 = tonumber(t34.farmRadius) or 250
	local v476 = tonumber(t34.farmSpeed) or 200

	if not t42.center then
		t42.center = v473.Position + Vector3.new(0, tonumber(t34.farmHeight) or 40, 0) - v473.CFrame.RightVector * v475

		local v477 = v473.Position - t42.center

		t42.angle = math.atan2(v477.Z, v477.X)
		t42.ground = v473.CFrame
		t42.dist = 0
	end

	t42.angle += v476 / v475 * p166

	local angle = t42.angle
	local v479 = t42.center + Vector3.new(math.cos(angle) * v475, 0, math.sin(angle) * v475)
	local vector3 = Vector3.new(-math.sin(angle), 0, math.cos(angle))
	local v481 = (v479 - v473.Position) * 3

	if v476 < v481.Magnitude then
		v481 = v481.Unit * v476
	end

	t39.drive(v473, vector3 * v476 + v481, vector3)
	t42.dist += v476 * p166
	t42.note = "Driving laps: " .. math.floor(t42.dist / 1000 + 0.5) .. "k studs this run"
end
t42.land = function()
	local ground = t42.ground

	t42.center = nil
	t39.stop()

	if ground then
		t40.pivot(ground + Vector3.new(0, 4, 0))
	end
end

local t43 = {
	active = false
}

t43.check = function()
	if t43.active or not v391("autoGetaway") then
		return
	end

	if LocalPlayer:GetAttribute("Pursuit") ~= "active" then
		return
	end

	local v484 = tonumber(LocalPlayer:GetAttribute("Bounty")) or 0

	if v484 < (tonumber(t34.cashOutAt) or 3000) then
		return
	end

	local v485, v486 = t40.hull()

	if not v485 or not v486 then
		return
	end

	t43.active = true
	t43.ground = v485.CFrame
	t43.since = os.clock()
	t43.note = "Escaping with " .. v413(v484) .. " bounty"
end
t43.step = function()
	local v487, v488 = t40.hull()

	if not v487 or not v488 then
		t43.active = false
		t39.stop()

		return
	end

	local v489 = LocalPlayer:GetAttribute("Pursuit") == "active"

	if v489 then
		if not (os.clock() - t43.since > 90) then
			local v490 = (t43.ground.Position + Vector3.new(0, 450, 0) - v487.Position) * 2

			if v490.Magnitude > 260 then
				v490 = v490.Unit * 260
			end

			t39.drive(v487, v490, t43.ground.LookVector)

			return
		end
	end

	t43.active = false
	t39.stop()
	t40.pivot(t43.ground + Vector3.new(0, 4, 0))
	t43.note = v489 and "Gave up after 90s, back on the road" or "Escaped! Bounty cashed out"

	local stats = t33.stats

	stats.getaways += v489 and 0 or 1
end

local t44 = {
	best = setmetatable({}, {
		__mode = "k"
	}),
	HIGH = {
		"Fuel",
		"Coolant",
		"Oil"
	},
	FALSE = {
		"EngineDead",
		"Driveshaft",
		"EngineBlock",
		"FuelLeak",
		"OilLeak",
		"RadiatorLeak"
	}
}

t44.step = function()
	local v493 = t40.model()

	if not v493 then
		return
	end

	local v494 = t44.best[v493]

	if not v494 then
		v494 = {}
		t44.best[v493] = v494
	end

	if v391("unbreakable") then
		for _, v in ipairs(t44.FALSE) do
			if v493:GetAttribute(v) == true then
				v493:SetAttribute(v, false)
			end
		end

		local attribute = v493:GetAttribute("EngineWear")

		if type(attribute) == "number" and attribute > 0 then
			v493:SetAttribute("EngineWear", 0)
		end

		local attribute2 = v493:GetAttribute("EngineTemp")

		if type(attribute2) == "number" then
			v494.EngineTemp = math.min(v494.EngineTemp or attribute2, attribute2)

			if v494.EngineTemp < attribute2 then
				v493:SetAttribute("EngineTemp", v494.EngineTemp)
			end
		end
	end

	for _, v in ipairs(t44.HIGH) do
		local attribute = v493:GetAttribute(v)

		if type(attribute) == "number" then
			local max = math.max
			local v503 = v494[v]

			v494[v] = max(v503 or attribute, attribute)

			if (v == "Fuel" and v391("infFuel") or v ~= "Fuel" and v391("unbreakable")) and attribute < v494[v] then
				v493:SetAttribute(v, v494[v])
			end
		end
	end
end

local t45

t45 = {
	cars = function()
		local t46 = {}
		local CrashTest = workspace:FindFirstChild("CrashTest")
		local Cars = CrashTest and CrashTest:FindFirstChild("Cars")
		local v508, v509, v510 = ipairs(Cars and Cars:GetChildren() or {})
		local v511 = geniter(v508, v509, v510)
		local v512 = table.pack(v511())

		if v512[1] then
			local v513 = v512[3]

			while true do
				if v513:IsA("Model") and v513:FindFirstChild("Hull") then
					table.insert(t46, v513)
				end

				local v514 = table.pack(v511())

				if not v514[1] then
					break
				end

				v513 = v514[3]
			end
		end

		return t46
	end,
	isPolice = function(p167)
		return p167:GetAttribute("Police") == true or p167:GetAttribute("PoliceUnit") ~= nil
	end,
	isTraffic = function(p168)
		return p168:GetAttribute("AI") ~= nil and not t45.isPolice(p168)
	end,
	ownerOf = function(p169)
		local attribute = p169:GetAttribute("SimOwner") or p169:GetAttribute("Owner")
		local playerByUserId = attribute

		if playerByUserId then
			playerByUserId = Players:GetPlayerByUserId(tonumber(attribute) or 0)
		end

		return playerByUserId or nil
	end
}

local t47 = {
	parts = setmetatable({}, {
		__mode = "k"
	}),
	state = setmetatable({}, {
		__mode = "k"
	})
}

t47.apply = function(p170, p171)
	for _, descendant in ipairs(p170:GetDescendants()) do
		if descendant:IsA("BasePart") then
			if p171 then
				if descendant.CanCollide then
					t47.parts[descendant] = true
					descendant.CanCollide = false

					continue
				end
			end

			if not p171 and t47.parts[descendant] then
				t47.parts[descendant] = nil
				descendant.CanCollide = true
			end
		end
	end
end
t47.step = function()
	local v520 = t40.model()

	for _, v in ipairs(t45.cars()) do
		if v ~= v520 then
			local v523 = v391("ghostTraffic") and t45.isTraffic(v) or v391("ghostPolice") and t45.isPolice(v) or false
			local v524 = t47.state[v]

			if v523 or v524 ~= v523 then
				t47.state[v] = v523

				if v523 or v524 then
					t47.apply(v, v523)
				end
			end
		end
	end
end
t47.clear = function()
	for k in pairs(t47.parts) do
		if k.Parent then
			k.CanCollide = true
		end
	end

	table.clear(t47.parts)
	table.clear(t47.state)
end

local t48 = {
	items = {}
}

t48.clear = function()
	for k, item in pairs(t48.items) do
		pcall(function()
			item.hl:Destroy()
			item.bb:Destroy()
		end)
		t48.items[k] = nil
	end
end

local function step()
	local t49 = {}
	local v531 = v406()
	local v532 = t40.model()

	for _, v in ipairs(t45.cars()) do
		local s5
		local color3
		local s6

		if v391("policeEsp") and t45.isPolice(v) then
			color3 = Color3.fromRGB(255, 60, 60)
			s5 = "police"
			s6 = "POLICE"
		elseif v391("playerEsp") and v ~= v532 then
			local v538 = t45.ownerOf(v)

			if v538 and v538 ~= LocalPlayer then
				color3 = Color3.fromRGB(70, 160, 255)
				s6 = v538.DisplayName
				s5 = "player"
			end
		end

		local Hull = v:FindFirstChild("Hull")

		if s5 and Hull then
			t49[v] = true

			local v540 = t48.items[v]

			if not v540 then
				local Highlight = Instance.new("Highlight")

				Highlight.Name = "NX_Esp"
				Highlight.FillTransparency = 0.7
				Highlight.OutlineTransparency = 0
				Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				Highlight.Adornee = v
				Highlight.Parent = v

				local BillboardGui = Instance.new("BillboardGui")

				BillboardGui.Name = "NX_EspTag"
				BillboardGui.AlwaysOnTop = true
				BillboardGui.Size = UDim2.fromOffset(160, 30)
				BillboardGui.StudsOffset = Vector3.new(0, 6, 0)
				BillboardGui.Adornee = Hull

				local TextLabel = Instance.new("TextLabel")

				TextLabel.BackgroundTransparency = 1
				TextLabel.Size = UDim2.fromScale(1, 1)
				TextLabel.Font = Enum.Font.GothamBold
				TextLabel.TextSize = 13
				TextLabel.TextStrokeTransparency = 0.4
				TextLabel.Parent = BillboardGui
				BillboardGui.Parent = Hull
				v540 = {
					hl = Highlight,
					bb = BillboardGui,
					text = TextLabel
				}
				t48.items[v] = v540
			end

			v540.hl.FillColor = color3
			v540.hl.OutlineColor = color3
			v540.text.TextColor3 = color3
			v540.text.Text = s6 .. "  [" .. (v531 and math.floor((v531.Position - Hull.Position).Magnitude) or 0) .. "]"
		end
	end

	for k, item in pairs(t48.items) do
		if not t49[k] then
			pcall(function()
				item.hl:Destroy()
				item.bb:Destroy()
			end)
			t48.items[k] = nil
		end
	end
end

t48.step = step

local t50 = {
	flipSince = nil
}

t50.antiFlip = function()
	local v547, v548 = t40.hull()

	if not v547 or not v548 or t39.lv then
		t50.flipSince = nil

		return
	end

	if v547.CFrame.UpVector.Y < 0.35 and v547.AssemblyLinearVelocity.Magnitude < 25 then
		t50.flipSince = t50.flipSince or os.clock()

		if os.clock() - t50.flipSince > 1.2 then
			local LookVector = v547.CFrame.LookVector
			local vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)

			if vector3.Magnitude < 0.1 then
				vector3 = Vector3.new(0, 0, -1)
			end

			local v551 = v547.Position + Vector3.new(0, 4, 0)

			t40.pivot(CFrame.lookAt(v551, v551 + vector3.Unit))
			t50.flipSince = nil
		end
	else
		t50.flipSince = nil
	end
end
t50.inChase = function()
	return LocalPlayer:GetAttribute("Pursuit") == "active"
end
t50.repair = function()
	local v552, v553 = t40.model()

	if v552 then
		if v553 and not v410("repair", nil) then
			local v554 = t40.damage() * 100
			local v555 = v552:GetAttribute("EngineDead") == true or v552:GetAttribute("Driveshaft") == true

			if v554 < (tonumber(t34.repairAt) or 40) and not v555 then
				return
			end

			if t50.inChase() then
				if (tonumber(LocalPlayer:GetAttribute("Bounty")) or 0) > 0 then
					return
				end

				t38.command("repair")
			else
				t38.command("repair")
			end

			local stats = t33.stats

			stats.repairs += 1
			v410("repair", 6)

			return
		end
	end
end
t50.bust = function()
	if not t50.inChase() then
		return
	end

	if (tonumber(LocalPlayer:GetAttribute("Bust")) or 0) < 0.35 then
		return
	end

	local v557, v558 = t40.hull()

	if not v557 or not v558 or v410("bustsave", nil) then
		return
	end

	local LookVector = v557.CFrame.LookVector
	local vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)

	if vector3.Magnitude < 0.2 then
		return
	end

	local Unit = vector3.Unit

	if v557.AssemblyLinearVelocity:Dot(Unit) < 90 then
		v557.AssemblyLinearVelocity = Unit * 140 + Vector3.new(0, 6, 0)

		local stats = t33.stats

		stats.saves += 1
		v410("bustsave", 1.5)
	end
end

local t51

t51 = {
	level = function()
		local v564 = tonumber(t34.wantedPick)

		if v564 and v564 >= 1 and v564 <= 5 then
			return math.floor(v564)
		end

		return 5
	end,
	start = function()
		local _, v566 = t40.model()

		if not v566 then
			return false, "Get in your car first."
		end

		t38.command("wanted", t51.level())

		local stats = t33.stats

		stats.chases += 1

		return true, "Police chase started at " .. t51.level() .. " stars."
	end
}

local function auto()
	if t50.inChase() then
		t33.tried.chaseIdle = nil

		return
	end

	local _, v570 = t40.model()

	if not v570 then
		return
	end

	if not t33.tried.chaseIdle then
		t33.tried.chaseIdle = os.clock() + 4

		return
	end

	if t33.tried.chaseIdle <= os.clock() and not v410("chasestart", 8) then
		t51.start()
	end
end

t51.auto = auto
t51.status = function()
	local attribute = LocalPlayer:GetAttribute("Pursuit")
	local v572 = math.floor(tonumber(LocalPlayer:GetAttribute("Heat")) or 0)

	local function v573(p172)
		return tostring(math.floor((tonumber(p172) or 0) * 100 + 0.5)) .. "%"
	end

	local v574 = attribute == "active" and "ACTIVE" or type(attribute) == "string" and attribute ~= "" and string.upper(attribute) or "None"
	local v575 = v572 > 0 and string.rep("★", math.min(v572, 5)) or "-"
	local v576 = v413(LocalPlayer:GetAttribute("Bounty"))
	local v577 = tonumber(LocalPlayer:GetAttribute("PoliceUnits")) or 0

	return "Chase: " .. v574 .. "  |  Stars: " .. v575 .. "\nBounty: " .. v576 .. "  |  Police Units: " .. tostring(math.floor(v577)) .. "\nEscape Progress: " .. v573(LocalPlayer:GetAttribute("Evade")) .. "  |  Bust Risk: " .. v573(LocalPlayer:GetAttribute("Bust")) .. "\nBusts Saved: " .. tostring(t33.stats.saves)
end

local t52

t52 = {
	note = nil,
	POINTS = 33400,
	bank = function()
		local _, v580 = t40.model()

		if not v580 then
			t52.note = "Waiting: get in your car"

			return false
		end

		local v581 = v412()
		local SkillBank = t38.remote("SkillBank")

		if not SkillBank or not SkillBank:IsA("RemoteEvent") then
			t52.note = "Skill remote not found"

			return false
		end

		pcall(SkillBank.FireServer, SkillBank, t52.POINTS)

		local stats = t33.stats

		stats.banks += 1
		task.delay(3, function()
			local v584 = v412() - v581

			t52.note = v584 > 0 and "+" .. v413(v584) .. " from the last skill chain" or "Chain sent (the game pays up to $4,000 a minute)"
		end)

		return true
	end
}
t52.tick = function()
	if not v391("skillFarm") then
		return
	end

	if not v410("skillbank", nil) then
		if t52.bank() then
			v410("skillbank", math.max(20, tonumber(t34.skillEvery) or 60))
		else
			v410("skillbank", 3)
		end
	end
end
t52.left = function()
	local skillbank = t33.tried.skillbank

	if v391("skillFarm") and skillbank then
		return math.max(0, skillbank - os.clock())
	end

	return nil
end

local t53

t53 = {
	daily = function()
		local DailyReward = t38.invoke("DailyReward", "claim")
		local v588 = DailyReward == true or type(DailyReward) == "table" and (DailyReward.ok == true or DailyReward.Ok == true or DailyReward.claimed == true)

		if v588 then
			local stats = t33.stats

			stats.claims += 1
		end

		return v588
	end,
	auto = function()
		if not (LocalPlayer:GetAttribute("DailyReady") ~= true or v410("daily", 30)) then
			t53.daily()
		end
	end,
	code = function(p173)
		local v590 = tostring(p173 or ""):gsub("[^%w]", "")
		local v591 = string.upper(v590):sub(1, 20)

		if v591 == "" then
			return false, "Type a code first."
		end

		local Codes = ReplicatedStorage:FindFirstChild("Codes")
		local Redeem = Codes and Codes:FindFirstChild("Redeem")

		if not Redeem or not Redeem:IsA("RemoteFunction") then
			return false, "Codes are off right now."
		end

		local ok, result, result2 = pcall(Redeem.InvokeServer, Redeem, v591)

		if not ok then
			return false, "No answer from the server."
		end

		local v597 = type(result2) == "string" and result2 or type(result) == "string" and result or nil

		if result == true then
			return true, v597 or "Code redeemed!"
		end

		return false, v597 or "That code did not work."
	end
}

local t54 = {
	{
		id = "motorway",
		name = "Motorway"
	},
	{
		id = "valley",
		name = "Desert Valley"
	},
	{
		id = "canyon",
		name = "Canyon"
	}
}

t54.names = function()
	local t55 = {}

	for _, v in ipairs(t54) do
		table.insert(t55, v.name)
	end

	return t55
end
t54.go = function(p174)
	for _, v in ipairs(t54) do
		if v.name == p174 then
			local MapTravel, v605 = t38.invoke("MapTravel", v.id)

			return MapTravel == true, type(v605) == "string" and v605 or MapTravel == true and "Going to " .. v.name or "Couldn't change map. Try again."
		end
	end

	return false, "Pick a map first."
end

local function v606(p175)
	if p175 then
		if not t33.lightSaved then
			t33.lightSaved = {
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
				t33.atmo = t33.atmo or {}

				if t33.atmo[child] == nil then
					t33.atmo[child] = child.Density
				end

				child.Density = 0
			end
		end
	elseif t33.lightSaved then
		for k, v in pairs(t33.lightSaved) do
			pcall(function()
				Lighting[k] = v
			end)
		end

		t33.lightSaved = nil

		local pairs_ = pairs
		local atmo = t33.atmo or {}

		for k, v in pairs_(atmo) do
			if k.Parent then
				k.Density = v
			end
		end

		t33.atmo = nil
	end
end
local function v615(p176)
	if p176 then
		for _, descendant in ipairs(workspace:GetDescendants()) do
			if (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Beam") or descendant:IsA("Smoke") or descendant:IsA("Fire") or descendant:IsA("Sparkles")) and descendant.Enabled then
				t33.fxHidden[descendant] = true
				descendant.Enabled = false
			end
		end
	else
		for k in pairs(t33.fxHidden) do
			if k.Parent then
				pcall(function()
					k.Enabled = true
				end)
			end
		end

		table.clear(t33.fxHidden)
	end
end
local function v619(p177)
	local v620 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p177)
	local ok, result = pcall(function()
		return game:HttpGet(v620)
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
local function v625(p178)
	pcall(function()
		TeleportService:TeleportToPlaceInstance(game.PlaceId, p178, LocalPlayer)
	end)
end
local function v626(p179)
	local t56 = {}
	local v628 = v619
	local v629 = p179 and "Asc" or "Desc"

	for _, v in ipairs(v628(v629)) do
		if v.id ~= game.JobId then
			if (v.playing or 0) < (v.maxPlayers or 0) then
				if p179 then
					if not ((v.playing or 0) > 0) then
						continue
					end
				end

				table.insert(t56, v)
			end
		end
	end

	if #t56 == 0 then
		return false
	end

	v625(p179 and t56[1].id or t56[math.random(1, #t56)].id)

	return true
end
local function v632()
	if #Players:GetPlayers() <= 1 then
		pcall(function()
			TeleportService:Teleport(game.PlaceId, LocalPlayer)
		end)
	else
		v625(game.JobId)
	end
end
local function v633(p180)
	if type(setfpscap) == "function" then
		pcall(setfpscap, p180)

		return true
	end

	return false
end
local function v634()
	t33.alive = false
	table.clear(t36)

	for k in pairs(t34) do
		if type(t34[k]) == "boolean" then
			t34[k] = false
		end
	end

	t39.stop()
	t47.clear()
	t48.clear()
	v606(false)
	v615(false)

	for k in pairs(t33.noclipParts) do
		if k.Parent then
			k.CanCollide = true
		end
	end

	local v637 = v408()

	if v637 and t33.walkSet then
		v637.WalkSpeed = 16
	end

	pcall(function()
		RunService:Set3dRenderingEnabled(true)
	end)

	for _, v in ipairs(t35) do
		pcall(function()
			v:Disconnect()
		end)
	end

	table.clear(t35)
end
local function v640(p181, p182, p183)
	local v641 = NX.card(p181, p182)
	local ok, result = pcall(p183, v641)

	if not ok then
		pcall(function()
			v641:AddParagraph({
				Title = "This section hit an error",
				Content = tostring(result)
			})
		end)
	end
end
local function v644(p184, p185, p186, p187, p188, p189)
	local _

	return p184:AddToggle(p185, {
		Text = p186,
		Callback = function(p190)
			if p189 then
				p189(p190)
			end

			if p190 then
				v401(p185, p187, p188)
			else
				v403(p185)
			end
		end
	})
end
local function v647(p191, p192, p193)
	task.spawn(function()
		local v648
		local u649 = false
		local u650

		while t33.alive do
			if not u649 then
				u649 = true
				task.spawn(function()
					local ok, result = pcall(p192)

					if not ok then
						result = "Info unavailable right now"
					end

					u650 = result
					u649 = false
				end)
			end

			local v653 = u650

			if type(v653) == "string" and v653 ~= v648 then
				v648 = v653
				pcall(function()
					p191:SetText(v653)
				end)
			end

			task.wait(p193 or 0.5)
		end
	end)
end
local function v654(p194)
	local function v655(p195)
		t34[p194] = p195
	end

	return v655
end
local function v656()
	local t57 = {}

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			table.insert(t57, player.DisplayName)
		end
	end

	table.sort(t57)

	return t57
end
local function v660(p196)
	for _, player in ipairs(Players:GetPlayers()) do
		if player.DisplayName == p196 or player.Name == p196 then
			return player
		end
	end

	return nil
end
local function v663()
	v640("Driving", "Status", function(p197)
		v647(p197:AddParagraph({
			Title = "Your Car",
			Content = "Updating..."
		}), function()
			local v664, v665 = t40.model()

			if not v664 then
				return "Not in a car. Spawn or get in your car."
			end

			local Hull = v664:FindFirstChild("Hull")
			local Magnitude = Hull and Hull.AssemblyLinearVelocity.Magnitude or 0
			local v668 = v664:GetAttribute("EngineDead") == true and "  |  ENGINE DEAD" or ""

			return "Car: " .. tostring(v664.Name) .. (v665 and "" or "  (not driving)") .. "\nSpeed: " .. math.floor(Magnitude * 0.627 + 0.5) .. " mph  (" .. math.floor(Magnitude + 0.5) .. " studs/s)" .. "\nDamage: " .. math.floor(t40.damage() * 100 + 0.5) .. "%" .. v668 .. "\nMoney: " .. v413(v412())
		end, 0.3)
	end)
	v640("Driving", "Speed", function(p198)
		p198:AddToggle("SpeedBoost", {
			Text = "Speed Boost (Hold W)",
			Callback = v654("speedBoost")
		})
		p198:AddSlider("BoostPower", {
			Text = "Boost Power",
			Min = 10,
			Max = 300,
			Default = 60,
			Rounding = 0,
			Callback = v654("boostPower")
		})
		p198:AddSlider("TopSpeed", {
			Text = "Top Speed (studs/s)",
			Min = 60,
			Max = 800,
			Default = 220,
			Rounding = 0,
			Callback = v654("topSpeed")
		})
	end)
	v640("Driving", "Car Fly", function(p199)
		p199:AddToggle("CarFly", {
			Text = "Car Fly",
			Callback = function(p200)
				t34.carFly = p200

				if not p200 then
					t39.stop()
				end
			end
		})
		p199:AddSlider("CarFlySpeed", {
			Text = "Car Fly Speed",
			Min = 30,
			Max = 600,
			Default = 150,
			Rounding = 0,
			Callback = v654("carFlySpeed")
		})
		p199:AddParagraph({
			Title = "Controls",
			Content = "W / S forward and back, A / D sideways, Space up, Shift down. The car faces where your camera looks."
		})
	end)
	v640("Driving", "Protection", function(p201)
		v644(p201, "AntiFlip", "Anti Flip", 0.3, t50.antiFlip, v654("antiFlip"))
		v644(p201, "AutoRepair", "Auto Repair", 1, t50.repair, v654("autoRepair"))
		p201:AddSlider("RepairAt", {
			Text = "Repair At Damage %",
			Min = 5,
			Max = 90,
			Default = 40,
			Rounding = 0,
			Callback = v654("repairAt")
		})
		p201:AddParagraph({
			Title = "How It Works",
			Content = "Auto Repair fixes your car when it passes the damage you set or the engine dies. It waits while you have a police bounty, because repairing cuts your bounty."
		})
	end)
	v640("Driving", "Engine", function(p202)
		v644(p202, "Unbreakable", "Unbreakable Engine", 0.2, t44.step, v654("unbreakable"))
		v644(p202, "InfFuel", "Infinite Fuel", 0.2, t44.step, v654("infFuel"))
		p202:AddParagraph({
			Title = "How It Works",
			Content = "Unbreakable Engine keeps the engine, oil, coolant, radiator and driveshaft healthy so the car never stalls or overheats. Infinite Fuel keeps the tank full."
		})
	end)
	v640("Driving", "Traffic", function(p203)
		v644(p203, "GhostTraffic", "Ghost Through Traffic", 0.5, t47.step, function(p204)
			t34.ghostTraffic = p204

			if not p204 then
				t47.step()
			end
		end)
		v644(p203, "GhostPolice", "Ghost Through Police", 0.5, t47.step, function(p205)
			t34.ghostPolice = p205

			if not p205 then
				t47.step()
			end
		end)
		p203:AddButton({
			Text = "Turn Traffic Off",
			Func = function()
				t38.command("traffic", false)
			end
		})
		p203:AddButton({
			Text = "Turn Traffic On",
			Func = function()
				t38.command("traffic", true)
			end
		})
	end)
	v640("Driving", "Instant", function(p206)
		p206:AddButton({
			Text = "Repair Car Now",
			Func = function()
				t38.command("repair")
			end
		})
		p206:AddButton({
			Text = "Bring My Car",
			Func = function()
				t38.command("bring")
			end
		})
		p206:AddButton({
			Text = "Respawn Car",
			Func = function()
				t38.command("respawn")
			end
		})
		p206:AddButton({
			Text = "Flip Car Upright",
			Func = function()
				local v669 = t40.hull()

				if not v669 then
					v404("Car", "Get in your car first.")

					return
				end

				local LookVector = v669.CFrame.LookVector
				local vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)

				if vector3.Magnitude < 0.1 then
					vector3 = Vector3.new(0, 0, -1)
				end

				local v672 = v669.Position + Vector3.new(0, 4, 0)

				t40.pivot(CFrame.lookAt(v672, v672 + vector3.Unit))
			end
		})
	end)
	v640("Police", "Status", function(p207)
		v647(p207:AddParagraph({
			Title = "Police",
			Content = "Updating..."
		}), t51.status, 0.3)
	end)
	v640("Police", "Chase", function(p208)
		p208:AddDropdown("WantedPick", {
			Text = "Wanted Level",
			Values = {
				"1",
				"2",
				"3",
				"4",
				"5"
			},
			Callback = v654("wantedPick")
		})
		p208:AddButton({
			Text = "Start Police Chase",
			Func = function()
				local _, v674 = t51.start()

				v404("Police", v674)
			end
		})
		v644(p208, "AutoChase", "Auto Restart Chase", 1, t51.auto, v654("autoChase"))
		p208:AddParagraph({
			Title = "How It Works",
			Content = "Police chases pay a bounty every second (more stars, more money) plus a getaway bonus when you escape. Auto Restart Chase starts a new chase a few seconds after the last one ends. Uses 5 stars unless you pick a level."
		})
	end)
	v640("Police", "Escape", function(p209)
		v644(p209, "BustProtect", "Bust Protection", 0.1, t50.bust, v654("bustProtect"))
		p209:AddParagraph({
			Title = "How It Works",
			Content = "When the police are about to bust you, your car gets launched forward out of the box so the chase keeps going. Pair it with Speed Boost to escape faster."
		})
	end)
	v640("Police", "Getaway", function(p210)
		local function v675()
			if not v391("autoGetaway") then
				return "Off"
			end

			local v676 = tonumber(LocalPlayer:GetAttribute("Bounty")) or 0
			local v677 = t43.active and "Escaping..."

			if not v677 then
				v677 = "Building bounty: " .. v413(v676) .. " / " .. v413(tonumber(t34.cashOutAt) or 3000)
			end

			return v677 .. "\nEscapes: " .. t33.stats.getaways .. (t43.note and "\nLast: " .. t43.note or "")
		end

		v647(p210:AddParagraph({
			Title = "Getaway",
			Content = "Updating..."
		}), v675, 0.5)
		v644(p210, "AutoGetaway", "Auto Getaway", 0.5, t43.check, function(p211)
			t34.autoGetaway = p211

			if not p211 and t43.active then
				t43.active = false
				t39.stop()

				if t43.ground then
					t40.pivot(t43.ground + Vector3.new(0, 4, 0))
				end
			end
		end)
		p210:AddSlider("CashOutAt", {
			Text = "Escape At Bounty",
			Min = 500,
			Max = 50000,
			Default = 3000,
			Rounding = 0,
			Callback = v654("cashOutAt")
		})
		p210:AddParagraph({
			Title = "How It Works",
			Content = "Lets the bounty build up during a chase, then lifts your car high out of reach until the police lose you and you get paid the bounty plus the escape bonus. Use it with Auto Restart Chase for a full chase money loop."
		})
	end)
	v640("Money", "Overview", function(p212)
		v647(p212:AddParagraph({
			Title = "Money",
			Content = "Updating..."
		}), function()
			local v678 = v412()

			t33.startMoney = t33.startMoney or v678

			local stats = t33.stats

			return "Money: " .. v413(v678) .. "  |  Earned This Session: " .. v413(v678 - t33.startMoney) .. "\nSkill Chains Sent: " .. stats.banks .. "  |  Chases Started: " .. stats.chases .. "\nRepairs: " .. stats.repairs .. "  |  Daily Rewards: " .. stats.claims .. "  |  Escapes: " .. stats.getaways
		end, 1)
	end)
	v640("Money", "Skill Farm", function(p213)
		v647(p213:AddParagraph({
			Title = "Skill Farm",
			Content = "Updating..."
		}), function()
			local v680 = t52.left()

			return "Next Chain: " .. (v680 and math.floor(v680) .. "s" or "-") .. (t52.note and "\nLast: " .. t52.note or "")
		end, 1)
		p213:AddToggle("SkillFarm", {
			Text = "Auto Skill Money",
			Callback = function(p214)
				t34.skillFarm = p214

				if p214 then
					t33.tried.skillbank = nil
					v401("SkillFarm", 1, t52.tick)
				else
					v403("SkillFarm")
				end
			end
		})
		p213:AddSlider("SkillEvery", {
			Text = "Seconds Between Chains",
			Min = 30,
			Max = 300,
			Default = 60,
			Rounding = 0,
			Callback = v654("skillEvery")
		})
		p213:AddParagraph({
			Title = "How It Works",
			Content = "Banks a big drift / near-miss skill chain while you sit in your car, which the game pays out as cash. The game pays at most $4,000 a minute from skills, so every 60 seconds is the best rate."
		})
	end)
	v640("Money", "Drive Farm", function(p215)
		v647(p215:AddParagraph({
			Title = "Drive Farm",
			Content = "Updating..."
		}), function()
			return v391("driveFarm") and (t42.note or "Starting...") or "Off"
		end, 0.5)
		p215:AddToggle("DriveFarm", {
			Text = "Auto Drive Money",
			Callback = function(p216)
				t34.driveFarm = p216

				if not p216 then
					t42.land()
				end
			end
		})
		p215:AddSlider("FarmSpeed", {
			Text = "Lap Speed (studs/s)",
			Min = 100,
			Max = 500,
			Default = 200,
			Rounding = 0,
			Callback = v654("farmSpeed")
		})
		p215:AddSlider("FarmRadius", {
			Text = "Lap Radius",
			Min = 80,
			Max = 600,
			Default = 250,
			Rounding = 0,
			Callback = function(p217)
				t34.farmRadius = p217
				t42.reset()
			end
		})
		p215:AddSlider("FarmHeight", {
			Text = "Lap Height",
			Min = 10,
			Max = 300,
			Default = 40,
			Rounding = 0,
			Callback = function(p218)
				t34.farmHeight = p218
				t42.reset()
			end
		})
		p215:AddParagraph({
			Title = "How It Works",
			Content = "Get in your car and turn it on. The car drives laps in the air above where you started, so it never crashes and the distance money keeps coming. Turning it off puts you back on the road. Drive pay is capped per minute, so around 450 lap speed hits the cap."
		})
	end)
	v640("Money", "Rewards", function(p219)
		v644(p219, "AutoDaily", "Auto Claim Daily Reward", 5, t53.auto, v654("autoDaily"))
		p219:AddButton({
			Text = "Claim Daily Reward Now",
			Func = function()
				task.spawn(function()
					local v681 = v404
					local s7 = "Rewards"

					v681(s7, t53.daily() and "Daily reward claimed!" or "Nothing to claim right now.")
				end)
			end
		})
	end)
	v640("Money", "Codes", function(p220)
		p220:AddInput("CodeText", {
			Text = "Code",
			Placeholder = "Type a code",
			NoSave = true,
			Callback = v654("code")
		})
		p220:AddButton({
			Text = "Redeem Code",
			Func = function()
				task.spawn(function()
					local _, v684 = t53.code(t34.code)

					v404("Codes", v684)
				end)
			end
		})
	end)
	v640("Player", "Movement", function(p221)
		v644(p221, "WalkOn", "Walk Speed", 0.1, function()
			local v685 = v408()

			if v685 and v685.WalkSpeed > 0 and not t40.seat() then
				v685.WalkSpeed = t34.walkSpeed
				t33.walkSet = true
			end
		end, function(p222)
			local v686 = v408()

			if not p222 and v686 and t33.walkSet then
				v686.WalkSpeed = 16
				t33.walkSet = false
			end
		end)
		p221:AddSlider("WalkSpeed", {
			Text = "Walk Speed Value",
			Min = 16,
			Max = 150,
			Default = 16,
			Callback = v654("walkSpeed")
		})
		p221:AddToggle("InfJump", {
			Text = "Infinite Jump",
			Callback = v654("infJump")
		})
		v644(p221, "Noclip", "Noclip", 0, function()
			local v687 = v405()
			local descendants = v687 and v687:GetDescendants() or {}

			for _, descendant in ipairs(descendants) do
				if descendant:IsA("BasePart") and descendant.CanCollide then
					t33.noclipParts[descendant] = true
					descendant.CanCollide = false
				end
			end
		end, function(p223)
			if not p223 then
				for k in pairs(t33.noclipParts) do
					if k.Parent then
						k.CanCollide = true
					end
				end

				table.clear(t33.noclipParts)
			end
		end)
	end)
	v640("Player", "Protection", function(p224)
		p224:AddToggle("AntiAfk", {
			Text = "Anti AFK",
			Callback = v654("antiAfk")
		})
		p224:AddToggle("AutoReconnect", {
			Text = "Auto Reconnect On Kick",
			Callback = v654("autoReconnect")
		})
	end)
	v640("Teleport", "Maps", function(p225)
		p225:AddDropdown("MapPick", {
			Text = "Map",
			Values = t54.names(),
			Callback = v654("mapPick")
		})
		p225:AddButton({
			Text = "Travel To Map",
			Func = function()
				task.spawn(function()
					local _, v693 = t54.go(t34.mapPick)

					v404("Maps", v693)
				end)
			end
		})
	end)
	v640("Teleport", "Players", function(p226)
		local PlayerPick = p226:AddDropdown("PlayerPick", {
			Text = "Player",
			Values = v656(),
			Callback = v654("playerPick")
		})

		p226:AddButton({
			Text = "Refresh Players",
			Func = function()
				pcall(function()
					PlayerPick:SetValues(v656())
				end)
			end
		})
		p226:AddButton({
			Text = "Teleport To Player",
			Func = function()
				local playerPick = t34.playerPick and v660(t34.playerPick)
				local Character = playerPick and playerPick.Character
				local HumanoidRootPart = Character and (Character:FindFirstChild("HumanoidRootPart") or Character.PrimaryPart)

				if not HumanoidRootPart then
					v404("Teleport", "Pick a player first.")

					return
				end

				local v698 = HumanoidRootPart.Position + Vector3.new(0, 6, 0)
				local _, v700 = t40.model()

				if v700 then
					t40.pivot(CFrame.new(v698 + HumanoidRootPart.CFrame.LookVector * -14))
				else
					local v701 = v406()

					if v701 then
						v701.CFrame = CFrame.new(v698 + HumanoidRootPart.CFrame.LookVector * -4)
					end
				end
			end
		})
	end)
	v640("Visuals", "ESP", function(p227)
		v644(p227, "PoliceEsp", "Police ESP", 0.25, t48.step, function(p228)
			t34.policeEsp = p228

			if not p228 then
				t48.step()
			end
		end)
		v644(p227, "PlayerEsp", "Player Car ESP", 0.25, t48.step, function(p229)
			t34.playerEsp = p229

			if not p229 then
				t48.step()
			end
		end)
	end)
	v640("Visuals", "World", function(p230)
		v644(p230, "FullBright", "Full Bright", 1, function()
			v606(true)
		end, function(p231)
			if not p231 then
				v606(false)
			end
		end)
		p230:AddToggle("NoEffects", {
			Text = "Remove Particles",
			Callback = v615
		})
	end)
	v640("Performance", "Performance", function(p232)
		p232:AddToggle("FpsCapOn", {
			Text = "FPS Cap",
			Callback = function(p233)
				t34.fpsCapOn = p233

				if not v633(p233 and (t34.fps or 240) or 0) and p233 then
					v404("Performance", "Your executor does not support FPS cap.")
				end
			end
		})
		p232:AddSlider("FpsValue", {
			Text = "Max FPS",
			Min = 15,
			Max = 360,
			Default = 240,
			Callback = function(p234)
				t34.fps = p234

				if t34.fpsCapOn then
					v633(p234)
				end
			end
		})
		p232:AddToggle("NoRender", {
			Text = "No Rendering",
			Callback = function(p235)
				pcall(function()
					RunService:Set3dRenderingEnabled(not p235)
				end)
			end
		})
	end)
	v640("Server", "Server", function(p236)
		p236:AddButton({
			Text = "Rejoin",
			Func = v632
		})
		p236:AddButton({
			Text = "Server Hop",
			Func = function()
				task.spawn(function()
					if not v626(false) then
						v404("Server", "No other server found.")
					end
				end)
			end
		})
		p236:AddButton({
			Text = "Join Smallest Server",
			Func = function()
				task.spawn(function()
					if not v626(true) then
						v404("Server", "No other server found.")
					end
				end)
			end
		})
	end)
	v640("Server", "Utility", function(p237)
		p237:AddButton({
			Text = "Copy Job Id",
			Func = function()
				if type(setclipboard) == "function" then
					pcall(setclipboard, game.JobId)
					v404("Server", "Job Id copied.")
				end
			end
		})
	end)
end
local function v702()
	local ok, result = pcall(v663)

	if not ok then
		NX.notify("NEOX HUB", "Menu error: " .. tostring(result), 20, true)
	end
end

v399(RunService.Heartbeat, function(p238)
	if t43.active then
		t43.step()
	elseif t34.driveFarm then
		t42.step(p238)
	elseif t34.carFly then
		t41.step()
	else
		if t39.lv then
			t39.stop()
		end

		if t34.speedBoost then
			t40.boostStep(p238)
		end
	end
end)
v399(UserInputService.JumpRequest, function()
	if t34.infJump and not t40.seat() then
		local v705 = v408()

		if v705 then
			v705:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end
end)
v399(LocalPlayer.Idled, function()
	if t34.antiAfk then
		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)
	end
end)
v399(GuiService.ErrorMessageChanged, function()
	if t34.autoReconnect then
		task.delay(4, v632)
	end
end)
table.insert(NX.unloadHooks, v634)
v377:CreateWindow({
	OnUnlocked = v702
})