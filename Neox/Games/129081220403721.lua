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

local function v16()
	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local UserInputService = game:GetService("UserInputService")
	local HttpService = game:GetService("HttpService")
	local LocalPlayer = Players.LocalPlayer
	local ok, result = pcall(function()
		return getgenv()
	end)
	local _G_ = ok and type(result) == "table" and result or _G

	if type(_G_.NEOX_TAS_Unload) == "function" then
		pcall(_G_.NEOX_TAS_Unload)
	end

	local t2 = {
		TITLE = "NEOX HUB - Throw a Seed",
		LOGO = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
		DIR = "NEOX HUB/Throw a Seed",
		Registry = {},
		Toggles = {},
		pickers = {},
		connections = {},
		unloadHooks = {},
		alerts = true,
		alive = true
	}
	local v26 = typeof(readfile) == "function" and typeof(writefile) == "function" and typeof(isfile) == "function" and typeof(isfolder) == "function" and typeof(makefolder) == "function"

	local function v27(p1)
		if not v26 then
			return
		end

		pcall(function()
			if not isfolder("NeoxHub") then
				makefolder("NeoxHub")
			end

			writefile("NeoxHub/WindUI.lua", p1)
		end)
	end
	local function v28(p2)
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

	if v26 then
		pcall(function()
			if isfile("NeoxHub/WindUI.lua") then
				lua = readfile("NeoxHub/WindUI.lua")
			end
		end)
	end

	local v33 = v28(lua)

	if v33 then
		task.spawn(function()
			task.wait(15)

			local ok2, result2 = pcall(function()
				return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
			end)

			if ok2 and type(result2) == "string" and #result2 > 10000 and result2 ~= lua then
				v27(result2)
			end
		end)
	else
		local v36

		for i = 1, 4 do
			local ok2, result2 = pcall(function()
				return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
			end)
			local v40 = ok2 and v28(result2) or nil

			if v40 then
				v33 = v40
				v27(result2)

				break
			end

			v36 = ok2 and "bad source" or result2

			if i < 4 then
				task.wait(2)
			end
		end

		if not v33 then
			error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v36), 0)
		end
	end

	t2.WindUI = v33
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
			"sprout",
			"Main"
		},
		{
			"Garden",
			"flower-2",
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
		AutoThrow = true,
		AutoTrain = true,
		AutoSell = true
	}

	local function title(p3)
		local v46 = tostring(p3 or "")

		return t5[v46] or v46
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
				"Auto Throw",
				"target",
				true
			},
			{
				"Auto Train",
				"dumbbell",
				true
			},
			{
				"Train And Throw Cycle",
				"repeat",
				true
			},
			{
				"Boosts And Items",
				"flask-conical",
				true
			}
		},
		Garden = {
			{
				"Plants",
				"flower-2",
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
				"Inventory",
				"package",
				true
			},
			{
				"Garden",
				"flower-2",
				true
			},
			{
				"Auto Sell",
				"repeat",
				true
			}
		},
		Shop = { {
			"Seeds",
			"sprout",
			true
		} },
		Upgrades = { {
			"Upgrades",
			"trending-up",
			true
		} },
		Events = {
			{
				"Big Tom",
				"swords",
				true
			},
			{
				"Harvest",
				"wheat",
				true
			}
		},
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

	local function v53(p4)
		if p4.obj then
			return p4.obj
		end

		local Server = t2.tabs[p4.tabName] or t2.tabs.Server
		local v55 = t7[p4.tabName .. "/" .. p4.header]

		if not v55 then
			t2.extraOrder += 10
			v55 = {
				order = t2.extraOrder,
				opened = false
			}
		end

		local function v56(p5)
			local ok2, result2 = pcall(function()
				return Server:Section({
					Title = p4.header,
					Icon = p5,
					Box = true,
					BoxBorder = true,
					Opened = v55.opened,
					TextSize = 17
				})
			end)

			if ok2 and type(result2) == "table" and type(result2.Toggle) == "function" then
				return result2
			end

			return nil
		end

		local icon = v55.icon and v56(v55.icon) or v56(nil)

		if icon then
			pcall(function()
				icon.ElementFrame.LayoutOrder = v55.order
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
			local v62 = v53(p6)
			local v63 = v62[v](v62, p7)

			if v == "Button" then
				pcall(function()
					local ButtonIcon = v63.UIElements and v63.UIElements.ButtonIcon

					if ButtonIcon then
						ButtonIcon.Visible = false
					end
				end)
			end

			return v63
		end
	end

	t2.section = function(p8, p9)
		if not t2.tabs[p8] then
			p8 = "Server"
		end

		local v65 = p8 .. "/" .. p9
		local obj = t2.boxes[v65]

		if not obj then
			obj = setmetatable({
				tabName = p8,
				header = p9
			}, t8)
			t2.boxes[v65] = obj
		end

		return obj
	end

	local u67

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

		local content = tostring(p11 or "")

		if content ~= "" and (t2.alerts or p13) then
			pcall(function()
				local v71 = v33
				local Notify = v33.Notify
				local t10 = {
					Title = tostring(p10 or "NEOX HUB"),
					Content = content,
					Duration = tonumber(p12) or 4,
					Icon = "bell"
				}

				Notify(v71, t10)
			end)

			return
		end
	end

	t2.notify = notify
	t9.Notify = function(p14, p15, p16, p17)
		notify("NEOX HUB", p16, p17)
	end
	t9.T = function(p18, p19)
		return p19
	end

	local function v74(p20)
		local t11 = {}

		if type(p20) == "table" then
			for k, v in pairs(p20) do
				if type(k) == "number" then
					t11[tostring(v)] = true
				elseif v == true then
					t11[tostring(k)] = true
				end
			end
		end

		return t11
	end
	local function v78(p21, p22)
		local t12 = {}
		local v80 = p22 or {}

		for _, v in ipairs(v80) do
			if p21[v] then
				t12[#t12 + 1] = v
			end
		end

		for k, v in pairs(p21) do
			if v and not table.find(t12, k) then
				t12[#t12 + 1] = k
			end
		end

		return t12
	end
	local function v85(p23, p24)
		p23.Value = p24

		if not p23.building then
			if p23.Callback then
				local ok2, result2 = pcall(p23.Callback, p24)

				if not ok2 then
					warn("[NEOX HUB] " .. tostring(p23.Idx) .. ": " .. tostring(result2))
				end

				return
			end
		end
	end
	local function v88(p25, p26)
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

	local t13 = {}

	t13.__index = t13
	t13.SetValue = function(p27, p28)
		local Type = p27.Type

		if Type == "Toggle" then
			local v95 = p28 == true

			if not v88(p27, v95) then
				v95 = false
			end

			p27.building = true
			pcall(function()
				p27.element:Set(v95)
			end)
			p27.building = false

			if p27.Value ~= v95 or not p27.Initialized then
				p27.Initialized = true
				v85(p27, v95)
			end
		elseif Type == "Slider" then
			local v96 = math.clamp(tonumber(p28) or p27.Default, p27.Min, p27.Max)

			p27.building = true
			pcall(function()
				p27.element:Set(v96)
			end)
			p27.building = false
			v85(p27, v96)
		elseif Type == "Dropdown" then
			if p27.Multi then
				local v97 = v74(p28)

				p27.building = true
				pcall(function()
					p27.element:Select(v78(v97, p27.Values))
				end)
				p27.building = false
				v85(p27, v97)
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
				v85(p27, p28)
			end
		else
			local v98 = tostring(p28 or "")

			p27.building = true
			pcall(function()
				p27.element:Set(v98)
			end)
			p27.building = false
			v85(p27, v98)
		end
	end

	local function setValues(p29, p30)
		p29.Values = type(p30) == "table" and p30 or {}
		p29.building = true
		pcall(function()
			p29.element:Refresh(p29.Values)
		end)

		if p29.Multi then
			pcall(function()
				p29.element:Select(v78(p29.Value or {}, p29.Values))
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

	t13.SetValues = setValues
	t13.Refresh = t13.SetValues
	t13.AddGuard = function(p31, p32)
		table.insert(p31.Guards, p32)

		return p31
	end
	t13.OnChanged = function(p33, p34)
		local Callback = p33.Callback

		p33.Callback = function(p35)
			if Callback then
				Callback(p35)
			end

			p34(p35)
		end

		return p33
	end
	t13.AddKeyPicker = function(p36, p37, p38)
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
	t13.Hide = function(p39)
		p39.Blocked = true

		if p39.Value == true then
			p39.building = true
			pcall(function()
				p39.element:Set(false)
			end)
			p39.building = false
			v85(p39, false)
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

	local t14 = {}

	t14.__index = t14
	t14.AddToggle = function(p45, p46, p47)
		local v108 = p47 or {}
		local obj = setmetatable({
			Value = false,
			Callback = v108.Callback,
			building = true,
			title = title(v108.Text),
			Initialized = true
		}, t13)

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

				if not value or v88(obj, true) then
					v85(obj, value)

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

		if t6[obj.Idx] then
			obj:AddKeyPicker(obj.Idx .. "Key")
		end

		return obj
	end
	t14.AddCheckbox = t14.AddToggle
	t14.AddSlider = function(p49, p50, p51)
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
		}, t13)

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

				v85(obj, v119)
			end
		})
		obj.building = false
		obj.box = p49.tab
		p49.tab.count = (p49.tab.count or 0) + 1

		return obj
	end
	t14.AddDropdown = function(p53, p54, p55)
		local v121 = p55 or {}
		local Values = type(v121.Values) == "table" and v121.Values or {}
		local v123 = v121.Multi == true
		local v124 = v123 and {} or nil
		local obj = setmetatable({
			Value = v124,
			Values = Values,
			Multi = v123,
			Callback = v121.Callback,
			building = true,
			title = title(v121.Text)
		}, t13)

		v104(obj, "Dropdown", p54, v123 and v78(v124, Values) or v124, v121.NoSave)
		obj.element = p53.tab:Dropdown({
			Title = obj.title,
			Values = Values,
			Value = v123 and v78(v124, Values) or v124,
			Multi = v123,
			AllowNone = v123 or nil,
			SearchBarEnabled = v121.Searchable == true or #Values > 10 or nil,
			Callback = function(p56)
				if v123 then
					v85(obj, v74(p56))
				else
					if type(p56) == "table" then
						p56 = p56.Title or p56[1]
					end

					v85(obj, p56)
				end
			end
		})
		obj.building = false
		obj.box = p53.tab
		p53.tab.count = (p53.tab.count or 0) + 1

		return obj
	end
	t14.AddInput = function(p57, p58, p59)
		local v126 = p59 or {}
		local v127 = tostring(v126.Default or "")
		local obj = setmetatable({
			Value = v127,
			Callback = v126.Callback,
			building = true,
			title = title(v126.Text)
		}, t13)

		v104(obj, "Input", p58, v127, v126.NoSave)
		obj.element = p57.tab:Input({
			Title = obj.title,
			Value = v127,
			Placeholder = v126.Placeholder or v126.Numeric and "Number" or "",
			Callback = function(p60)
				local v129 = tostring(p60 or "")

				if v126.Numeric then
					if v129 ~= "" and not tonumber(v129) then
						return
					end
				end

				v85(obj, v129)
			end
		})
		obj.building = false
		obj.box = p57.tab
		p57.tab.count = (p57.tab.count or 0) + 1

		return obj
	end

	local function v130(p61, p62)
		local v131 = p62 or {}

		p61.tab.count = (p61.tab.count or 0) + 1

		local v132 = title(v131.Text)
		local Func = v131.Func or v131.Callback

		pcall(function()
			p61.tab:Button({
				Title = v132,
				Callback = function()
					if type(Func) ~= "function" then
						return
					end

					local ok2, result2 = pcall(Func)

					if not ok2 then
						warn("[NEOX HUB] " .. v132 .. ": " .. tostring(result2))
					end
				end
			})
		end)

		return setmetatable({}, {
			__index = {
				AddButton = function(p63, p64)
					return v130(p61, p64)
				end
			}
		})
	end

	t14.AddButton = function(p65, p66)
		return v130(p65, p66)
	end
	t14.AddParagraph = function(p67, p68)
		local v136 = p68 or {}
		local u137
		local u138 = tostring(v136.Content or v136.Desc or "")

		p67.tab.count = (p67.tab.count or 0) + 1
		pcall(function()
			u137 = p67.tab:Paragraph({
				Title = tostring(v136.Title or ""),
				Desc = u138
			})
		end)

		local function v139(p69)
			local v140 = tostring(p69)

			if not u137 or v140 == u138 then
				return
			end

			u138 = v140
			pcall(function()
				u137:SetDesc(v140)
			end)
		end

		return {
			SetText = function(p70, p71)
				v139(p71)
			end,
			SetDesc = function(p72, p73)
				v139(p73)
			end,
			SetTitle = function(p74, p75)
				if u137 then
					pcall(function()
						u137:SetTitle(tostring(p75))
					end)
				end
			end
		}
	end
	t14.AddLabel = function(p76, p77)
		return p76:AddParagraph({
			Title = tostring(p77 or "")
		})
	end
	t14.AddDivider = function()
	end

	local function v141(p78)
		local v142 = t4[tostring(p78)]

		if v142 then
			return v142[1], v142[2]
		end

		return "Server", title(p78)
	end

	t2.card = function(p79, p80)
		return setmetatable({
			tab = t2.section(p79, p80)
		}, t14)
	end

	local t15 = {}

	t15.__index = t15
	t15.AddLeftGroupbox = function(p81, p82)
		local v144, v145 = v141(p82)

		return t2.card(v144, v145)
	end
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

			if not Api.HookMetamethod or not Api.GetNamecallMethod then
				return false
			end

			local proxy = newproxy(true)

			getmetatable(proxy).__index = function()
				return "plain"
			end

			local v151 = Api.HookMetamethod(proxy, "__index", function()
				return "hooked"
			end)
			local v152 = type(v151) == "function" and proxy.probe == "hooked" and v151(proxy, "probe") == "plain"

			return v152
		end,
		Connections = function()
			if not compat.Api.GetConnections then
				return false
			end

			local BindableEvent = Instance.new("BindableEvent")
			local n2 = 0

			local function v155()
				n2 += 1
			end

			local connection = BindableEvent.Event:Connect(v155)

			for _, v in ipairs(compat.Api.GetConnections(BindableEvent.Event)) do
				if v.Function == v155 then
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
			local v159 = t17[p84]

			if not v159 then
				return nil
			end

			local thread = coroutine.create(v159)
			local v161, v162 = coroutine.resume(thread)
			local v163 = v161 and coroutine.status(thread) == "dead"

			v163 = v163 and v162 == true

			if coroutine.status(thread) == "suspended" then
				pcall(coroutine.close, thread)
			end

			rawset(p83, p84, v163)

			return v163
		end
	})
	compat.Has = function(p85)
		local v164 = type(p85) == "table" and p85 or { p85 }

		for _, v in ipairs(v164) do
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

		local u167 = p88

		pcall(function()
			local v168 = compat.Api.NewCClosure(p88)

			if type(v168) == "function" then
				u167 = v168
			end
		end)

		local ok2, result2 = pcall(compat.Api.HookMetamethod, p86, p87, u167)

		if not ok2 or type(result2) ~= "function" then
			return nil
		end

		local function v171()
			compat.Api.HookMetamethod(p86, p87, result2)
		end

		table.insert(compat.Restores, v171)

		local function v172()
			local v173 = table.find(compat.Restores, v171)

			if not v173 then
				return
			end

			table.remove(compat.Restores, v173)
			pcall(v171)
		end

		return result2, v172
	end
	compat.RestoreAll = function()
		for i = #compat.Restores, 1, -1 do
			pcall(compat.Restores[i])
		end

		table.clear(compat.Restores)
	end

	local function v175(p89)
		if type(p89) == "string" then
			return t9.Options[p89]
		end

		return p89
	end

	compat.NeedCap = function(p90, p91)
		local v176 = v175(p90)

		if type(v176) == "table" and v176.Hide and not compat.Has(p91) then
			v176:Hide()
		end
	end
	compat.Block = function(p92)
		local v177 = v175(p92)

		if type(v177) == "table" and v177.Hide then
			v177:Hide()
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
				if type(setthreadidentity) == "function" then
					if getthreadidentity() < 3 then
						setthreadidentity(8)
					end
				end
			end
		end)
		u67 = v33:CreateWindow({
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
		t2.Window = u67
		pcall(function()
			u67:SetToggleKey(Enum.KeyCode.RightControl)
		end)
		pcall(function()
			v33:SetNotificationLower(true)
		end)

		local t18 = {}

		for _, v in ipairs(t3) do
			local v183 = v[3]
			local v184 = u67

			if v183 then
				if t18[v183] == nil then
					local ok2, result2 = pcall(function()
						return u67:Section({
							Title = v183,
							Opened = true
						})
					end)

					t18[v183] = ok2 and type(result2) == "table" and type(result2.Tab) == "function" and result2 or false
				end

				v184 = t18[v183] or u67
			end

			local ok2, result2 = pcall(function()
				return v184:Tab({
					Title = v[1],
					Icon = v[2]
				})
			end)

			if not ok2 or type(result2) ~= "table" then
				ok2, result2 = pcall(function()
					return v184:Tab({
						Title = v[1]
					})
				end)
			end

			if not ok2 or type(result2) ~= "table" then
				result2 = u67:Tab({
					Title = v[1]
				})
			end

			t2.tabs[v[1]] = result2
		end

		pcall(function()
			u67:OnDestroy(function()
				t2.windowGone = true

				if t2.unload then
					t2.unload()
				end
			end)
		end)
		t9.Window = setmetatable({}, t16)

		if type(p101) == "table" and type(p101.OnUnlocked) == "function" then
			local u189 = false

			task.spawn(function()
				local ok2, result2 = pcall(p101.OnUnlocked)

				if not ok2 then
					warn("[NEOX HUB] " .. tostring(result2))
				end

				u189 = true
			end)

			local v192 = os.clock() + 3

			while not u189 and os.clock() < v192 do
				task.wait()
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
		local function v194(p102, p103)
			notify(p102, p103, 3, true)
		end

		local t20

		t20 = {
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
				local v198 = ok2 and result2 or nil

				return v198
			end,
			dur = function(p105)
				local v199 = math.max(0, math.floor(p105))

				if v199 < 60 then
					return v199 .. "s"
				end

				if v199 < 3600 then
					return string.format("%dm %ds", v199 // 60, v199 % 60)
				end

				if v199 < 86400 then
					return string.format("%dh %dm", v199 // 3600, v199 % 3600 // 60)
				end

				return string.format("%dd %dh", v199 // 86400, v199 % 86400 // 3600)
			end,
			isPremium = function()
				local neoxKeyType = t20.genv("NEOX_KEY_TYPE")

				return neoxKeyType == "lifetime" or neoxKeyType == "1month"
			end,
			keyType = function()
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
			end,
			timeLeft = function()
				if t20.genv("NEOX_KEY_IS_LIFETIME") then
					return "Never"
				end

				local neoxKeyExpiry = t20.genv("NEOX_KEY_EXPIRY")

				if type(neoxKeyExpiry) ~= "number" then
					return "Unknown"
				end

				local v203 = math.floor(neoxKeyExpiry - os.time())

				if v203 <= 0 then
					return "Expired"
				end

				return t20.dur(v203)
			end
		}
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
				v194("Copied", p110)
			else
				v194("NEOX HUB", p111 or p109)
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
			else
				return
			end
		end
		t20.executor = "Unknown"
		pcall(function()
			if type(identifyexecutor) == "function" then
				local v206, v207 = identifyexecutor()

				if type(v206) == "string" then
					if v206 ~= "" then
						t20.executor = type(v207) == "string" and v207 ~= "" and v206 .. " " .. v207 or v206
					end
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
			local v216 = tostring(game.JobId)

			if #v216 > 18 then
				v216 = string.sub(v216, 1, 18) .. "..."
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
			local Game = field("Game", "Throw a Seed [" .. tostring(game.PlaceId) .. "]", color32)
			local Server = field("Server", v216, color33)
			local Players2 = field("Players", #Players:GetPlayers() .. "/" .. tostring(Players.MaxPlayers), color33)
			local sessionTime = field("Session time", t20.dur(os.clock() - t20.start), color34)
			local keyType = field("Key Type", t20.keyType(), color32)
			local timeLeft = field("Time Left", t20.timeLeft(), color34)
			local expiresOn = field("Expires On", t20.expiresOn(), color33)
			local Usage = field("Usage", type(neoxKeyUsageCount) == "number" and tostring(neoxKeyUsageCount) or "-", color33)
			local Discord = field("Discord", type(neoxKeyDiscord) == "string" and neoxKeyDiscord ~= "" and neoxKeyDiscord or "Not Linked", color32)
			local v234 = field
			local s3 = "HWID"
			local v236 = type(neoxActiveHwid) == "string" and #neoxActiveHwid >= 4 and "****" .. string.sub(neoxActiveHwid, -4) or "Unknown"

			return User .. "\n" .. Executor .. "\n" .. Game .. "\n" .. Server .. "\n" .. Players2 .. "\n" .. sessionTime .. "\n" .. keyType .. "\n" .. timeLeft .. "\n" .. expiresOn .. "\n" .. Usage .. "\n" .. Discord .. "\n" .. v234(s3, v236, color33) .. "\n" .. field("Ping", s1, color3) .. "\n" .. field("FPS", tostring(t20.fps), color3) .. "\n" .. field("Account Age", s2, color33)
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

				if not u67 or not u67.Closed then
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

			local function v239(p115, p116, p117)
				if t21[p115] then
					return
				end

				t21[p115] = true
				v194(p116, p117 .. "\nCopy the link in Home > Copy Premium Link.")
			end

			while t2.alive do
				local neoxKeyExpiry = t20.genv("NEOX_KEY_EXPIRY")
				local v241 = type(neoxKeyExpiry) == "number" and math.floor(neoxKeyExpiry - os.time()) or nil

				if v241 and v241 > 0 then
					if v241 <= 900 then
						v239("15m", "Key Expiring Soon", "Your free key ends in about " .. math.max(1, math.floor(v241 / 60)) .. " minutes. Premium never stops your session.")
					elseif v241 <= 3600 then
						v239("60m", "Key Ends In 1 Hour", "Your free key has about 1 hour left. With Premium you never need a new key.")
					end
				end

				if os.clock() - now >= 1800 then
					v239("play", "Nice Session!", "You've been playing for 30+ minutes. Premium keeps it going all night with no key resets.")
				end

				task.wait(30)
			end
		end)

		local Settings = t2.card("Settings", "Appearance")
		local t22 = {}

		pcall(function()
			local t23 = {}

			for k, v in pairs(v33:GetThemes()) do
				local Name = type(k) == "string" and k or type(v) == "string" and v or type(v) == "table" and v.Name or nil

				if type(Name) == "string" and not t23[Name] then
					t23[Name] = true
					table.insert(t22, Name)
				end
			end
		end)
		table.sort(t22)

		local v248 = table.find(t22, "NEOX")

		if v248 then
			table.remove(t22, v248)
		end

		table.insert(t22, 1, "NEOX")
		Settings:AddDropdown("NX_Theme", {
			Text = "Theme",
			Values = t22,
			Default = 1,
			Callback = function(p118)
				pcall(function()
					v33:SetTheme(p118)
				end)
			end
		})
		Settings:AddToggle("NX_SeeThrough", {
			Text = "See-Through Window",
			Default = false,
			Callback = function(p119)
				pcall(function()
					u67:ToggleTransparency(p119)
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
					u67:SetUIScale(p120)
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
				local v250 = Enum.KeyCode[tostring(p121)]

				if v250 then
					pcall(function()
						u67:SetToggleKey(v250)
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
				local v254 = table.clone(t19)
				local default = type(picker.default) == "string" and picker.default ~= "" and picker.default or "None"

				if not table.find(v254, default) then
					table.insert(v254, 2, default)
				end

				picker.bound = default ~= "None" and default or nil
				Settings3:AddDropdown(picker.key, {
					Text = picker.text,
					Values = v254,
					Default = default,
					Callback = function(p123)
						picker.bound = p123 and p123 ~= "None" and p123 or nil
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
					if not (type(isfolder) == "function" and isfolder(v)) then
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
				local v268 = string.match(tostring(v), "([^/\\]+)%.json$")

				if v268 then
					table.insert(t25, v268)
				end
			end

			table.sort(t25)

			return t25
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

				if kind ~= "boolean" and kind ~= "number" and kind ~= "string" then
					return nil
				end

				return Value
			end

			local t26 = {}
			local v276 = type(Value) == "table" and Value or {}

			for k, v in pairs(v276) do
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
				local v282 = t2.Registry[v]
				local v283 = not v282.nosave and v269(v282) or nil

				if v283 ~= nil then
					t27[v] = {
						kind = v282.kind,
						value = v283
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
				local v288 = t2.Registry[k]

				if v288 and not v288.nosave and type(v) == "table" and v.value ~= nil then
					table.insert(t29, {
						entry = v288,
						value = v.value
					})
				end
			end

			table.sort(t29, function(p130, p131)
				local v289 = t28[p130.entry.kind]

				v289 = v289 or 6

				local v290 = t28[p131.entry.kind] or 6

				if v289 == v290 then
					return p130.entry.order < p131.entry.order
				end

				return v289 < v290
			end)

			local n3 = 0

			for _, v in ipairs(t29) do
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
		t24.encode = function(p132)
			local ok2, result2 = pcall(function()
				return HttpService:JSONEncode(p132)
			end)
			local v296 = ok2 and result2 or nil

			return v296
		end
		t24.decode = function(p133)
			local ok2, result2 = pcall(function()
				return HttpService:JSONDecode(p133)
			end)
			local v299 = ok2 and result2 or nil

			return v299
		end
		t24.ago = function(p134)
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
		t24.autoName = function()
			if not t24.canFiles then
				return nil
			end

			local ok2, result2 = pcall(isfile, t24.AUTOLOAD)

			if not ok2 or not result2 then
				return nil
			end

			local ok3, result3 = pcall(readfile, t24.AUTOLOAD)
			local v305 = ok3 and t24.clean(result3)
			local v306 = v305 or ""

			return v306 ~= "" and v306 or nil
		end
		t24.status = function()
			if not t24.statusRef then
				return
			end

			local v308 = "Current: " .. (t24.current or "none loaded")
			local v309 = "Last saved: " .. t24.ago(t24.savedAt)
			local autoLoad = t24.autoName() or "off"
			local t30 = {
				v308,
				v309,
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

			local v311 = t24.list()

			pcall(function()
				t24.drop:Refresh(v311)
			end)

			if p135 and table.find(v311, p135) then
				t24.selected = p135
				pcall(function()
					t24.drop:Select(p135)
				end)
			end
		end
		t24.save = function(p136, p137)
			local v312 = t24.clean(p136)

			if v312 == "" then
				v194("Config", "Type a config name first.")

				return false
			end

			local v313 = t24.encode(t24.payload())

			if t24.canFiles then
				if v313 and t24.ensureFolders() and pcall(writefile, t24.path(v312), v313) then
					local now = os.clock()

					t24.current = v312
					t24.savedAt = now
					t24.savedText = v313

					if not p137 then
						v194("Config Saved", "Saved as \"" .. v312 .. "\".")
					end

					t24.refresh(v312)
					t24.status()

					return true
				end
			end

			v194("Save Failed", t24.canFiles and "Could not write the config file." or "Your executor does not support saving files.")

			return false
		end
		t24.load = function(p138, p139)
			local v315 = t24.clean(p138)
			local ok2, result2 = pcall(readfile, t24.path(v315))
			local v318 = ok2 and t24.decode(result2) or nil

			if type(v318) ~= "table" then
				if not p139 then
					v194("Load Failed", "Could not read \"" .. v315 .. "\".")
				end

				return false
			end

			local v319 = t24.apply(v318)

			t24.current = v315
			t24.savedText = t24.encode(t24.payload())

			if not p139 then
				v194("Config Loaded", "\"" .. v315 .. "\": applied " .. v319 .. " settings.")
			end

			t24.status()

			return true, v319
		end

		local function v320()
			if t24.selected then
				return true
			end

			v194("Config", "Pick a config in Select Config first.")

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
				local v322 = type(p140) == "table" and p140[1] or p140

				t24.selected = v322 and t24.clean(v322) or nil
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
				if v320() then
					t24.load(t24.selected)
				end
			end
		})
		Config:Button({
			Title = "Overwrite Selected",
			Callback = function()
				if v320() then
					t24.save(t24.selected)
				end
			end
		})
		Config:Button({
			Title = "Rename Selected",
			Callback = function()
				if not v320() then
					return
				end

				local selected = t24.selected
				local v325 = t24.clean(t24.typed)

				if v325 == "" or v325 == selected then
					v194("Config", "Type the new name in Config Name first.")

					return
				end

				local ok2, result2 = pcall(readfile, t24.path(selected))

				if not ok2 or type(result2) ~= "string" or not pcall(writefile, t24.path(v325), result2) then
					v194("Rename Failed", "Could not rename that config.")

					return
				end

				if type(delfile) == "function" then
					pcall(delfile, t24.path(selected))

					if t24.autoName() == selected then
						pcall(writefile, t24.AUTOLOAD, v325)
					end

					if t24.current == selected then
						t24.current = v325
					end
				else
					if t24.autoName() == selected then
						pcall(writefile, t24.AUTOLOAD, v325)
					end

					if t24.current == selected then
						t24.current = v325
					end
				end

				v194("Config", "Renamed to \"" .. v325 .. "\".")
				t24.refresh(v325)
				t24.status()
			end
		})
		Config:Button({
			Title = "Delete Selected",
			Callback = function()
				if not v320() then
					return
				end

				local selected = t24.selected
				local ok2, result2 = pcall(isfile, t24.path(selected))

				if not t24.canFiles or type(delfile) ~= "function" or not ok2 or not result2 then
					v194("Delete Failed", "Could not delete that config.")

					return
				end

				pcall(delfile, t24.path(selected))

				if t24.autoName() == selected then
					pcall(delfile, t24.AUTOLOAD)
				end

				if t24.current == selected then
					t24.current = nil
				end

				v194("Config", "Deleted \"" .. selected .. "\".")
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

				if p142 and t24.autoName() and not (t24.selected or t24.current) then
					return
				end

				if p142 then
					local selected = t24.selected or t24.current

					if not selected then
						v194("Config", "Pick or save a config first, then turn this on.")

						return
					end

					t24.ensureFolders()
					pcall(writefile, t24.AUTOLOAD, selected)
					v194("Config", "\"" .. selected .. "\" will load when the script starts.")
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
					v194("Config", "Load or save a config first; auto save keeps that one up to date.")
				end
			end
		})

		local Config3 = t2.section("Config", "Clipboard")

		Config3:Button({
			Title = "Export Settings To Clipboard",
			Callback = function()
				local v334 = t24.encode(t24.payload())
				local setclipboard_ = setclipboard or toclipboard

				if v334 and type(setclipboard_) == "function" and pcall(setclipboard_, v334) then
					v194("Exported", "Settings copied to clipboard.")

					return
				end

				v194("Export Failed", "Your executor does not support the clipboard.")
			end
		})
		Config3:Input({
			Title = "Paste Settings",
			Value = "",
			Placeholder = "Paste exported settings here",
			Callback = function(p144)
				t24.importText = tostring(p144 or "")
			end
		})
		Config3:Button({
			Title = "Import Pasted Settings",
			Callback = function()
				local v336 = string.match(tostring(t24.importText or ""), "^%s*(.-)%s*$")

				if v336 == "" then
					v194("Import Failed", "Paste exported settings into the box first.")

					return
				end

				local v337 = t24.decode(v336)

				if type(v337) ~= "table" then
					v194("Import Failed", "That is not valid exported settings.")

					return
				end

				local v338 = t24.apply(v337)

				if v338 == 0 then
					v194("Import Failed", "Nothing in there matched this script.")

					return
				end

				v194("Imported", "Applied " .. v338 .. " settings. Save them as a config to keep them.")
			end
		})
		t2.section("Config", "Reset"):Button({
			Title = "Reset All Settings To Default",
			Callback = function()
				if os.clock() - t24.resetArmed > 4 then
					t24.resetArmed = os.clock()
					v194("Reset", "Tap again within 4 seconds to reset every setting to default.")

					return
				end

				t24.resetArmed = 0

				local t31 = {}

				for _, v in ipairs(t2.order) do
					local v342 = t2.Registry[v]

					if v342.default ~= nil and not v342.nosave then
						local default = v342.default

						if v342.kind == "Color" then
							local ok2, result2 = pcall(function()
								return default:ToHex()
							end)

							default = ok2 and result2 or nil
						end

						if default ~= nil then
							t31[v] = {
								kind = v342.kind,
								value = default
							}
						end
					end
				end

				local v346 = t24.apply(t31)

				t24.current = nil
				t24.status()
				v194("Reset", "Reset " .. v346 .. " settings to default.")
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

				if t24.autoSave and t24.current and t24.canFiles then
					local v347 = t24.encode(t24.payload())

					if v347 and v347 ~= t24.savedText then
						t24.save(t24.current, true)
					end
				end

				t24.status()
			end
		end)
		pcall(function()
			u67:SelectTab(1)
		end)
		v194(t2.TITLE, "Loaded Successfully! Press RightControl to hide or show the menu.")
		task.delay(1, function()
			if not t2.alive then
				return
			end

			local v348 = t24.autoName()

			if not v348 then
				return
			end

			local v349, v350 = t24.load(v348, true)

			if v349 then
				t24.refresh(v348)
				v194("Config Auto-Loaded", "\"" .. v348 .. "\": applied " .. tostring(v350) .. " settings.")
			end
		end)
	end
	t2.unload = function()
		if not t2.alive then
			return
		end

		for _, v in ipairs(t2.order) do
			local v353 = t2.Registry[v]

			if v353.kind == "Toggle" and v353.obj.Value == true and v353.default ~= true then
				pcall(function()
					v353.obj:SetValue(false)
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
				u67:Destroy()
			end)
		end

		if _G_.NEOX_TAS_Unload == t2.unload then
			_G_.NEOX_TAS_Unload = nil
		end
	end
	_G_.NEOX_TAS_Unload = t2.unload

	return t9
end

local v358 = v16()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")
local GuiService = game:GetService("GuiService")
local NX = v358.NX
local LocalPlayer = Players.LocalPlayer
local t32 = {
	alive = true,
	markers = {},
	fxHidden = {},
	noclipParts = {},
	fails = {},
	blocked = {},
	tried = {},
	phase = "throw",
	phaseSince = os.clock(),
	cycleThrows = 0,
	lastPress = 0,
	resultSince = nil,
	tomShotAt = 0,
	stats = {
		throws = 0,
		perfect = 0,
		xp = 0,
		bars = 0,
		seeds = 0,
		capacity = 0,
		placed = 0,
		sold = 0,
		fused = 0,
		claims = 0,
		shots = 0
	}
}
local t33 = {
	autoThrow = false,
	instantThrow = false,
	sellAt = 5,
	autoTrain = false,
	autoXpBoost = false,
	trainToZone = false,
	luckPriority = false,
	autoItems = false,
	autoBasket = false,
	autoHarvestMutate = false,
	rareAlerts = false,
	autoSellRarity = false,
	sellRarities = {},
	invPick = {},
	gardenPick = {},
	seedPick = nil,
	alertRarity = nil,
	cycleThrows = 10,
	cycleTrain = 60,
	resultDelay = 0.3,
	autoPlace = false,
	autoSell = false,
	sellRare = false,
	autoFuse = false,
	autoBar = false,
	autoCapacity = false,
	autoSeed = false,
	autoDaily = false,
	autoGifts = false,
	autoOffline = false,
	autoTomJoin = false,
	autoTomFire = false,
	autoTomSmash = false,
	autoTomChest = false,
	autoHarvestBuy = false,
	walkSpeed = 16,
	jumpPower = 50,
	flySpeed = 60,
	infJump = false,
	antiAfk = false,
	autoReconnect = false,
	placePick = nil,
	playerPick = nil
}

local function v372(p145)
	return t33[p145] == true
end
local function v373(p146)
	local v374 = t32.blocked[p146]

	return v374 ~= nil and os.clock() < v374
end

local t34 = {}
local t35 = {}

local function v377(p147, ...)
	local ok, result, result2, result3 = pcall(p147, ...)

	if ok then
		return result, result2, result3
	end

	return nil
end
local function v382(p148, p149)
	local connection = p148:Connect(function(...)
		local ok, result = pcall(p149, ...)

		if not ok then
			warn("[NEOX HUB] " .. tostring(result))
		end
	end)

	table.insert(t34, connection)

	return connection
end
local function v386(p150, p151, p152)
	if t35[p150] then
		return
	end

	local t36 = {}

	t35[p150] = t36
	task.spawn(function()
		if t32.alive then
			if t35[p150] == t36 then
				while true do
					local ok, result = pcall(p152)

					if not ok then
						warn("[NEOX HUB] " .. p150 .. ": " .. tostring(result))
					end

					if t35[p150] == t36 then
						if p151 and p151 > 0 then
							task.wait(p151)
						else
							task.wait()
						end

						if t32.alive and t35[p150] == t36 then
							continue
						end
					end

					break
				end
			end
		end
	end)
end
local function v390(p153)
	t35[p153] = nil
end
local function v391(p154, p155)
	NX.notify(p154, p155, 4)
end
local function v392()
	return LocalPlayer.Character
end
local function v393()
	local v394 = v392()

	return v394 and v394:FindFirstChild("HumanoidRootPart")
end
local function v395()
	local v396 = v392()

	return v396 and v396:FindFirstChildOfClass("Humanoid")
end
local function v397(p156)
	local v398 = v393()

	if not v398 or v398.Anchored then
		return false
	end

	local cFrame = typeof(p156) == "CFrame" and p156 or CFrame.new(p156)

	v398.AssemblyLinearVelocity = Vector3.zero
	v398.CFrame = cFrame

	return true
end
local function v400(p157, p158)
	local v401 = t32.tried[p157]

	if v401 and os.clock() < v401 then
		return true
	end

	if p158 then
		t32.tried[p157] = os.clock() + p158
	end

	return false
end
local function v402(p159)
	return Vector3.new(p159.X, 0, p159.Z)
end

local t37

t37 = {
	cache = {},
	req = function(p160)
		if not p160 then
			return nil
		end

		local v404 = t37.cache[p160]

		if v404 ~= nil then
			return v404 or nil
		end

		local v405 = false
		local result

		if p160:IsA("ModuleScript") then
			v405, result = pcall(require, p160)
		end

		if v405 and type(result) == "table" then
			t37.cache[p160] = result

			return result
		end

		return nil
	end
}

local t38

t38 = {
	balance = function()
		return t37.req(ReplicatedStorage:FindFirstChild("Balance"))
	end,
	zones = function()
		return t37.req(ReplicatedStorage:FindFirstChild("ZoneConfig"))
	end,
	tomPath = function()
		return t37.req(ReplicatedStorage:FindFirstChild("BigTomPath"))
	end,
	client = function()
		local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")

		return t37.req(PlayerScripts and PlayerScripts:FindFirstChild("ClientState"))
	end,
	remote = function(p161)
		local Remotes = ReplicatedStorage:FindFirstChild("Remotes")

		return Remotes and Remotes:FindFirstChild(p161)
	end,
	request = function(p162, p163)
		local Request = t38.remote("Request")

		if not Request then
			return false, "Not connected"
		end

		local InvokeServer = Request.InvokeServer
		local ok, result, result2 = pcall(InvokeServer, Request, p162, p163 or {})

		if ok then
			return result, result2
		end

		return false, "Connection problem"
	end,
	short = function(p164)
		local v415 = t38.balance()
		local Short = v415 and v415.Short

		if Short then
			Short = v377(v415.Short, tonumber(p164) or 0)
		end

		if type(Short) == "string" then
			return Short
		end

		return tostring(math.floor(tonumber(p164) or 0))
	end
}

local t39 = {
	n = function(p165)
		return tonumber(LocalPlayer:GetAttribute(p165)) or 0
	end
}

t39.money = function()
	return t39.n("Money")
end
t39.plants = function()
	local v418 = t38.client()

	return v418 and type(v418.plants) == "table" and v418.plants or {}
end
t39.income = function(p166)
	if tonumber(p166.income) then
		return tonumber(p166.income)
	end

	local v419 = t38.balance()

	if v419 then
		if v419.Income then
			return tonumber(v377(v419.Income, tonumber(p166.rarity) or 1, p166.size, p166.mutation, 1, p166.plant)) or 0
		end
	end

	return 0
end
t39.split = function()
	local t40 = {}
	local t41 = {}

	for _, v in ipairs(t39.plants()) do
		if type(v) == "table" and v.id then
			if v.placed then
				table.insert(t40, v)
			else
				table.insert(t41, v)
			end
		end
	end

	return t40, t41
end
t39.rarityName = function(p167)
	local v424 = t38.balance()
	local Rarities = v424 and v424.Rarities

	if Rarities then
		Rarities = v424.Rarities[tonumber(p167.rarity) or 1]
	end

	local name = type(Rarities) == "table" and (Rarities.name or Rarities[1])

	if not name then
		name = tostring(Rarities or "?")
	end

	return name
end
t39.isRare = function(p168)
	local v427 = t38.balance()
	local SecretTier = v427 and v427.SecretTier

	SecretTier = SecretTier or 10

	if tonumber(p168.rarity) ~= SecretTier then
		if not p168.odds then
			if not p168.mutation or p168.mutation == 1 or p168.mutation == "None" or p168.mutation == 0 then
				return false
			end

			return true
		end
	end

	return true
end
t39.distance = function()
	local v429 = t38.balance()
	local Strength = t39.n("Strength")

	return tonumber(v429 and v429.DistanceMax and v377(v429.DistanceMax, Strength)) or 0
end
t39.zoneFor = function(p169)
	local v431 = t38.zones()

	if not v431 or type(v431.List) ~= "table" then
		return nil
	end

	local v432

	for _, v in ipairs(v431.List) do
		if type(v) == "table" then
			if (tonumber(v.start) or 0) <= p169 then
				v432 = v
			end
		end
	end

	return v432
end
t39.zoneIndex = function()
	local v435 = t38.balance()
	local ZoneStrength = v435

	ZoneStrength = ZoneStrength and v435.ZoneStrength

	if type(ZoneStrength) ~= "table" then
		return 1, nil
	end

	local Strength = t39.n("Strength")
	local n4 = 1

	for i = 1, #ZoneStrength do
		if (tonumber(ZoneStrength[i]) or math.huge) <= Strength then
			n4 = i
		end
	end

	return n4, tonumber(ZoneStrength[n4 + 1])
end
t39.luckEvent = function()
	local serverTimeNow = workspace:GetServerTimeNow()
	local v441 = tonumber(workspace:GetAttribute("LuckEventUntil")) or 0
	local v442 = tonumber(workspace:GetAttribute("ServerLuckUntil")) or 0

	return v441 > serverTimeNow or v442 > serverTimeNow
end
t39.items = function()
	local attribute = LocalPlayer:GetAttribute("Items")

	if type(attribute) ~= "string" or attribute == "" then
		return {}
	end

	local ok, result = pcall(HttpService.JSONDecode, HttpService, attribute)

	return ok and type(result) == "table" and result or {}
end
t39.boostLeft = function(p170)
	local v446 = tonumber(LocalPlayer:GetAttribute("Boost_" .. p170)) or 0
	local v447 = v446 - workspace:GetServerTimeNow()

	if v447 > 0 then
		return v447
	end

	if v446 > 0 and v446 < 100000 then
		return v446
	end

	return 0
end
t39.plot = function()
	local attribute = LocalPlayer:GetAttribute("Plot")
	local Map = workspace:FindFirstChild("Map")
	local Plots = Map and Map:FindFirstChild("Plots")

	return attribute and Plots and Plots:FindFirstChild(attribute)
end
t39.pad = function(p171)
	local Map = workspace:FindFirstChild("Map")
	local descendants = Map and Map:GetDescendants() or {}

	for _, descendant in ipairs(descendants) do
		if descendant:IsA("Model") then
			if descendant.Name == "Demicercle" and descendant:GetAttribute("Kind") == p171 then
				return descendant
			end
		end
	end

	return nil
end

local t42 = {
	press = function(p172, p173)
		if UserInputService:GetFocusedTextBox() then
			return false
		end

		local ok = pcall(function()
			local VirtualInputManager = game:GetService("VirtualInputManager")

			VirtualInputManager:SendKeyEvent(true, p172, false, game)
			task.wait(p173 or 0.03)
			VirtualInputManager:SendKeyEvent(false, p172, false, game)
		end)

		if not ok then
			if not t32.vimWarned then
				t32.vimWarned = true
				v391("NEOX HUB", "Your executor can't send key presses, so auto throwing can't run.")
			end
		end

		return ok
	end
}

t42.prompt = function(p174)
	if not p174 then
		return false
	end

	if type(fireproximityprompt) == "function" then
		if pcall(fireproximityprompt, p174) then
			return true
		end
	end

	return t42.press(p174.KeyboardKeyCode, (p174.HoldDuration or 0) + 0.05)
end

local t43

t43 = {
	state = function()
		local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
		local ThrowFX = PlayerGui and PlayerGui:FindFirstChild("ThrowFX")

		return ThrowFX and ThrowFX:GetAttribute("State") or "idle"
	end,
	strip = function()
		local Map = workspace:FindFirstChild("Map")
		local Canyon = Map and Map:FindFirstChild("Canyon")

		return Canyon and Canyon:FindFirstChild("LaunchStrip")
	end,
	power = function()
		local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
		local HudLancer = PlayerGui and PlayerGui:FindFirstChild("HudLancer")
		local Jauge = HudLancer and HudLancer:FindFirstChild("Jauge")

		if not Jauge or not Jauge.Visible then
			return nil
		end

		local Capsule = Jauge:FindFirstChild("Capsule")
		local Curseur = Capsule and Capsule:FindFirstChild("Curseur")

		if Curseur then
			return (317 - Curseur.Position.Y.Offset) / 304
		end

		return nil
	end,
	perfectAt = function()
		local v468 = t38.balance()

		return 1 - (v468 and tonumber(v468.PerfectBand) or 0.08)
	end,
	onStrip = function()
		local v469 = t43.strip()
		local v470 = v393()

		if not v469 or not v470 then
			return false
		end

		local v471 = v469.CFrame:PointToObjectSpace(v470.Position)
		local v472 = v469.Size / 2

		return math.abs(v471.X) < v472.X - 2 and math.abs(v471.Z) < v472.Z and v471.Y > -1 and v471.Y < 7
	end,
	goStrip = function()
		local v473 = t43.strip()

		if not v473 then
			return false
		end

		if t43.onStrip() then
			return true
		end

		local Position = (v473.CFrame * CFrame.new(0, v473.Size.Y / 2 + 3, 0)).Position

		return v397(CFrame.lookAt(Position, Position + Vector3.new(0, 0, -1)))
	end
}
t43.step = function(p175)
	local v475 = t43.state()

	if v475 == "aiming" then
		t32.resultSince = nil

		local v476 = t43.power()
		local v477 = t43.perfectAt() + 0.01

		if v476 and v477 <= v476 and os.clock() - t32.lastPress > 0.6 and t42.press(Enum.KeyCode.Space) then
			t32.lastPress = os.clock()

			local stats = t32.stats

			stats.throws += 1

			local stats2 = t32.stats

			stats2.perfect += 1
		end

		t43.note = "Aiming for a perfect throw"

		return true
	end

	if v475 ~= "result" then
		t32.resultSince = nil

		if v475 == "idle" then
			return false
		end

		t43.note = "Seed in the air"

		return true
	end

	t32.resultSince = t32.resultSince or os.clock()

	if (t33.resultDelay or 0.3) <= os.clock() - t32.resultSince and os.clock() - t32.lastPress > 0.6 then
		if t42.press(p175 and LocalPlayer:GetAttribute("TutorialDone") == true and Enum.KeyCode.Space or Enum.KeyCode.Backspace) then
			t32.lastPress = os.clock()
			t32.resultSince = nil
			t32.cycleThrows += 1
		end
	end

	t43.note = "Collecting the plant"

	return true
end

local t44 = {
	prompt = function()
		local v481 = t39.plot()
		local BarStation = v481 and v481:FindFirstChild("BarStation")
		local Bar = BarStation and BarStation:FindFirstChild("Bar")
		local TrainSpot = Bar and Bar:FindFirstChild("TrainSpot")

		return TrainSpot and TrainSpot:FindFirstChild("TrainPrompt"), TrainSpot
	end,
	active = function()
		local v485 = v392()

		return v485 ~= nil and v485:GetAttribute("Training") ~= nil and v485:GetAttribute("Training") ~= false
	end
}

t44.spotPos = function()
	local _, v487 = t44.prompt()

	if not v487 then
		return nil
	end

	if v487:IsA("Attachment") then
		return v487.WorldPosition
	end

	if v487:IsA("BasePart") then
		return v487.Position
	end

	return nil
end
t44.start = function()
	if t44.active() then
		return true
	end

	local v488 = t44.prompt()
	local v489 = t44.spotPos()
	local v490 = v393()

	if not v488 or not v489 or not v490 then
		return false
	end

	if (v490.Position - v489).Magnitude > 6 then
		v397(CFrame.new(v489 + Vector3.new(0, 3, 0)))
		task.wait(0.35)
	end

	t42.prompt(v488)
	task.wait(1.2)

	return t44.active()
end
t44.stop = function()
	if t44.active() then
		t38.request("StopTrain")
		task.wait(0.5)
	end
end
t44.onEvent = function(p176, p177)
	if p176 == "XPOffer" and v372("autoXpBoost") then
		if type(p177) == "table" and p177.id ~= nil then
			task.delay(0.3, function()
				if t38.request("XPBoost", {
					id = p177.id
				}) then
					local stats = t32.stats

					stats.xp += 1
				end
			end)
		end
	end
end

local t45 = {
	state = function()
		return workspace:GetAttribute("BigTomState")
	end,
	inCart = function()
		return LocalPlayer:GetAttribute("BigTomCart") ~= nil and LocalPlayer:GetAttribute("BigTomCart") ~= false
	end
}

t45.busy = function()
	local v493 = t45.state()

	if v493 == "board" then
		if v372("autoTomJoin") and not t45.inCart() then
			return true
		end
	end

	if v493 == "fight" then
		if v372("autoTomFire") and t45.inCart() then
			return true
		end
	end

	if v493 == "smash" and v372("autoTomSmash") then
		return true
	end

	if v493 == "chest" and v372("autoTomChest") and not v400("tomchest", nil) then
		return true
	end

	return false
end
t45.config = function()
	local v494 = t38.balance()

	return v494 and v494.BigTom
end
t45.turkeys = function()
	local t46 = {}

	for _, descendant in ipairs(workspace:GetDescendants()) do
		if descendant:IsA("Model") and descendant.Name == "HarvestTurkey" then
			local ok, result = pcall(function()
				return descendant:GetPivot().Position
			end)

			if ok and result then
				table.insert(t46, result)
			end
		end
	end

	return t46
end
t45.step = function()
	local v500 = t45.state()
	local v501 = v393()
	local v502 = t45.config()

	if not v500 or not v501 or not v502 then
		return
	end

	if v500 == "board" and v372("autoTomJoin") and not t45.inCart() and not v400("tomjoin", nil) then
		local v503 = t38.tomPath()
		local Station = v503 and v503.Station

		if typeof(Station) == "Vector3" then
			v397(CFrame.new(Station + Vector3.new(2.6, 4, 6)))
			task.wait(0.4)
		end

		local BigTom, v506 = t38.request("BigTom", {
			what = "join"
		})

		v400("tomjoin", BigTom and 60 or 4)

		if BigTom then
			v391("Big Tom", "Joined the Big Tom fight.")
		elseif v506 and v506 ~= "" then
			t45.note = tostring(v506)
		end
	elseif v500 == "fight" and v372("autoTomFire") and t45.inCart() then
		if t32.tomShotAt <= os.clock() then
			local v507 = t38.tomPath()
			local Boss = v502.Boss

			if v507 and v507.ChargeFor and typeof(Boss) == "Vector3" then
				task.spawn(t38.request, "BigTom", {
					what = "fire",
					charge = math.clamp(tonumber(v377(v507.ChargeFor, (v402(v501.Position) - v402(Boss)).Magnitude)) or 0.5, 0, 1)
				})

				local stats = t32.stats

				stats.shots += 1
			end

			t32.tomShotAt = os.clock() + (tonumber(v502.Reload) or 1) + 0.08
		end
	elseif v500 == "smash" and v372("autoTomSmash") then
		local v510
		local v511

		for _, v in ipairs(t45.turkeys()) do
			local Magnitude = (v402(v) - v402(v501.Position)).Magnitude

			if not v511 or Magnitude < v511 then
				v510 = v
				v511 = Magnitude
			end
		end

		if v510 and v511 > 4 then
			v397(CFrame.new(Vector3.new(v510.X, v501.Position.Y, v510.Z)))
		end
	elseif v500 == "chest" and v372("autoTomChest") and not v400("tomchest", nil) then
		local Chest = v502.Chest
		local BigTom, v517, s4, v519

		if typeof(Chest) == "Vector3" then
			v397(CFrame.new(Chest + Vector3.new(0, 4, 8)))
			task.wait(0.4)
			BigTom = t38.request("BigTom", {
				what = "chest"
			})
			v517 = v400
			s4 = "tomchest"
			v519 = BigTom and 300 or 5
		else
			BigTom = t38.request("BigTom", {
				what = "chest"
			})
			v517 = v400
			s4 = "tomchest"
			v519 = BigTom and 300 or 5
		end

		v517(s4, v519)

		if BigTom then
			local stats = t32.stats

			stats.claims += 1
		end
	end
end

local t47 = {}
local t48 = {
	worstPlaced = function(p178)
		local v523

		for _, v in ipairs(p178) do
			local v526 = t39.income(v)

			if not v523 or v526 < v523 then
				v523 = v526
			end
		end

		return v523
	end
}
local t49 = {
	bar = function()
		local v528 = t38.balance()
		local v529 = t38.client()

		if not v528 or not v529 then
			return false
		end

		local Bar = tonumber(v529.bar) or t39.n("Bar")
		local Bars = v528.Bars
		local BuyBar, stats

		if Bars then
			local v534 = v528.Bars[(Bar or 1) + 1]

			if type(v534) == "table" then
				if not (t39.money() < (tonumber(v534.price) or math.huge)) and not v400("bar", nil) then
					BuyBar = t38.request("BuyBar")

					local v535 = v400
					local s5 = "bar"
					local v537 = BuyBar and 1 or 20

					v535(s5, v537)

					if BuyBar then
						stats = t32.stats
						stats.bars += 1
					end

					return BuyBar
				end
			end
		elseif type(Bars) == "table" then
			if not (t39.money() < (tonumber(Bars.price) or math.huge)) and not v400("bar", nil) then
				BuyBar = t38.request("BuyBar")
				v400("bar", BuyBar and 1 or 20)

				if BuyBar then
					stats = t32.stats
					stats.bars += 1
				end

				return BuyBar
			end
		end

		return false
	end,
	capacityCost = function()
		local v538 = t38.balance()
		local v539 = t38.client()

		if v538 then
			if v539 then
				if v538.CapacityCost then
					local v540 = tonumber(v539.capacityBase) or tonumber(v539.capacity) or 8

					if (tonumber(v538.CapacityMax) or 30) <= v540 then
						return nil
					end

					return tonumber(v377(v538.CapacityCost, v540)), v540
				end
			end
		end

		return nil
	end
}

t49.capacity = function()
	local v541 = t49.capacityCost()

	if v541 and not (t39.money() < v541) then
		if not v400("cap", nil) then
			local BuyCapacity = t38.request("BuyCapacity")

			v400("cap", BuyCapacity and 1 or 20)

			if BuyCapacity then
				local stats = t32.stats

				stats.capacity += 1
			end

			return BuyCapacity
		end
	end

	return false
end
t49.seedInfo = function()
	local v544 = t38.balance()
	local v545 = t38.client()

	if not v544 or not v545 then
		return nil
	end

	local t50 = {}
	local n5 = 1
	local seeds = type(v545.seeds) == "table" and v545.seeds or {}

	for _, seed in ipairs(seeds) do
		local v551 = tonumber(seed)

		if v551 then
			t50[v551] = true

			if n5 < v551 then
				n5 = v551
			end
		end
	end

	local v552
	local n6 = -1

	for k in pairs(t50) do
		local Seeds = v544.Seeds and v544.Seeds[k]
		local v556 = type(Seeds) == "table" and tonumber(Seeds.luck) or 0

		if n6 < v556 then
			v552 = k
			n6 = v556
		end
	end

	return t50, n5, v552, tonumber(v545.seed)
end
t49.seed = function()
	local v557 = t38.balance()
	local v558, v559, v560, v561 = t49.seedInfo()

	if not v557 or not v558 then
		return false
	end

	local v562 = false
	local v563 = v559 + 1
	local Seeds = v557.Seeds and v557.Seeds[v563]

	if type(Seeds) == "table" and tonumber(Seeds.price) and not v400("seed", nil) then
		local SeedShut = v557.SeedShut and v377(v557.SeedShut, v563)
		local v566 = not Seeds.catches

		if not v566 then
			v566 = t39.n("WTCatches") >= (tonumber(Seeds.catches) or 0)
		end

		if not SeedShut and v566 then
			local v567 = t39.money()

			if tonumber(Seeds.price) <= v567 then
				local BuySeed = t38.request("BuySeed", {
					i = v563
				})

				v400("seed", BuySeed and 1 or 20)

				if BuySeed then
					local stats = t32.stats

					stats.seeds += 1
					v562 = true
					v560 = v563
				end
			end
		end
	end

	if v560 and v560 ~= v561 and not v400("equipseed", nil) then
		local EquipSeed = t38.request("EquipSeed", {
			i = v560
		})

		v400("equipseed", EquipSeed and 2 or 15)
		v562 = v562 or EquipSeed
	end

	return v562
end

local t51 = {
	daily = function()
		if LocalPlayer:GetAttribute("DailyReady") ~= true then
			return false
		end

		local ClaimDaily = t38.request("ClaimDaily")

		if ClaimDaily then
			local stats = t32.stats

			stats.claims += 1
		end

		return ClaimDaily
	end,
	gifts = function()
		local v574 = t38.balance()

		if not v574 or type(v574.Gifts) ~= "table" then
			return false
		end

		local t52 = {}
		local attribute = LocalPlayer:GetAttribute("GiftsClaimed") or ""

		for match in tostring(attribute):gmatch("%d+") do
			t52[tonumber(match)] = true
		end

		local serverTimeNow = tonumber(LocalPlayer:GetAttribute("SessionStart")) or workspace:GetServerTimeNow()
		local v579 = workspace:GetServerTimeNow() - serverTimeNow
		local v580 = false

		for i, gift in ipairs(v574.Gifts) do
			if not (t52[i] or type(gift) ~= "table") then
				if (tonumber(gift.at) or math.huge) - 1 <= v579 then
					if t38.request("ClaimGift", {
						i = i
					}) then
						local stats = t32.stats

						stats.claims += 1
						v580 = true
					end

					task.wait(0.3)
				end
			end
		end

		return v580
	end,
	offline = function()
		local CollectOffline = t38.request("CollectOffline")

		if CollectOffline then
			local stats = t32.stats

			stats.claims += 1
		end

		return CollectOffline
	end,
	harvest = function()
		local v586 = t38.balance()
		local Stand = v586 and v586.Harvest and v586.Harvest.Stand

		if type(Stand) ~= "table" then
			return false
		end

		local v588 = Stand[t39.n("HarvestStep") + 1]

		if type(v588) == "table" then
			if not (t39.n("Cranberries") < (tonumber(v588.price) or math.huge)) then
				local HarvestBuy = t38.request("HarvestBuy")

				if HarvestBuy then
					local stats = t32.stats

					stats.claims += 1
				end

				return HarvestBuy
			end
		end

		return false
	end
}
local t53 = {}

t53.find = function()
	if t53.conn then
		return t53.conn
	end

	local getconnections_2 = getconnections or get_signal_cons

	if type(getconnections_2) ~= "function" then
		return nil
	end

	local ok, result = pcall(getconnections_2, RunService.Heartbeat)

	if not ok or type(result) ~= "table" then
		return nil
	end

	local getconstants_ = getconstants or debug and debug.getconstants

	for _, v in ipairs(result) do
		local Function = v.Function

		if type(Function) == "function" then
			local ok2, result2, result3 = pcall(debug.info, Function, "sl")

			if not ok2 then
				continue
			end

			if type(result2) ~= "string" or not result2:find("ThrowClient", 1, true) then
				continue
			end

			local v602 = result3 == 3039

			if not (v602 or type(getconstants_) ~= "function") then
				local ok3, result4 = pcall(getconstants_, Function)

				if ok3 and type(result4) == "table" then
					for _, v2 in pairs(result4) do
						if v2 == "Loaded" then
							v602 = true

							break
						end
					end
				end
			end

			if v602 then
				t53.conn = v

				return v
			end
		end
	end

	return nil
end
t53.pause = function()
	local v607 = t53.find()

	if not v607 then
		return false
	end

	if not t53.paused then
		if not pcall(function()
			v607:Disable()
		end) then
			return false
		end

		t53.paused = true
	end

	return true
end
t53.resume = function()
	if t53.conn and t53.paused then
		pcall(function()
			t53.conn:Enable()
		end)
		t53.paused = false
	end
end

local t54 = {
	launchCF = function()
		local v609 = t43.strip()
		local v610 = v393()

		if not v609 or not v610 then
			return nil
		end

		local v611 = v609.Size / 2
		local Position = (v609.CFrame * CFrame.new(math.clamp(v609.CFrame:PointToObjectSpace(v610.Position).X, -v611.X + 8, v611.X - 8), v611.Y + 3, -1)).Position

		return CFrame.lookAt(Position, Position + Vector3.new(0, 0, -1))
	end,
	hold = function(p179)
		local v613 = v393()

		if not v613 then
			return false
		end

		v613.Anchored = false
		v613.AssemblyLinearVelocity = Vector3.zero
		v613.CFrame = p179
		v613.Anchored = true

		return true
	end,
	release = function()
		local v614 = v393()

		if v614 then
			if v614.Anchored and t43.state() == "idle" then
				v614.Anchored = false
			end
		end
	end,
	flightTime = function(p180)
		return math.log10(1 + (tonumber(p180) or 0) / 60) * 2.2 + 1.5
	end,
	ready = function()
		if t53.pause() then
			return true
		end

		if not t32.hookWarned then
			t32.hookWarned = true
			v391("Instant Throw", "Your executor can't pause the game's throw screen, so normal throws are used instead.")
		end

		return false
	end
}

t54.throw = function()
	local Aim = t38.remote("Aim")
	local Here = t38.remote("Here")
	local Throw = t38.remote("Throw")
	local Collect = t38.remote("Collect")
	local v619 = t54.launchCF()

	if not Aim or not Here or not Throw or not Collect or not v619 then
		t54.note = "Throw remotes not found"
		task.wait(1)

		return false
	end

	t32.throwBusy = true
	t54.hold(v619)
	task.wait(0.2)
	t54.note = "Throwing"
	pcall(Aim.FireServer, Aim)

	local now = os.clock()

	task.wait(0.74 + math.random() * 0.04)

	local v621 = 0.5 - math.cos((os.clock() - now) / 1.5 * math.pi * 2) * 0.5

	if t39.n("LuckyThrows") > 0 or t39.n("LuckyThrows10") > 0 or v621 < t43.perfectAt() then
		v621 = math.max(v621, t43.perfectAt() + 0.02)
	end

	local v622 = math.clamp(v621, 0, 1)

	pcall(Here.FireServer, Here)

	local ok, result = pcall(Throw.InvokeServer, Throw, v622)

	if not ok or type(result) ~= "table" then
		pcall(Collect.FireServer, Collect, true)
		t32.throwBusy = false
		t54.release()
		t54.note = "Throw was rejected, trying again"
		task.wait(1.5)

		return false
	end

	local stats = t32.stats

	stats.throws += 1

	local stats2 = t32.stats

	stats2.perfect += 1
	t32.lastPlant = result.plant
	t32.lastDistance = tonumber(result.distance)
	t54.note = "Seed landing" .. (result.plant and " (" .. tostring(result.plant) .. ")" or "")
	task.wait(t54.flightTime(result.distance) + 1.2)
	_G.TSLastCollect = os.clock()
	pcall(Collect.FireServer, Collect, true)
	t32.cycleThrows += 1
	t32.throwBusy = false
	t54.release()
	task.wait(0.2)

	return true
end

local t55 = {}

t48.candidates = function()
	local v628, v629 = t39.split()
	local v630 = t48.worstPlaced(v628)
	local v631 = t38.balance()
	local t56 = {}

	if not v630 then
		return t56
	end

	for _, v in ipairs(v629) do
		local v635 = t39.isRare(v) and not t33.sellRare

		if v372("autoFuse") and not v635 then
			if not (v631 and v631.FuseBlock and v377(v631.FuseBlock, v)) then
				v635 = true
			end
		end

		if not v635 and t39.income(v) < v630 then
			table.insert(t56, v.id)
		end
	end

	return t56
end

local function fusePool()
	local v637 = t38.balance()
	local _, v639 = t39.split()
	local t57 = {}

	for _, v in ipairs(v639) do
		if not (v637 and v637.FuseBlock and v377(v637.FuseBlock, v) or t39.isRare(v)) then
			table.insert(t57, {
				p = v,
				inc = t39.income(v)
			})
		end
	end

	table.sort(t57, function(p181, p182)
		return p181.inc < p182.inc
	end)

	local v643 = t57
	local v644 = v637 and tonumber(v637.FuseCount) or 3

	return v643, v644
end

t48.fusePool = fusePool
t48.fuseTrip = function()
	local v645, v646 = t48.fusePool()

	if not (v646 > #v645) then
		if not v400("fuse", nil) then
			local t58 = {}

			for i = 1, v646 do
				table.insert(t58, v645[i].p.id)
			end

			local Fuse, v650 = t38.request("Fuse", {
				ids = t58
			})

			v400("fuse", Fuse and 1.5 or 30)

			if Fuse then
				local stats = t32.stats

				stats.fused += 1
			elseif v650 then
				t48.note = tostring(v650)
			end

			return true
		end
	end

	return false
end
t48.sellTrip = function()
	if v400("sell", nil) then
		return false
	end

	local v652 = t48.candidates()
	local v653 = #v652

	if v653 < math.max(1, t33.sellAt or 5) then
		return false
	end

	local v654, v655 = t55.run(v652)

	v400("sell", v654 and 3 or 30)

	if not v654 then
		t48.note = v655
	end

	return false
end
t48.placeNow = function()
	local _, v657 = t39.split()

	if #v657 == 0 or v400("place", nil) then
		return false
	end

	local PlaceBest = t38.request("PlaceBest")

	v400("place", PlaceBest and 5 or 25)

	if PlaceBest then
		local stats = t32.stats

		stats.placed += 1
	end

	return false
end
t55.price = function(p183)
	local v660 = t38.balance()

	return math.floor(t39.income(p183) * (v660 and tonumber(v660.SellMultiplier) or 10))
end
t55.protected = function(p184)
	return t39.isRare(p184) and not t33.sellRare
end
t55.label = function(p185)
	return string.format("%s [%s] $%s/s  #%s", tostring(p185.plant), t39.rarityName(p185), t38.short(t39.income(p185)), tostring(p185.id):sub(-4))
end
t55.lists = function()
	local v661, v662 = t39.split()

	local function v663(p186)
		table.sort(p186, function(p187, p188)
			return t39.income(p187) < t39.income(p188)
		end)

		local t59 = {}
		local t60 = {}

		for _, v in ipairs(p186) do
			local v668 = t55.label(v)

			if not t60[v668] then
				t60[v668] = v.id
				table.insert(t59, v668)
			end
		end

		return t59, t60
	end

	local v669, v670 = v663(v662)
	local v671, v672 = v663(v661)

	return v669, v670, v671, v672
end
t55.value = function(p189)
	local n7 = 0

	for _, v in ipairs(p189) do
		n7 += t55.price(v)
	end

	return n7
end
t55.run = function(p190)
	if #p190 == 0 then
		return false, "Nothing to sell"
	end

	local SellMany, v677 = t38.request("SellMany", {
		ids = p190
	})
	local v678 = SellMany and #p190 or 0

	if not SellMany then
		for _, v in ipairs(p190) do
			if t38.request("Sell", {
				id = v
			}) then
				v678 += 1
			end

			task.wait(0.15)
		end

		if not (v678 > 0) then
			return false, v677 and tostring(v677) or "The game refused the sale."
		end
	end

	local stats = t32.stats

	stats.sold += v678

	return true, "Sold " .. v678 .. " plant" .. (v678 == 1 and "" or "s") .. "."
end
t55.rarityIds = function()
	local sellRarities = t33.sellRarities or {}
	local t61 = {}

	if next(sellRarities) == nil then
		return t61
	end

	local _, v685 = t39.split()

	for _, v in ipairs(v685) do
		if sellRarities[t39.rarityName(v)] and not t55.protected(v) then
			table.insert(t61, v.id)
		end
	end

	return t61
end
t55.rarityTrip = function()
	if v400("sellrarity", nil) then
		return false
	end

	local v688 = t55.rarityIds()

	if math.max(1, t33.sellAt or 5) > #v688 then
		return false
	end

	v400("sellrarity", t55.run(v688) and 3 or 30)

	return false
end

local t62

t62 = {
	seedRows = function()
		local v690 = t38.balance()
		local v691, _, v693, v694 = t49.seedInfo()
		local t63 = {}
		local Seeds = v690 and v690.Seeds or {}

		for i, Seed in ipairs(Seeds) do
			if type(Seed) == "table" and tonumber(Seed.price) then
				local s6 = ""

				if v694 == i then
					s6 = "  [Equipped]"
				elseif v691 and v691[i] then
					s6 = "  [Owned]"
				end

				local v700 = tonumber(Seed.luck) or 1

				table.insert(t63, {
					i = i,
					label = string.format("%s (x%s luck) $%s%s", tostring(Seed.name), v700 >= 100 and t38.short(v700) or tostring(v700), t38.short(Seed.price), s6),
					name = tostring(Seed.name),
					seed = Seed
				})
			end
		end

		return t63, v693
	end,
	indexFor = function(p191)
		if type(p191) ~= "string" then
			return nil
		end

		local match = p191:match("^(.-) %(x")

		for _, v in ipairs(t62.seedRows()) do
			if v.name == match then
				return v.i, v.seed
			end
		end

		return nil
	end,
	buy = function(p192)
		local BuySeed, v705 = t38.request("BuySeed", {
			i = p192
		})

		if BuySeed then
			local stats = t32.stats

			stats.seeds += 1
		end

		return BuySeed, v705
	end
}

local t64

t64 = {
	prompt = function(p193)
		for _, descendant in ipairs(workspace:GetDescendants()) do
			if descendant:IsA("ProximityPrompt") and descendant.Enabled and p193(descendant) then
				local Parent = descendant.Parent
				local Position = Parent and (Parent:IsA("BasePart") and Parent.Position or Parent:IsA("Attachment") and Parent.WorldPosition)

				if Position then
					return descendant, Position
				end
			end
		end

		return nil
	end,
	trip = function()
		if LocalPlayer:GetAttribute("HarvestOk") == true then
			if not v400("basket", nil) then
				local BasketHeld = t39.n("BasketHeld")
				local Basket = t39.n("Basket")

				if BasketHeld <= 0 and Basket <= 0 then
					return false
				end

				if BasketHeld <= 0 then
					local _, v715 = t64.prompt(function(p194)
						return p194.ObjectText == "Cranberry Basket"
					end)

					if not v715 then
						v400("basket", 20)

						return false
					end

					v397(CFrame.new(v715 + Vector3.new(0, 3, 3)))
					task.wait(0.4)

					local HarvestBasket, v717 = t38.request("HarvestBasket")

					if not HarvestBasket then
						t48.note = v717 and tostring(v717) or nil
						v400("basket", 20)

						return true
					end

					task.wait(0.5)
				end

				local _, Position = t64.prompt(function(p195)
					return p195.ActionText == "Hand in basket" or tostring(p195.ObjectText):find("Hazel") ~= nil
				end)

				if not Position then
					local v720 = t38.balance()
					local StandAt = v720 and v720.Harvest and v720.Harvest.StandAt

					Position = typeof(StandAt) == "CFrame" and StandAt.Position or typeof(StandAt) == "Vector3" and StandAt or nil
				end

				if Position then
					v397(CFrame.new(Position + Vector3.new(0, 3, 4)))
					task.wait(0.4)
				end

				local HarvestHazel = t38.request("HarvestHazel")

				v400("basket", HarvestHazel and 10 or 20)

				if HarvestHazel then
					local stats = t32.stats

					stats.claims += 1
				end

				return true
			end
		end

		return false
	end,
	mutate = function()
		if not v400("hmutate", nil) then
			if not ((tonumber(t39.items().HarvestMutation) or 0) <= 0) then
				local v724 = t39.split()
				local v725
				local v726

				for _, v in ipairs(v724) do
					local mutation = v.mutation

					if not (mutation ~= nil and mutation ~= "None" and mutation ~= 1 and mutation ~= 0 or v.odds) then
						local v730 = t39.income(v)

						if not v726 or v726 < v730 then
							v725 = v
							v726 = v730
						end
					end
				end

				if not v725 then
					v400("hmutate", 60)

					return false
				end

				local PlotPlants = workspace:FindFirstChild("PlotPlants")
				local ipairs_ = ipairs
				local children = PlotPlants and PlotPlants:GetChildren() or {}

				for _, child in ipairs_(children) do
					if child:GetAttribute("PlantId") == v725.id then
						local ok, result = pcall(function()
							return child:GetPivot().Position
						end)

						if ok and result then
							v397(CFrame.new(result + Vector3.new(0, 3, 4)))
							task.wait(0.4)
						end

						break
					end
				end

				local HarvestMutate, v739 = t38.request("HarvestMutate", {
					id = v725.id
				})

				v400("hmutate", HarvestMutate and 3 or 60)

				if HarvestMutate then
					v391("Harvest", "Gave " .. tostring(v725.plant) .. " the Harvest Mutation.")
				elseif v739 then
					t48.note = tostring(v739)
				end

				return true
			end
		end

		return false
	end
}

local t65

t65 = {
	use = function(p196)
		local UseItem = t38.request("UseItem", {
			key = p196
		})

		if UseItem then
			local stats = t32.stats

			stats.claims += 1
		end

		return UseItem
	end,
	tick = function()
		local v743 = t39.items()
		local v744 = t38.balance()
		local v745 = v372("autoThrow") and (not v372("autoTrain") or t32.phase == "throw")
		local v746 = v372("autoTrain") and t44.active()
		local v747 = v744

		if v747 then
			v747 = (tonumber(v744.PlantCap) or 5000) <= #t39.plants()
		end

		local t66 = {}

		for k, v in pairs(v743) do
			if (tonumber(v) or 0) > 0 and type(k) == "string" then
				local match = k:match("^(%w+):%d+$")

				if match then
					local v752 = t66[match]
					local v753 = tonumber(k:match(":(%d+)$")) or 0

					if not v752 or v752.secs < v753 then
						t66[match] = {
							key = k,
							secs = v753
						}
					end
				end
			end
		end

		if t66.Money and t39.boostLeft("Money") <= 0 then
			return t65.use(t66.Money.key)
		end

		if v746 then
			if t66.Train and t39.boostLeft("Train") <= 0 then
				return t65.use(t66.Train.key)
			end
		end

		if v745 and not v747 then
			if t66.Luck5 and t39.boostLeft("Luck5") <= 0 then
				return t65.use(t66.Luck5.key)
			end

			if t66.Luck2 and t39.boostLeft("Luck2") <= 0 and t39.boostLeft("Luck5") <= 0 then
				return t65.use(t66.Luck2.key)
			end

			if t39.n("LuckyThrows") <= 0 and t39.n("LuckyThrows10") <= 0 then
				if (tonumber(v743.Lucky10) or 0) > 0 then
					return t65.use("Lucky10")
				end

				if (tonumber(v743.Lucky) or 0) > 0 then
					return t65.use("Lucky")
				end
			end
		end

		return false
	end
}

local t67 = {
	known = nil
}

t67.check = function()
	local v755 = t38.client()

	if v755 then
		if type(v755.plants) == "table" then
			local v756 = t38.balance()
			local n8 = 999
			local ipairs_ = ipairs
			local Rarities = v756 and v756.Rarities or {}

			for k, Rarity in ipairs_(Rarities) do
				if (type(Rarity) == "table" and (Rarity.name or Rarity[1]) or Rarity) == t33.alertRarity then
					n8 = k
				end
			end

			local SecretTier = v756 and v756.SecretTier or 10
			local known = {}

			for _, plant in ipairs(v755.plants) do
				if type(plant) == "table" and plant.id then
					known[plant.id] = true

					if t67.known and not (t67.known[plant.id] or plant.placed) then
						t32.lastPlant = plant.plant
					end

					if t67.known and not t67.known[plant.id] then
						if t33.rareAlerts then
							local v766 = tonumber(plant.rarity) or 1

							if n8 <= v766 or v766 == SecretTier then
								NX.notify("Rare Plant!", tostring(plant.plant) .. " [" .. t39.rarityName(plant) .. "] $" .. t38.short(t39.income(plant)) .. "/s", 8, true)
							end
						end
					end
				end
			end

			t67.known = known

			return
		end
	end
end

local t68 = {
	LABELS = {
		tom = "Big Tom event",
		sell = "Selling weaker plants",
		fuse = "Fusing weak plants",
		basket = "Handing in the cranberry basket",
		sellrarity = "Selling chosen rarities",
		mutate = "Giving a plant the Harvest Mutation",
		farm = "Farming"
	},
	farm = function()
		local v768 = v395()

		if v768 and not (v768.Health <= 0) then
			if LocalPlayer:GetAttribute("Loaded") == true then
				local v769 = v372("autoThrow")
				local v770 = v372("autoTrain")
				local phase, v772

				if v769 and v770 then
					if t33.luckPriority and t39.luckEvent() then
						if t32.phase ~= "throw" then
							local now = os.clock()

							t32.phase = "throw"
							t32.phaseSince = now
							t32.cycleThrows = 0
						end

						t32.cycleThrows = 0
						phase = t32.phase
						v772 = phase == "throw" and v372("instantThrow") and t54.ready()
					else
						local v774, v775, now, now2

						if t32.phase == "throw" then
							if (t33.cycleThrows or 10) <= t32.cycleThrows then
								local now3 = os.clock()

								t32.phase = "train"
								t32.phaseSince = now3
								t32.cycleThrows = 0
								t32.trainZone = t39.zoneIndex()
								phase = t32.phase
								v772 = phase == "throw" and v372("instantThrow") and t54.ready()
							elseif t32.phase == "train" then
								if t33.trainToZone then
									v774, v775 = t39.zoneIndex()

									local trainZone = t32.trainZone or v774
									local v780 = v774 > trainZone or v775 == nil

									if v780 then
										now = os.clock()
										t32.phase = "throw"
										t32.phaseSince = now
										t32.cycleThrows = 0
									end

									phase = t32.phase
									v772 = phase == "throw" and v372("instantThrow") and t54.ready()
								else
									local v781 = os.clock() - t32.phaseSince
									local cycleTrain = t33.cycleTrain or 60

									if v781 >= cycleTrain then
										now2 = os.clock()
										t32.phase = "throw"
										t32.phaseSince = now2
										t32.cycleThrows = 0
										phase = t32.phase
										v772 = phase == "throw" and v372("instantThrow") and t54.ready()
									else
										phase = t32.phase
										v772 = phase == "throw" and v372("instantThrow") and t54.ready()
									end
								end
							else
								phase = t32.phase
								v772 = phase == "throw" and v372("instantThrow") and t54.ready()
							end
						elseif t32.phase ~= "train" then
							phase = t32.phase
							v772 = phase == "throw" and v372("instantThrow") and t54.ready()
						elseif t33.trainToZone then
							v774, v775 = t39.zoneIndex()

							if v774 > (t32.trainZone or v774) or v775 == nil then
								now = os.clock()
								t32.phase = "throw"
								t32.phaseSince = now
								t32.cycleThrows = 0
							end

							phase = t32.phase
							v772 = phase == "throw" and v372("instantThrow") and t54.ready()
						elseif os.clock() - t32.phaseSince >= (t33.cycleTrain or 60) then
							now2 = os.clock()
							t32.phase = "throw"
							t32.phaseSince = now2
							t32.cycleThrows = 0
							phase = t32.phase
							v772 = phase == "throw" and v372("instantThrow") and t54.ready()
						else
							phase = t32.phase
							v772 = phase == "throw" and v372("instantThrow") and t54.ready()
						end
					end
				elseif v769 then
					phase = "throw"
					v772 = phase == "throw" and v372("instantThrow") and t54.ready()
				else
					if not v770 then
						return false
					end

					phase = "train"
					v772 = phase == "throw" and v372("instantThrow") and t54.ready()
				end

				if not (phase == "throw" and v372("instantThrow")) then
					t53.resume()
				end

				if t43.step(phase == "throw" and not v772) then
					t47.note = t43.note

					return true
				end

				if phase == "throw" then
					if t44.active() then
						t47.note = "Stopping training to throw"
						t44.stop()

						return true
					end

					if v772 then
						t54.throw()
						t47.note = t54.note
					else
						t43.goStrip()
						t47.note = "Getting on the launch strip"
						task.wait(0.4)
					end

					return true
				end

				if t44.active() then
					local v783 = v769 and not t33.trainToZone

					if v783 then
						v783 = math.max(0, (t33.cycleTrain or 60) - (os.clock() - t32.phaseSince))
					end

					v783 = v783 or nil

					local _, v785 = t39.zoneIndex()

					t47.note = "Training" .. (v783 and " (" .. math.floor(v783) .. "s left)" or t33.trainToZone and v785 and " until " .. t38.short(v785) .. " strength" or "")
					task.wait(0.25)
				else
					t47.note = "Starting pull-ups"
					t44.start()
				end

				return true
			end
		end

		t47.note = "Waiting for your character"

		return true
	end
}
local t69 = {
	"farm",
	t68.farm
}

t68.JOBS = {
	{
		"tom",
		function()
			if not t45.busy() then
				return false
			end

			t45.step()

			return true
		end
	},
	{
		"sell",
		function()
			return v372("autoSell") and t48.sellTrip()
		end
	},
	{
		"fuse",
		function()
			return v372("autoFuse") and t43.state() == "idle" and t48.fuseTrip()
		end
	},
	{
		"sellrarity",
		function()
			return v372("autoSellRarity") and t55.rarityTrip()
		end
	},
	{
		"basket",
		function()
			local v787 = v372("autoBasket")

			return v787 and t43.state() == "idle" and t64.trip()
		end
	},
	{
		"mutate",
		function()
			return v372("autoHarvestMutate") and t43.state() == "idle" and t64.mutate()
		end
	},
	t69
}
t68.tick = function()
	if t32.manual then
		return
	end

	if v372("autoPlace") then
		t48.placeNow()
	end

	for _, job in ipairs(t68.JOBS) do
		if v373("job" .. job[1]) then
			continue
		end

		t32.job = job[1]

		local ok, result = pcall(job[2])

		if ok then
			if result then
				return
			end

			continue
		end

		t32.blocked["job" .. job[1]] = os.clock() + 5
		warn("[NEOX HUB] " .. job[1] .. ": " .. tostring(result))
	end

	t32.job = nil
	t47.note = "Nothing to do right now"
	task.wait(0.3)
end
t68.any = function()
	for _, v in ipairs({
		"autoThrow",
		"autoTrain",
		"autoPlace",
		"autoFuse",
		"autoSell",
		"autoSellRarity",
		"autoBasket",
		"autoHarvestMutate",
		"autoTomJoin",
		"autoTomFire",
		"autoTomSmash",
		"autoTomChest"
	}) do
		if v372(v) then
			return true
		end
	end

	return false
end
t68.refresh = function()
	if t68.any() then
		v386("Brain", 0, t68.tick)
	else
		v390("Brain")
		t32.job = nil
		t47.note = nil
		t53.resume()
		t54.release()

		if t44.active() then
			task.spawn(t44.stop)
		end
	end
end
t68.status = function()
	if not t68.any() then
		return "Off"
	end

	if not (t32.job ~= "farm" and t32.job) then
		return t47.note or "Starting"
	end

	return t68.LABELS[t32.job] or t32.job
end

local t70 = {
	tick = function()
		if v372("autoBar") then
			t49.bar()
		end

		if v372("autoCapacity") then
			t49.capacity()
		end

		if v372("autoSeed") then
			t49.seed()
		end

		if v372("autoDaily") then
			t51.daily()
		end

		if v372("autoGifts") and not v400("gifts", nil) then
			t51.gifts()
			v400("gifts", 15)
		end

		if v372("autoOffline") and not v400("offline", nil) then
			t51.offline()
			v400("offline", 120)
		end

		if v372("autoHarvestBuy") then
			t51.harvest()
		end

		if v372("autoItems") and not v400("items", nil) then
			t65.tick()
			v400("items", 4)
		end
	end,
	any = function()
		local v795, v796, v797 = ipairs({
			"autoBar",
			"autoCapacity",
			"autoSeed",
			"autoDaily",
			"autoGifts",
			"autoOffline",
			"autoHarvestBuy",
			"autoItems"
		})
		local v798 = geniter(v795, v796, v797)
		local v799 = table.pack(v798())

		if not v799[1] then
			return false
		end

		local v800 = v799[3]

		while not v372(v800) do
			local v801 = table.pack(v798())

			if not v801[1] then
				return false
			end

			v800 = v801[3]
		end

		return true
	end
}

t70.refresh = function()
	if t70.any() then
		v386("Maint", 3, t70.tick)
	else
		v390("Maint")
	end
end

local function v802()
	t68.refresh()
	t70.refresh()
end

local t71 = {}

t71.stop = function()
	if t71.bv then
		t71.bv:Destroy()
		t71.bv = nil
	end

	if t71.bg then
		t71.bg:Destroy()
		t71.bg = nil
	end

	local v804 = v395()

	if v804 then
		v804.PlatformStand = false
	end
end
t71.step = function()
	local v805 = v393()
	local v806 = v395()

	if not v805 then
		return
	end

	if not t71.bv or t71.bv.Parent ~= v805 then
		t71.stop()
		t71.bv = Instance.new("BodyVelocity")
		t71.bv.MaxForce = Vector3.new(1000000, 1000000, 1000000)
		t71.bv.Velocity = Vector3.zero
		t71.bv.Parent = v805
		t71.bg = Instance.new("BodyGyro")
		t71.bg.MaxTorque = Vector3.new(1000000, 1000000, 1000000)
		t71.bg.P = 9000
		t71.bg.Parent = v805
	end

	if v806 then
		v806.PlatformStand = true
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

	if v806 and v806.MoveDirection.Magnitude > 0 and vector3.Magnitude == 0 then
		vector3 = v806.MoveDirection
	end

	t71.bv.Velocity = vector3.Magnitude > 0 and vector3.Unit * t33.flySpeed or Vector3.zero
	t71.bg.CFrame = workspace.CurrentCamera.CFrame
end

local t72 = {}

t72.folder = function()
	if not t72.root or not t72.root.Parent then
		local Folder = Instance.new("Folder")

		Folder.Name = "NeoxAntEsp"
		Folder.Parent = workspace.CurrentCamera or workspace
		t72.root = Folder
	end

	return t72.root
end
t72.set = function(p197, p198, p199, p200, p201, p202)
	local v810 = p197 .. ":" .. p198
	local v811 = t32.markers[v810]

	if not v811 then
		v811 = {
			group = p197,
			part = Instance.new("Part")
		}
		v811.part.Anchored = true
		v811.part.CanCollide = false
		v811.part.CanQuery = false
		v811.part.CanTouch = false
		v811.part.Transparency = 1
		v811.part.Size = Vector3.new(0.2, 0.2, 0.2)
		v811.part.Parent = t72.folder()
		v811.bb = Instance.new("BillboardGui")
		v811.bb.AlwaysOnTop = true
		v811.bb.Size = UDim2.fromOffset(200, 28)
		v811.bb.StudsOffset = Vector3.new(0, 2.5, 0)
		v811.bb.Adornee = v811.part
		v811.bb.Parent = t72.folder()
		v811.label = Instance.new("TextLabel")
		v811.label.BackgroundTransparency = 1
		v811.label.Size = UDim2.fromScale(1, 1)
		v811.label.Font = Enum.Font.GothamBold
		v811.label.TextSize = 13
		v811.label.TextStrokeTransparency = 0.4
		v811.label.Parent = v811.bb
		t32.markers[v810] = v811
	end

	v811.seen = true

	if p199 then
		v811.part.CFrame = CFrame.new(p199)
	end

	if p202 then
		if not v811.hl then
			v811.hl = Instance.new("Highlight")
			v811.hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			v811.hl.FillTransparency = 0.65
			v811.hl.Parent = t72.folder()
		end

		v811.hl.Adornee = p202
		v811.hl.FillColor = p201
		v811.hl.OutlineColor = p201
	end

	v811.label.Text = p200
	v811.label.TextColor3 = p201
end
t72.sweep = function(p203)
	for k, marker in pairs(t32.markers) do
		if marker.group == p203 then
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
t72.clear = function(p204)
	for k, marker in pairs(t32.markers) do
		if p204 ~= nil and marker.group ~= p204 then
			continue
		end

		marker.part:Destroy()
		marker.bb:Destroy()

		if marker.hl then
			marker.hl:Destroy()
		end

		t32.markers[k] = nil
	end
end

local function v816(p205)
	if p205 then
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
local function v825(p206)
	if p206 then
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
local function v829(p207)
	local v830 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p207)
	local ok, result = pcall(function()
		return game:HttpGet(v830)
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
local function v835(p208)
	pcall(function()
		TeleportService:TeleportToPlaceInstance(game.PlaceId, p208, LocalPlayer)
	end)
end
local function v836(p209)
	local t73 = {}
	local v838 = v829
	local v839 = p209 and "Asc" or "Desc"

	for _, v in ipairs(v838(v839)) do
		if v.id ~= game.JobId then
			if (v.playing or 0) < (v.maxPlayers or 0) then
				if p209 then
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

	v835(p209 and t73[1].id or t73[math.random(1, #t73)].id)

	return true
end
local function v842()
	if #Players:GetPlayers() <= 1 then
		pcall(function()
			TeleportService:Teleport(game.PlaceId, LocalPlayer)
		end)
	else
		v835(game.JobId)
	end
end
local function v843(p210)
	if type(setfpscap) == "function" then
		pcall(setfpscap, p210)

		return true
	end

	return false
end
local function v844()
	t32.alive = false
	t53.resume()
	t54.release()
	table.clear(t35)

	for k in pairs(t33) do
		if type(t33[k]) == "boolean" then
			t33[k] = false
		end
	end

	v816(false)
	v825(false)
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

	local v847 = v395()

	if v847 then
		if t32.walkSet then
			v847.WalkSpeed = tonumber(LocalPlayer:GetAttribute("SetSpeed")) or 18
		end
	end

	if v847 and t32.jumpSet then
		v847.JumpPower = 50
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
local function v850(p211, p212, p213)
	local v851 = NX.card(p211, p212)
	local ok, result = pcall(p213, v851)

	if not ok then
		warn("[NEOX HUB] " .. p211 .. "/" .. p212 .. ": " .. tostring(result))
		pcall(function()
			v851:AddParagraph({
				Title = "This section hit an error",
				Content = tostring(result)
			})
		end)
	end
end
local function v854(p214, p215, p216, p217, p218, p219)
	local _

	return p214:AddToggle(p215, {
		Text = p216,
		Callback = function(p220)
			if p219 then
				p219(p220)
			end

			if p220 then
				v386(p215, p217, p218)
			else
				v390(p215)
			end
		end
	})
end
local function v858(p221, p222, p223)
	task.spawn(function()
		local v859
		local u860 = false
		local u861

		while t32.alive do
			if not u860 then
				u860 = true
				task.spawn(function()
					local ok, result = pcall(p222)

					if not ok then
						warn("[NEOX HUB] status: " .. tostring(result))
						result = "Info unavailable right now"
					end

					u861 = result
					u860 = false
				end)
			end

			local v864 = u861

			if type(v864) == "string" and v864 ~= v859 then
				v859 = v864
				pcall(function()
					p221:SetText(v864)
				end)
			end

			task.wait(p223 or 0.5)
		end
	end)
end
local function v865(p224)
	local v866 = tonumber(p224)

	if v866 and v866 == v866 then
		return tostring(math.floor(v866))
	end

	return "0"
end
local function v867(p225)
	local function v868(p226)
		t33[p225] = p226
	end

	return v868
end
local function v869()
	local t74 = {}

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			table.insert(t74, player.DisplayName)
		end
	end

	table.sort(t74)

	return t74
end
local function v873(p227)
	for _, player in ipairs(Players:GetPlayers()) do
		if player.DisplayName == p227 or player.Name == p227 then
			return player
		end
	end

	return nil
end

local t75 = {
	"Launch Strip",
	"My Garden",
	"Pull-up Bar",
	"Sell Pad",
	"Fuse Machine",
	"Seed Shop",
	"Harvest Stand",
	"Big Tom Station"
}

local function v877(p228)
	if p228 == "Launch Strip" then
		local v878 = t43.strip()

		return v878 and (v878.CFrame * CFrame.new(0, v878.Size.Y / 2 + 3, 0)).Position
	end

	if p228 == "My Garden" then
		local v879 = t39.plot()
		local Fence = v879 and v879:FindFirstChild("Fence")

		if Fence then
			local Position = Fence:GetBoundingBox().Position

			return Vector3.new(Position.X, 4, Position.Z - 17)
		end
	else
		if p228 == "Pull-up Bar" then
			local v882 = t44.spotPos()

			return v882 and v882 + Vector3.new(0, 3, 4)
		end

		if p228 == "Sell Pad" or p228 == "Fuse Machine" or p228 == "Seed Shop" or p228 == "Harvest Stand" then
			local v883 = t39.pad(({
				["Sell Pad"] = "Sell",
				["Fuse Machine"] = "Fuse",
				["Seed Shop"] = "Shop",
				["Harvest Stand"] = "Harvest"
			})[p228])

			if v883 then
				return v883:GetPivot().Position + Vector3.new(0, 4, 6)
			end
		elseif p228 == "Big Tom Station" then
			local v884 = t38.tomPath()
			local Station = v884 and v884.Station

			if typeof(Station) == "Vector3" then
				return Station + Vector3.new(2.6, 4, 6)
			end
		end
	end

	return nil
end
local function v886()
	local function v887(p229, p230, p231, p232)
		local _

		return p229:AddToggle(p230, {
			Text = p231,
			Callback = function(p233)
				t33[p232] = p233

				if p232 == "autoThrow" or p232 == "autoTrain" then
					t32.phase = v372("autoThrow") and "throw" or "train"
					t32.phaseSince = os.clock()
					t32.cycleThrows = 0
				end

				if p232 == "autoTrain" and not p233 then
					task.spawn(t44.stop)
				end

				if p232 == "instantThrow" and not p233 then
					t53.resume()
				end

				v802()
			end
		})
	end

	v850("Farming", "Status", function(p234)
		v858(p234:AddParagraph({
			Title = "Your Stats",
			Content = "Updating..."
		}), function()
			local v890, v891 = t39.split()
			local v892 = t38.client()
			local v893 = t39.distance()
			local v894 = t39.zoneFor(v893)

			return "Money: $" .. t38.short(t39.money()) .. "  |  Income: $" .. t38.short(t39.n("Income")) .. "/s ($" .. t38.short(t39.n("Income") * 3600) .. "/hr)" .. "\nStrength: " .. t38.short(t39.n("Strength")) .. "  |  Level: " .. v865(t39.n("Level")) .. "\nMax Throw: " .. t38.short(v893) .. " studs  |  Reach: " .. (v894 and tostring(v894.name) or "?") .. "\nGarden: " .. v865(#v890) .. " placed  |  Inventory: " .. v865(#v891) .. "  |  Size: " .. v865(v892 and v892.capacity) .. "\nLast Plant: " .. tostring(t32.lastPlant or "-") .. (t32.lastDistance and " (" .. t38.short(t32.lastDistance) .. " studs)" or "") .. "\nDoing: " .. t68.status()
		end, 0.5)
		v858(p234:AddParagraph({
			Title = "Session",
			Content = "Updating..."
		}), function()
			local stats = t32.stats

			return "Throws: " .. v865(stats.throws) .. "  |  XP Boosts: " .. v865(stats.xp) .. "\nPlaced: " .. v865(stats.placed) .. "  |  Sold: " .. v865(stats.sold) .. "  |  Fused: " .. v865(stats.fused) .. "\nUpgrades: " .. v865(stats.bars + stats.capacity + stats.seeds) .. "  |  Rewards: " .. v865(stats.claims)
		end, 1)
		p234:AddButton({
			Text = "Reset Session Stats",
			Func = function()
				for k in pairs(t32.stats) do
					t32.stats[k] = 0
				end
			end
		})
	end)
	v850("Farming", "Auto Throw", function(p235)
		v887(p235, "AutoThrow", "Auto Throw (Perfect)", "autoThrow")
		v887(p235, "InstantThrow", "Instant Throw (No Cutscene)", "instantThrow")
		p235:AddSlider("ResultDelay", {
			Text = "Delay Before Next Throw (Normal Throws)",
			Min = 0,
			Max = 3,
			Default = 0.3,
			Rounding = 1,
			Callback = v867("resultDelay")
		})
	end)
	v850("Farming", "Auto Train", function(p236)
		v887(p236, "AutoTrain", "Auto Train (Pull-ups)", "autoTrain")
		p236:AddToggle("AutoXpBoost", {
			Text = "Auto Claim XP Boosts While Training",
			Callback = v867("autoXpBoost")
		})
	end)
	v850("Farming", "Train And Throw Cycle", function(p237)
		p237:AddParagraph({
			Title = "How It Works",
			Content = "When Auto Throw and Auto Train are both on, the hub throws for a while, trains for a while, then repeats. These settings control the switch."
		})
		p237:AddSlider("CycleThrows", {
			Text = "Throws Before Training",
			Min = 1,
			Max = 50,
			Default = 10,
			Rounding = 0,
			Callback = v867("cycleThrows")
		})
		p237:AddSlider("CycleTrain", {
			Text = "Training Time (Seconds)",
			Min = 10,
			Max = 600,
			Default = 60,
			Rounding = 0,
			Callback = v867("cycleTrain")
		})
		p237:AddToggle("TrainToZone", {
			Text = "Train Until Next Zone Is In Reach",
			Callback = v867("trainToZone")
		})
		p237:AddToggle("LuckPriority", {
			Text = "Only Throw During Luck Events",
			Callback = v867("luckPriority")
		})
	end)
	v850("Farming", "Boosts And Items", function(p238)
		v858(p238:AddParagraph({
			Title = "Your Items",
			Content = "Updating..."
		}), function()
			local v897 = t39.items()
			local v898 = t37.req(ReplicatedStorage:FindFirstChild("Monetization"))
			local t76 = {}

			for k, v in pairs(v897) do
				if (tonumber(v) or 0) > 0 then
					local match, v903 = tostring(k):match("^(%w+):(%d+)$")
					local v904

					if match then
						local Boosts = v898 and v898.Boosts and v898.Boosts[match]

						v904 = (Boosts and Boosts.name or match) .. " " .. math.floor((tonumber(v903) or 0) / 60) .. "m"
					elseif k == "Lucky" or k == "Lucky10" then
						v904 = "Lucky Throw"
					else
						v904 = tostring(k)
					end

					table.insert(t76, v904 .. " x" .. v865(v))
				end
			end

			table.sort(t76)

			local t77 = {}

			for _, v in ipairs({
				"Luck5",
				"Luck2",
				"Money",
				"Train"
			}) do
				local v909 = t39.boostLeft(v)

				if v909 > 0 then
					table.insert(t77, v .. " " .. math.floor(v909 / 60) .. "m")
				end
			end

			local v910 = t39.n("LuckyThrows") + t39.n("LuckyThrows10")

			return "Items: " .. (#t76 > 0 and table.concat(t76, ", ") or "None") .. "\nActive Boosts: " .. (#t77 > 0 and table.concat(t77, ", ") or "None") .. "\nLucky Throws Ready: " .. v865(v910) .. "\nLuck Event: " .. (t39.luckEvent() and "ACTIVE" or "None")
		end, 1)
		v887(p238, "AutoItems", "Auto Use Boosts And Lucky Throws (Smart)", "autoItems")
	end)
	v850("Garden", "Plants", function(p239)
		v858(p239:AddParagraph({
			Title = "Garden",
			Content = "Updating..."
		}), function()
			local v911, v912 = t39.split()
			local v913
			local v914

			for _, v in ipairs(v911) do
				local v917 = t39.income(v)

				if not v914 or v914 < v917 then
					v913 = v
					v914 = v917
				end
			end

			local v918 = t48.worstPlaced(v911)
			local v919, v920 = t48.fusePool()
			local v921 = v865(#v911)
			local v922 = v865(#v912)
			local v923 = v913 and tostring(v913.plant) .. " [" .. t39.rarityName(v913) .. "] $" .. t38.short(v914) .. "/s" or "None"

			return "Placed: " .. v921 .. "  |  In Inventory: " .. v922 .. "\nBest Plant: " .. v923 .. "\nWeakest Placed: " .. (v918 and "$" .. t38.short(v918) .. "/s" or "None") .. "\nReady To Sell: " .. v865(#t48.candidates()) .. "  |  Ready To Fuse: " .. v865(math.floor(#v919 / math.max(v920, 1))) .. " sets" .. (t48.note and "\nLast Message: " .. t48.note or "")
		end, 1)
		v887(p239, "AutoPlace", "Auto Place Best Plants", "autoPlace")
		v887(p239, "AutoFuse", "Auto Fuse Weak Plants", "autoFuse")
	end)
	v850("Garden", "Instant", function(p240)
		local function v924(p241)
			task.spawn(function()
				t32.manual = true

				local now = os.clock()

				while t32.job and t32.job ~= "farm" and os.clock() - now < 3 do
					task.wait(0.05)
				end

				pcall(p241)
				t32.manual = nil
			end)
		end

		p240:AddButton({
			Text = "Place Best Plants Now",
			Func = function()
				task.spawn(function()
					local PlaceBest, v927 = t38.request("PlaceBest")

					v391("Garden", tostring(v927 or PlaceBest and "Placed your best plants." or "Nothing to place."))
				end)
			end
		})
		p240:AddButton({
			Text = "Fuse Weakest 3 Now",
			Func = function()
				v924(function()
					t32.tried.fuse = nil

					local v928, v929 = t48.fusePool()

					if v929 > #v928 then
						v391("Garden", "Need 3 normal plants in your inventory.")

						return
					end

					t48.fuseTrip()
					v391("Garden", t48.note or "Fused 3 weak plants.")
				end)
			end
		})
		p240:AddButton({
			Text = "Collect Offline Earnings",
			Func = function()
				task.spawn(function()
					v391("Garden", t51.offline() and "Collected offline earnings." or "No offline earnings to collect.")
				end)
			end
		})
	end)
	v850("Upgrades", "Upgrades", function(p242)
		v858(p242:AddParagraph({
			Title = "Next Upgrades",
			Content = "Updating..."
		}), function()
			local v930 = t38.balance()
			local v931 = t38.client()
			local v932 = tonumber(v931 and v931.bar) or 1
			local Bars = v930 and v930.Bars and v930.Bars[v932]
			local Bars2 = v930 and v930.Bars and v930.Bars[v932 + 1]
			local v935, v936 = t49.capacityCost()

			return "Bar: " .. (Bars and tostring(Bars.name) or "?") .. "  ->  " .. (Bars2 and tostring(Bars2.name) .. " ($" .. t38.short(Bars2.price) .. ")" or "Maxed") .. "\nGarden Size: " .. v865(v936) .. "  ->  " .. (v935 and "$" .. t38.short(v935) or "Maxed") .. "\nMoney: $" .. t38.short(t39.money())
		end, 1)
		v887(p242, "AutoBar", "Auto Upgrade Pull-up Bar", "autoBar")
		v887(p242, "AutoCapacity", "Auto Upgrade Garden Size", "autoCapacity")
	end)

	local InvPick
	local GardenPick
	local t78 = {}
	local t79 = {}

	local function v941()
		local v942, v943, v944, v945 = t55.lists()

		t78 = v943
		t79 = v945
		t33.invPick = {}
		t33.gardenPick = {}
		pcall(function()
			InvPick:SetValues(v942)
		end)
		pcall(function()
			GardenPick:SetValues(v944)
		end)
	end
	local function v946(p243, p244)
		local t80 = {}
		local v948 = p243 or {}

		for k, v in pairs(v948) do
			if v and p244[k] then
				table.insert(t80, p244[k])
			end
		end

		return t80
	end

	task.spawn(function()
		local v951

		while t32.alive do
			task.wait(4)

			local v952, v953 = t39.split()
			local v954 = #v952 .. ":" .. #v953

			if v954 ~= v951 then
				if next(t33.invPick or {}) == nil then
					if next(t33.gardenPick or {}) == nil then
						v951 = v954
						pcall(v941)
					end
				end
			end
		end
	end)
	v850("Sell", "Overview", function(p245)
		v858(p245:AddParagraph({
			Title = "Plants",
			Content = "Updating..."
		}), function()
			local v955, v956 = t39.split()

			return "Inventory: " .. v865(#v956) .. " plants (worth $" .. t38.short(t55.value(v956)) .. ")" .. "\nGarden: " .. v865(#v955) .. " plants (worth $" .. t38.short(t55.value(v955)) .. ")" .. "\nSold This Session: " .. v865(t32.stats.sold)
		end, 1)
		p245:AddButton({
			Text = "Refresh Plant Lists",
			Func = v941
		})
	end)
	v850("Sell", "Inventory", function(p246)
		local v957, v958 = t55.lists()

		t78 = v958
		InvPick = p246:AddDropdown("InvPick", {
			Text = "Inventory Plants",
			Values = v957,
			Multi = true,
			Callback = v867("invPick")
		})
		p246:AddButton({
			Text = "Sell Selected",
			Func = function()
				local v959 = v946(t33.invPick, t78)

				if #v959 == 0 then
					v391("Sell", "Pick plants from the list first.")

					return
				end

				task.spawn(function()
					local _, v961 = t55.run(v959)

					v391("Sell", v961)
					v941()
				end)
			end
		})
		p246:AddButton({
			Text = "Sell All (Keep Rare)",
			Func = function()
				task.spawn(function()
					local _, v963 = t39.split()
					local t81 = {}

					for _, v in ipairs(v963) do
						if not t39.isRare(v) then
							table.insert(t81, v.id)
						end
					end

					local _, v968 = t55.run(t81)

					v391("Sell", v968)
					v941()
				end)
			end
		})
	end)
	v850("Sell", "Garden", function(p247)
		local _, _, v971, v972 = t55.lists()

		t79 = v972
		GardenPick = p247:AddDropdown("GardenPick", {
			Text = "Garden Plants",
			Values = v971,
			Multi = true,
			Callback = v867("gardenPick")
		})
		p247:AddButton({
			Text = "Sell Selected",
			Func = function()
				local v973 = v946(t33.gardenPick, t79)

				if #v973 == 0 then
					v391("Sell", "Pick plants from the list first.")

					return
				end

				task.spawn(function()
					local _, v975 = t55.run(v973)

					v391("Sell", v975)
					v941()
				end)
			end
		})
	end)
	v850("Sell", "Auto Sell", function(p248)
		v887(p248, "AutoSell", "Auto Sell Weaker Plants", "autoSell")
		p248:AddSlider("SellAt", {
			Text = "Sell When This Many Are Ready",
			Min = 1,
			Max = 30,
			Default = 5,
			Rounding = 0,
			Callback = v867("sellAt")
		})

		local v976 = t38.balance()
		local t82 = {}
		local Rarities = v976 and v976.Rarities or {}

		for _, Rarity in ipairs(Rarities) do
			table.insert(t82, type(Rarity) == "table" and (Rarity.name or Rarity[1]) or tostring(Rarity))
		end

		p248:AddDropdown("SellRarities", {
			Text = "Always Sell These Rarities",
			Values = t82,
			Multi = true,
			Callback = v867("sellRarities")
		})
		v887(p248, "AutoSellRarity", "Auto Sell Chosen Rarities", "autoSellRarity")
		p248:AddToggle("SellRare", {
			Text = "Also Sell Rare Plants",
			Callback = v867("sellRare")
		})
	end)

	local SeedPick

	local function v982()
		local t83 = {}

		for _, v in ipairs(t62.seedRows()) do
			table.insert(t83, v.label)
		end

		t33.seedPick = nil
		pcall(function()
			SeedPick:SetValues(t83)
		end)
	end

	v850("Shop", "Seeds", function(p249)
		v858(p249:AddParagraph({
			Title = "Seeds",
			Content = "Updating..."
		}), function()
			local v986 = t38.balance()
			local _, v988, _, v990 = t49.seedInfo()
			local Seeds = v990 and v986 and v986.Seeds and v986.Seeds[v990]
			local Seeds2 = v988 and v986

			Seeds2 = Seeds2 and v986.Seeds and v986.Seeds[v988 + 1]

			return "Equipped: " .. (Seeds and tostring(Seeds.name) .. " (x" .. tostring(Seeds.luck) .. " luck)" or "?") .. "\nNext Seed: " .. (type(Seeds2) == "table" and tostring(Seeds2.name) .. " for $" .. t38.short(Seeds2.price) or "All seeds owned") .. "\nMoney: $" .. t38.short(t39.money())
		end, 1)

		local t84 = {}

		for _, v in ipairs(t62.seedRows()) do
			table.insert(t84, v.label)
		end

		SeedPick = p249:AddDropdown("SeedPick", {
			Text = "Seed",
			Values = t84,
			Callback = v867("seedPick")
		})
		p249:AddButton({
			Text = "Buy Selected Seed",
			Func = function()
				local v996 = t62.indexFor(t33.seedPick)

				if not v996 then
					v391("Shop", "Pick a seed first.")

					return
				end

				task.spawn(function()
					local v997, v998 = t62.buy(v996)

					v391("Shop", tostring(v998 or v997 and "Seed bought!" or "Couldn't buy that seed."))
					v982()
				end)
			end
		})
		p249:AddButton({
			Text = "Equip Selected Seed",
			Func = function()
				local v999 = t62.indexFor(t33.seedPick)

				if not v999 then
					v391("Shop", "Pick a seed first.")

					return
				end

				task.spawn(function()
					local EquipSeed, v1001 = t38.request("EquipSeed", {
						i = v999
					})

					v391("Shop", tostring(v1001 or EquipSeed and "Seed equipped." or "You don't own that seed yet."))
					v982()
				end)
			end
		})
		v887(p249, "AutoSeed", "Auto Buy And Equip Best Seed", "autoSeed")
	end)
	v850("Events", "Big Tom", function(p250)
		v858(p250:AddParagraph({
			Title = "Big Tom",
			Content = "Updating..."
		}), function()
			local v1002 = t45.state()

			return "Event: " .. (v1002 and (({
				intro = "Starting",
				board = "Boarding (get in a minecart)",
				fight = "Fight",
				smash = "Turkey Smash",
				chest = "Chest Open"
			})[v1002] or tostring(v1002)) or "Not active") .. "\nIn Minecart: " .. (t45.inCart() and "Yes" or "No") .. "\nShots Fired: " .. v865(t32.stats.shots) .. (t45.note and "\nLast Message: " .. t45.note or "")
		end, 0.5)
		v887(p250, "AutoTomJoin", "Auto Join Big Tom", "autoTomJoin")
		v887(p250, "AutoTomFire", "Auto Fire (Perfect Aim)", "autoTomFire")
		v887(p250, "AutoTomSmash", "Auto Smash Turkeys", "autoTomSmash")
		v887(p250, "AutoTomChest", "Auto Open Big Tom Chest", "autoTomChest")
	end)
	v850("Events", "Harvest", function(p251)
		v858(p251:AddParagraph({
			Title = "Harvest",
			Content = "Updating..."
		}), function()
			local v1003 = t38.balance()
			local Stand = v1003 and v1003.Harvest and v1003.Harvest.Stand
			local v1005 = type(Stand) == "table" and Stand[t39.n("HarvestStep") + 1]
			local v1006 = LocalPlayer:GetAttribute("HarvestOk") == true and "Active" or "Not active"
			local v1007 = v865(t39.n("Cranberries"))
			local v1008 = v865(t39.n("Basket"))
			local v1009 = v865(t39.n("BasketHeld"))
			local v1010 = v865(t39.items().HarvestMutation)
			local v1011 = type(v1005) == "table" and v865(v1005.price) .. " cranberries"

			return "Event: " .. v1006 .. "\nCranberries: " .. v1007 .. "  |  In Basket: " .. v1008 .. "  |  Holding: " .. v1009 .. "\nHarvest Mutations: " .. v1010 .. "\nNext Stand Reward: " .. (v1011 or "All bought")
		end, 1)
		v887(p251, "AutoBasket", "Auto Collect And Hand In Basket", "autoBasket")
		v887(p251, "AutoHarvestBuy", "Auto Buy Harvest Stand Rewards", "autoHarvestBuy")
		v887(p251, "AutoHarvestMutate", "Auto Use Harvest Mutation On Best Plant", "autoHarvestMutate")
	end)
	v850("Rewards", "Auto Claim", function(p252)
		v887(p252, "AutoDaily", "Auto Claim Daily Reward", "autoDaily")
		v887(p252, "AutoGifts", "Auto Claim Playtime Gifts", "autoGifts")
		v887(p252, "AutoOffline", "Auto Collect Offline Earnings", "autoOffline")
		p252:AddButton({
			Text = "Claim Everything Now",
			Func = function()
				task.spawn(function()
					local claims = t32.stats.claims

					t51.daily()
					t51.gifts()
					t51.offline()
					v391("Rewards", "Claimed " .. v865(t32.stats.claims - claims) .. " rewards.")
				end)
			end
		})
	end)
	v850("Player", "Movement", function(p253)
		v854(p253, "WalkOn", "Walk Speed", 0.1, function()
			local v1013 = v395()

			if v1013 and v1013.WalkSpeed > 0 then
				v1013.WalkSpeed = t33.walkSpeed
				t32.walkSet = true
			end
		end, function(p254)
			local v1014 = v395()

			if not p254 and v1014 then
				if t32.walkSet then
					v1014.WalkSpeed = tonumber(LocalPlayer:GetAttribute("SetSpeed")) or 18
					t32.walkSet = false
				end
			end
		end)
		p253:AddSlider("WalkSpeed", {
			Text = "Walk Speed Value",
			Min = 16,
			Max = 150,
			Default = 16,
			Callback = v867("walkSpeed")
		})
		v854(p253, "JumpOn", "Jump Power", 0.2, function()
			local v1015 = v395()

			if v1015 then
				v1015.UseJumpPower = true
				v1015.JumpPower = t33.jumpPower
				t32.jumpSet = true
			end
		end, function(p255)
			local v1016 = v395()

			if not p255 and v1016 and t32.jumpSet then
				v1016.JumpPower = 50
				t32.jumpSet = false
			end
		end)
		p253:AddSlider("JumpPower", {
			Text = "Jump Power Value",
			Min = 50,
			Max = 200,
			Default = 50,
			Callback = v867("jumpPower")
		})
		p253:AddToggle("InfJump", {
			Text = "Infinite Jump",
			Callback = v867("infJump")
		})
		v854(p253, "Fly", "Fly", 0, t71.step, function(p256)
			if not p256 then
				t71.stop()
			end
		end)
		p253:AddSlider("FlySpeed", {
			Text = "Fly Speed",
			Min = 20,
			Max = 250,
			Default = 60,
			Callback = v867("flySpeed")
		})
		v854(p253, "Noclip", "Noclip", 0, function()
			local v1017 = v392()
			local descendants = v1017 and v1017:GetDescendants() or {}

			for _, descendant in ipairs(descendants) do
				if descendant:IsA("BasePart") and descendant.CanCollide then
					t32.noclipParts[descendant] = true
					descendant.CanCollide = false
				end
			end
		end, function(p257)
			if not p257 then
				for k in pairs(t32.noclipParts) do
					if k.Parent then
						k.CanCollide = true
					end
				end

				table.clear(t32.noclipParts)
			end
		end)
	end)
	v850("Player", "Protection", function(p258)
		p258:AddToggle("AntiAfk", {
			Text = "Anti AFK",
			Callback = v867("antiAfk")
		})
		p258:AddToggle("AutoReconnect", {
			Text = "Auto Reconnect On Kick",
			Callback = v867("autoReconnect")
		})
	end)
	v850("Teleport", "Places", function(p259)
		p259:AddDropdown("PlacePick", {
			Text = "Place",
			Values = t75,
			Callback = v867("placePick")
		})
		p259:AddButton({
			Text = "Teleport To Place",
			Func = function()
				if not t33.placePick then
					v391("Teleport", "Pick a place first.")

					return
				end

				if t43.state() ~= "idle" then
					v391("Teleport", "Wait until your current throw is done.")

					return
				end

				local v1022 = v877(t33.placePick)

				if v1022 then
					v397(CFrame.new(v1022))
				else
					v391("Teleport", "That place isn't loaded right now.")
				end
			end
		})
	end)
	v850("Teleport", "Players", function(p260)
		local PlayerPick = p260:AddDropdown("PlayerPick", {
			Text = "Player",
			Values = v869(),
			Callback = v867("playerPick")
		})

		p260:AddButton({
			Text = "Refresh Players",
			Func = function()
				pcall(function()
					PlayerPick:SetValues(v869())
				end)
			end
		})
		p260:AddButton({
			Text = "Teleport To Player",
			Func = function()
				local playerPick = t33.playerPick and v873(t33.playerPick)
				local HumanoidRootPart = playerPick and playerPick.Character and playerPick.Character:FindFirstChild("HumanoidRootPart")

				if HumanoidRootPart then
					if t43.state() == "idle" then
						v397(HumanoidRootPart.CFrame * CFrame.new(0, 0, 4))
					else
						v391("Teleport", "Pick a player first (and finish your throw).")
					end
				else
					v391("Teleport", "Pick a player first (and finish your throw).")

					return
				end
			end
		})
	end)
	v850("Visuals", "World", function(p261)
		v854(p261, "FullBright", "Full Bright", 1, function()
			v816(true)
		end, function(p262)
			if not p262 then
				v816(false)
			end
		end)
		p261:AddToggle("NoEffects", {
			Text = "Remove Particles",
			Callback = v825
		})
	end)
	v850("Visuals", "Alerts", function(p263)
		local v1026 = t38.balance()
		local t85 = {}
		local Rarities = v1026 and v1026.Rarities or {}

		for _, Rarity in ipairs(Rarities) do
			table.insert(t85, type(Rarity) == "table" and (Rarity.name or Rarity[1]) or tostring(Rarity))
		end

		p263:AddToggle("RareAlerts", {
			Text = "Rare Plant Alerts",
			Callback = v867("rareAlerts")
		})
		p263:AddDropdown("AlertRarity", {
			Text = "Alert From Rarity",
			Values = t85,
			Callback = v867("alertRarity")
		})
	end)
	v850("Performance", "Performance", function(p264)
		p264:AddToggle("FpsCapOn", {
			Text = "FPS Cap",
			Callback = function(p265)
				t33.fpsCapOn = p265

				if not v843(p265 and (t33.fps or 240) or 0) and p265 then
					v391("Performance", "Your executor does not support FPS cap.")
				end
			end
		})
		p264:AddSlider("FpsValue", {
			Text = "Max FPS",
			Min = 15,
			Max = 360,
			Default = 240,
			Callback = function(p266)
				t33.fps = p266

				if t33.fpsCapOn then
					v843(p266)
				end
			end
		})
		p264:AddToggle("NoRender", {
			Text = "No Rendering",
			Callback = function(p267)
				pcall(function()
					RunService:Set3dRenderingEnabled(not p267)
				end)
			end
		})
	end)
	v850("Server", "Server", function(p268)
		p268:AddButton({
			Text = "Rejoin",
			Func = v842
		})
		p268:AddButton({
			Text = "Server Hop",
			Func = function()
				task.spawn(function()
					if not v836(false) then
						v391("Server", "No other server found.")
					end
				end)
			end
		})
		p268:AddButton({
			Text = "Join Smallest Server",
			Func = function()
				task.spawn(function()
					if not v836(true) then
						v391("Server", "No other server found.")
					end
				end)
			end
		})
	end)
	v850("Server", "Utility", function(p269)
		p269:AddButton({
			Text = "Copy Job Id",
			Func = function()
				if type(setclipboard) == "function" then
					pcall(setclipboard, game.JobId)
					v391("Server", "Job Id copied.")
				end
			end
		})
	end)
end

task.spawn(function()
	for i = 1, 60 do
		local v1032 = t38.client()

		if not v1032 or not v1032.Event or not v1032.Event.Event then
			task.wait(1)

			continue
		end

		v382(v1032.Event.Event, t44.onEvent)

		if v1032.Changed and v1032.Changed.Event then
			v382(v1032.Changed.Event, t67.check)
		end

		t67.check()

		return
	end
end)
v382(UserInputService.JumpRequest, function()
	if t33.infJump then
		local v1033 = v395()

		if v1033 then
			v1033:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end
end)
v382(LocalPlayer.Idled, function()
	if t33.antiAfk then
		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)
	end
end)
v382(GuiService.ErrorMessageChanged, function()
	if t33.autoReconnect then
		task.delay(4, v842)
	end
end)
v382(LocalPlayer.CharacterAdded, function()
	t32.resultSince = nil
end)
table.insert(NX.unloadHooks, v844)
v358:CreateWindow({
	OnUnlocked = v886
})