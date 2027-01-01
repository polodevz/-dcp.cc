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

	if type(_G_.NEOX_ANT_Unload) == "function" then
		pcall(_G_.NEOX_ANT_Unload)
	end

	local t1 = {
		TITLE = "NEOX HUB - Ant Evolution",
		LOGO = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
		DIR = "NEOX HUB/Ant Evolution",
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

			if ok2 and type(result2) == "string" and #result2 > 10000 and result2 ~= lua then
				v15(result2)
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
			else
				v24 = ok2 and "bad source" or result2

				if i < 4 then
					task.wait(2)
				end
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
			"apple",
			"Main"
		},
		{
			"Combat",
			"swords",
			"Main"
		},
		{
			"Evolution",
			"dna",
			"Main"
		},
		{
			"Mutations",
			"sparkles",
			"Main"
		},
		{
			"Pets",
			"paw-print",
			"Main"
		},
		{
			"Shop",
			"shopping-cart",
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
	local t3 = {}
	local t4 = {}
	local t5 = {
		AutoFarm = true,
		KillAura = true,
		AutoHunt = true,
		AutoRebirth = true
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
				"Status",
				"activity",
				true
			},
			{
				"Food Farm",
				"apple",
				true
			},
			{
				"Collectibles",
				"egg",
				true
			}
		},
		Combat = {
			{
				"Targets",
				"target",
				true
			},
			{
				"Kill Aura",
				"swords",
				true
			},
			{
				"Auto Hunt",
				"crosshair",
				true
			},
			{
				"Abilities",
				"zap",
				true
			},
			{
				"Survival",
				"heart-pulse",
				true
			}
		},
		Evolution = {
			{
				"Evolve",
				"trending-up",
				true
			},
			{
				"Rebirth",
				"refresh-cw",
				true
			}
		},
		Mutations = {
			{
				"Rolling",
				"dices",
				true
			},
			{
				"Equipping",
				"sparkles",
				true
			}
		},
		Pets = {
			{
				"Hatching",
				"egg",
				true
			},
			{
				"Managing",
				"paw-print",
				true
			}
		},
		Shop = { {
			"Mole Shop",
			"shopping-cart",
			true
		} },
		Rewards = {
			{
				"Auto Claim",
				"gift",
				true
			},
			{
				"Instant",
				"zap",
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
				"Zones",
				"map",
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

			if ok2 and type(result2) == "table" then
				if type(result2.Toggle) == "function" then
					return result2
				end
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

		local content = tostring(p11 or "")

		if content ~= "" then
			if t1.alerts or p13 then
				pcall(function()
					local v59 = v21
					local Notify = v21.Notify
					local v62 = p10
					local t9 = {
						Title = tostring(v62 or "NEOX HUB"),
						Content = content,
						Duration = tonumber(p12) or 4,
						Icon = "bell"
					}

					Notify(v59, t9)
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

	local function v63(p20)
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
	local function v67(p21, p22)
		local t11 = {}
		local v69 = p22 or {}

		for _, v in ipairs(v69) do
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
	local function v74(p23, p24)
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
	local function v77(p25, p26)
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
			local v84 = p28 == true

			if not v77(p27, v84) then
				v84 = false
			end

			p27.building = true
			pcall(function()
				p27.element:Set(v84)
			end)
			p27.building = false

			if not (p27.Value == v84 and p27.Initialized) then
				p27.Initialized = true
				v74(p27, v84)
			end
		elseif Type == "Slider" then
			local clamp = math.clamp
			local v86 = clamp(tonumber(p28) or p27.Default, p27.Min, p27.Max)

			p27.building = true
			pcall(function()
				p27.element:Set(v86)
			end)
			p27.building = false
			v74(p27, v86)
		elseif Type ~= "Dropdown" then
			local v87 = tostring(p28 or "")

			p27.building = true
			pcall(function()
				p27.element:Set(v87)
			end)
			p27.building = false
			v74(p27, v87)
		elseif p27.Multi then
			local v88 = v63(p28)

			p27.building = true
			pcall(function()
				p27.element:Select(v67(v88, p27.Values))
			end)
			p27.building = false
			v74(p27, v88)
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
			v74(p27, p28)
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
				p29.element:Select(v67(p29.Value or {}, p29.Values))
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
			v74(p39, false)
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

			local v94 = table.find(t1.order, p39.Idx)

			if v94 then
				table.remove(t1.order, v94)
			end
		end

		if p39.picker then
			local v95 = table.find(t1.pickers, p39.picker)

			if v95 then
				table.remove(t1.pickers, v95)
			end

			p39.picker = nil
		end
	end

	local function v96(p40, p41, p42, p43, p44)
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
		local v100 = p47 or {}
		local obj = setmetatable({
			Value = false,
			Callback = v100.Callback,
			building = true,
			title = title(v100.Text),
			Initialized = true
		}, t12)

		v96(obj, "Toggle", p46, false, v100.NoSave)
		obj.element = p45.tab:Toggle({
			Title = obj.title,
			Value = false,
			Callback = function(p48)
				local value = p48 == true

				if obj.building then
					obj.Value = value

					return
				end

				if not value or v77(obj, true) then
					v74(obj, value)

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
		local v103 = p51 or {}
		local v104 = tonumber(v103.Min)

		v104 = v104 or 0

		local v105 = tonumber(v103.Max) or 100
		local v106 = math.clamp(tonumber(v103.Default) or v104, v104, v105)
		local v107 = tonumber(v103.Rounding)

		v107 = v107 or 0

		local v108 = v107 > 0 and 10 ^ (-v107) or 1
		local obj = setmetatable({
			Value = v106,
			Min = v104,
			Max = v105,
			Callback = v103.Callback,
			building = true,
			title = title(v103.Text)
		}, t12)

		v96(obj, "Slider", p50, v106, v103.NoSave)
		obj.element = p49.tab:Slider({
			Title = obj.title,
			Step = v108,
			Value = {
				Min = v104,
				Max = v105,
				Default = v106
			},
			Callback = function(p52)
				local v110 = tonumber(p52) or v106
				local v111

				if v107 > 0 then
					local v112 = 10 ^ v107

					v111 = math.floor(v110 * v112 + 0.5) / v112
				else
					v111 = math.floor(v110 + 0.5)
				end

				v74(obj, v111)
			end
		})
		obj.building = false
		obj.box = p49.tab
		p49.tab.count = (p49.tab.count or 0) + 1

		return obj
	end
	t13.AddDropdown = function(p53, p54, p55)
		local v113 = p55 or {}
		local Values = type(v113.Values) == "table" and v113.Values or {}
		local v115 = v113.Multi == true
		local v116 = v115 and {}

		v116 = v116 or nil

		local obj = setmetatable({
			Value = v116,
			Values = Values,
			Multi = v115,
			Callback = v113.Callback,
			building = true,
			title = title(v113.Text)
		}, t12)

		v96(obj, "Dropdown", p54, v115 and v67(v116, Values) or v116, v113.NoSave)
		obj.element = p53.tab:Dropdown({
			Title = obj.title,
			Values = Values,
			Value = v115 and v67(v116, Values) or v116,
			Multi = v115,
			AllowNone = v115 or nil,
			SearchBarEnabled = v113.Searchable == true or #Values > 10 or nil,
			Callback = function(p56)
				if v115 then
					v74(obj, v63(p56))
				else
					if type(p56) == "table" then
						p56 = p56.Title or p56[1]
					end

					v74(obj, p56)
				end
			end
		})
		obj.building = false
		obj.box = p53.tab
		p53.tab.count = (p53.tab.count or 0) + 1

		return obj
	end
	t13.AddInput = function(p57, p58, p59)
		local v118 = p59 or {}
		local Default = v118.Default
		local v120 = tostring(Default or "")
		local obj = setmetatable({
			Value = v120,
			Callback = v118.Callback,
			building = true,
			title = title(v118.Text)
		}, t12)

		v96(obj, "Input", p58, v120, v118.NoSave)
		obj.element = p57.tab:Input({
			Title = obj.title,
			Value = v120,
			Placeholder = v118.Placeholder or v118.Numeric and "Number" or "",
			Callback = function(p60)
				local v122 = tostring(p60 or "")

				if v118.Numeric then
					if not (v122 == "" or tonumber(v122)) then
						return
					end
				end

				v74(obj, v122)
			end
		})
		obj.building = false
		obj.box = p57.tab
		p57.tab.count = (p57.tab.count or 0) + 1

		return obj
	end

	local function v123(p61, p62)
		local v124 = p62 or {}

		p61.tab.count = (p61.tab.count or 0) + 1

		local v125 = title(v124.Text)
		local Func = v124.Func or v124.Callback

		pcall(function()
			p61.tab:Button({
				Title = v125,
				Callback = function()
					if type(Func) ~= "function" then
						return
					end

					local ok2, result2 = pcall(Func)

					if not ok2 then
						warn("[NEOX HUB] " .. v125 .. ": " .. tostring(result2))
					end
				end
			})
		end)

		return setmetatable({}, {
			__index = {
				AddButton = function(p63, p64)
					return v123(p61, p64)
				end
			}
		})
	end

	t13.AddButton = function(p65, p66)
		return v123(p65, p66)
	end
	t13.AddParagraph = function(p67, p68)
		local v129 = p68 or {}
		local u130
		local u131 = tostring(v129.Content or v129.Desc or "")

		p67.tab.count = (p67.tab.count or 0) + 1
		pcall(function()
			u130 = p67.tab:Paragraph({
				Title = tostring(v129.Title or ""),
				Desc = u131
			})
		end)

		local function v132(p69)
			local v133 = tostring(p69)

			if not u130 or v133 == u131 then
				return
			end

			u131 = v133
			pcall(function()
				u130:SetDesc(v133)
			end)
		end

		return {
			SetText = function(p70, p71)
				v132(p71)
			end,
			SetDesc = function(p72, p73)
				v132(p73)
			end,
			SetTitle = function(p74, p75)
				if u130 then
					pcall(function()
						u130:SetTitle(tostring(p75))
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

	local function v134(p78)
		local v135 = t3[tostring(p78)]

		if v135 then
			return v135[1], v135[2]
		end

		return "Server", title(p78)
	end
	local function card(p79, p80)
		return setmetatable({
			tab = t1.section(p79, p80)
		}, t13)
	end

	t1.card = card

	local t14 = {}

	t14.__index = t14
	t14.AddLeftGroupbox = function(p81, p82)
		local v138, v139 = v134(p82)

		return t1.card(v138, v139)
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

			local v145 = Api.HookMetamethod(proxy, "__index", function()
				return "hooked"
			end)
			local v146 = type(v145) == "function" and proxy.probe == "hooked" and v145(proxy, "probe") == "plain"

			return v146
		end,
		Connections = function()
			if not compat.Api.GetConnections then
				return false
			end

			local BindableEvent = Instance.new("BindableEvent")
			local n2 = 0

			local function v149()
				n2 += 1
			end

			local connection = BindableEvent.Event:Connect(v149)

			for _, v in ipairs(compat.Api.GetConnections(BindableEvent.Event)) do
				if v.Function == v149 then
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
			local v153 = t16[p84]

			if not v153 then
				return nil
			end

			local thread = coroutine.create(v153)
			local v155, v156 = coroutine.resume(thread)
			local v157 = v155 and coroutine.status(thread) == "dead" and v156 == true

			if coroutine.status(thread) == "suspended" then
				pcall(coroutine.close, thread)
			end

			rawset(p83, p84, v157)

			return v157
		end
	})
	compat.Has = function(p85)
		local v158 = type(p85) == "table" and p85 or { p85 }

		for _, v in ipairs(v158) do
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

		local u161 = p88

		pcall(function()
			local v162 = compat.Api.NewCClosure(p88)

			if type(v162) == "function" then
				u161 = v162
			end
		end)

		local ok2, result2 = pcall(compat.Api.HookMetamethod, p86, p87, u161)

		if ok2 then
			if type(result2) == "function" then
				local function v165()
					compat.Api.HookMetamethod(p86, p87, result2)
				end

				table.insert(compat.Restores, v165)

				local function v166()
					local v167 = table.find(compat.Restores, v165)

					if not v167 then
						return
					end

					table.remove(compat.Restores, v167)
					pcall(v165)
				end

				return result2, v166
			end
		end

		return nil
	end
	compat.RestoreAll = function()
		for i = #compat.Restores, 1, -1 do
			pcall(compat.Restores[i])
		end

		table.clear(compat.Restores)
	end

	local function v169(p89)
		if type(p89) == "string" then
			return t8.Options[p89]
		end

		return p89
	end

	compat.NeedCap = function(p90, p91)
		local v170 = v169(p90)

		if type(v170) == "table" and v170.Hide then
			if not compat.Has(p91) then
				v170:Hide()
			end
		end
	end
	compat.Block = function(p92)
		local v171 = v169(p92)

		if type(v171) == "table" and v171.Hide then
			v171:Hide()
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
			if type(getthreadidentity) == "function" and type(setthreadidentity) == "function" and getthreadidentity() < 3 then
				setthreadidentity(8)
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
			local v177 = v[3]
			local v178 = u55

			if v177 then
				if t17[v177] == nil then
					local ok2, result2 = pcall(function()
						return u55:Section({
							Title = v177,
							Opened = true
						})
					end)

					t17[v177] = ok2 and type(result2) == "table" and type(result2.Tab) == "function" and result2 or false
				end

				v178 = t17[v177] or u55
			end

			local ok2, result2 = pcall(function()
				return v178:Tab({
					Title = v[1],
					Icon = v[2]
				})
			end)

			if not ok2 or type(result2) ~= "table" then
				ok2, result2 = pcall(function()
					return v178:Tab({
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

		if type(p101) == "table" then
			if type(p101.OnUnlocked) == "function" then
				local u183 = false

				task.spawn(function()
					local ok2, result2 = pcall(p101.OnUnlocked)

					if not ok2 then
						warn("[NEOX HUB] " .. tostring(result2))
					end

					u183 = true
				end)

				local v186 = os.clock() + 3

				while not u183 and os.clock() < v186 do
					task.wait()
				end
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
		local function v188(p102, p103)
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
				local v192 = ok2 and result2 or nil

				return v192
			end,
			dur = function(p105)
				local v193 = math.max(0, math.floor(p105))

				if v193 < 60 then
					return v193 .. "s"
				end

				if v193 < 3600 then
					return string.format("%dm %ds", v193 // 60, v193 % 60)
				end

				if v193 < 86400 then
					return string.format("%dh %dm", v193 // 3600, v193 % 3600 // 60)
				end

				return string.format("%dd %dh", v193 // 86400, v193 % 86400 // 3600)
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

		local s1 = "timeLeft"

		local function v197()
			if t19.genv("NEOX_KEY_IS_LIFETIME") then
				return "Never"
			end

			local neoxKeyExpiry = t19.genv("NEOX_KEY_EXPIRY")

			if type(neoxKeyExpiry) ~= "number" then
				return "Unknown"
			end

			local v199 = math.floor(neoxKeyExpiry - os.time())

			if v199 <= 0 then
				return "Expired"
			end

			return t19.dur(v199)
		end

		t19[s1] = v197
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
				v188("Copied", p110)
			else
				v188("NEOX HUB", p111 or p109)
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
				local v202, v203 = identifyexecutor()

				if type(v202) == "string" and v202 ~= "" then
					t19.executor = type(v203) == "string" and v203 ~= "" and v202 .. " " .. v203 or v202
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
			local v212 = tostring(game.JobId)

			if #v212 > 18 then
				v212 = string.sub(v212, 1, 18) .. "..."
			end

			local neoxKeyUsageCount = t19.genv("NEOX_KEY_USAGE_COUNT")
			local neoxKeyDiscord = t19.genv("NEOX_KEY_DISCORD")
			local neoxActiveHwid = t19.genv("NEOX_ACTIVE_HWID")
			local s2 = "-"

			pcall(function()
				local value = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()

				if type(value) == "number" then
					s2 = math.floor(value) .. "ms"
				end
			end)

			local s3 = "Unknown"

			local function v219()
				s3 = tostring(LocalPlayer.AccountAge) .. " days"
			end

			pcall(v219)

			local User = field("User", LocalPlayer.Name, color3)
			local Executor = field("Executor", t19.executor, color3)
			local Game = field("Game", "Ant Evolution [" .. tostring(game.PlaceId) .. "]", color32)
			local Server = field("Server", v212, color33)
			local Players2 = field("Players", #Players:GetPlayers() .. "/" .. tostring(Players.MaxPlayers), color33)
			local sessionTime = field("Session time", t19.dur(os.clock() - t19.start), color34)
			local keyType = field("Key Type", t19.keyType(), color32)
			local timeLeft = field("Time Left", t19.timeLeft(), color34)
			local expiresOn = field("Expires On", t19.expiresOn(), color33)
			local Usage = field("Usage", type(neoxKeyUsageCount) == "number" and tostring(neoxKeyUsageCount) or "-", color33)
			local Discord = field("Discord", type(neoxKeyDiscord) == "string" and neoxKeyDiscord ~= "" and neoxKeyDiscord or "Not Linked", color32)
			local v231 = field
			local s4 = "HWID"
			local v233 = type(neoxActiveHwid) == "string" and #neoxActiveHwid >= 4 and "****" .. string.sub(neoxActiveHwid, -4) or "Unknown"

			return User .. "\n" .. Executor .. "\n" .. Game .. "\n" .. Server .. "\n" .. Players2 .. "\n" .. sessionTime .. "\n" .. keyType .. "\n" .. timeLeft .. "\n" .. expiresOn .. "\n" .. Usage .. "\n" .. Discord .. "\n" .. v231(s4, v233, color33) .. "\n" .. field("Ping", s2, color3) .. "\n" .. field("FPS", tostring(t19.fps), color3) .. "\n" .. field("Account Age", s3, color33)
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

			local function v236(p115, p116, p117)
				if t20[p115] then
					return
				end

				t20[p115] = true
				v188(p116, p117 .. "\nCopy the link in Home > Copy Premium Link.")
			end

			while t1.alive do
				local neoxKeyExpiry = t19.genv("NEOX_KEY_EXPIRY")
				local v238 = type(neoxKeyExpiry) == "number" and math.floor(neoxKeyExpiry - os.time()) or nil

				if v238 and v238 > 0 then
					if v238 <= 900 then
						v236("15m", "Key Expiring Soon", "Your free key ends in about " .. math.max(1, math.floor(v238 / 60)) .. " minutes. Premium never stops your session.")
					elseif v238 <= 3600 then
						v236("60m", "Key Ends In 1 Hour", "Your free key has about 1 hour left. With Premium you never need a new key.")
					end
				end

				if os.clock() - now >= 1800 then
					v236("play", "Nice Session!", "You've been playing for 30+ minutes. Premium keeps it going all night with no key resets.")
				end

				task.wait(30)
			end
		end)

		local Settings = t1.card("Settings", "Appearance")
		local t21 = {}

		pcall(function()
			local t22 = {}

			for k, v in pairs(v21:GetThemes()) do
				local v244 = type(k) == "string" and k

				v244 = v244 or type(v) == "string" and v or type(v) == "table" and v.Name or nil

				if not (type(v244) ~= "string" or t22[v244]) then
					t22[v244] = true
					table.insert(t21, v244)
				end
			end
		end)
		table.sort(t21)

		local v245 = table.find(t21, "NEOX")

		if v245 then
			table.remove(t21, v245)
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
				local v247 = Enum.KeyCode[tostring(p121)]

				if v247 then
					pcall(function()
						u55:SetToggleKey(v247)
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
				local v251 = table.clone(t18)
				local default = type(picker.default) == "string" and picker.default ~= "" and picker.default or "None"

				if not table.find(v251, default) then
					table.insert(v251, 2, default)
				end

				picker.bound = default ~= "None" and default or nil
				Settings3:AddDropdown(picker.key, {
					Text = picker.text,
					Values = v251,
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

			for _, v in ipairs({
				"NEOX HUB",
				t1.DIR,
				t23.PROFILES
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
				local v265 = string.match(tostring(v), "([^/\\]+)%.json$")

				if v265 then
					table.insert(t24, v265)
				end
			end

			table.sort(t24)

			return t24
		end

		local function v266(p128)
			local Value = p128.obj.Value

			if p128.kind == "Color" then
				local ok2, result2 = pcall(function()
					return Value:ToHex()
				end)
				local v270 = ok2 and result2 or nil

				return v270
			end

			if p128.kind ~= "Dropdown" or not p128.obj.Multi then
				local kind = type(Value)

				if kind ~= "boolean" and kind ~= "number" and kind ~= "string" then
					return nil
				end

				return Value
			end

			local t25 = {}
			local v273 = type(Value) == "table" and Value or {}

			for k, v in pairs(v273) do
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
				local v279 = t1.Registry[v]
				local v280 = not v279.nosave and v266(v279) or nil

				if v280 ~= nil then
					t26[v] = {
						kind = v279.kind,
						value = v280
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
				local v285 = t1.Registry[k]

				if v285 and not v285.nosave and type(v) == "table" then
					if v.value ~= nil then
						table.insert(t28, {
							entry = v285,
							value = v.value
						})
					end
				end
			end

			table.sort(t28, function(p130, p131)
				local v286 = t27[p130.entry.kind]

				v286 = v286 or 6

				local v287 = t27[p131.entry.kind] or 6

				if v286 == v287 then
					return p130.entry.order < p131.entry.order
				end

				return v286 < v287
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
			local v293 = ok2 and result2 or nil

			return v293
		end
		t23.decode = function(p133)
			local ok2, result2 = pcall(function()
				return HttpService:JSONDecode(p133)
			end)
			local v296 = ok2 and result2 or nil

			return v296
		end
		t23.ago = function(p134)
			if not p134 then
				return "never"
			end

			local v297 = math.max(0, math.floor(os.clock() - p134))

			if v297 < 60 then
				return v297 .. "s ago"
			end

			if v297 < 3600 then
				return math.floor(v297 / 60) .. "m ago"
			end

			return math.floor(v297 / 3600) .. "h ago"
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
			local v302 = ok3 and t23.clean(result3) or ""

			return v302 ~= "" and v302 or nil
		end
		t23.status = function()
			if not t23.statusRef then
				return
			end

			local current = t23.current
			local v305 = "Current: " .. (current or "none loaded")
			local v306 = "Last saved: " .. t23.ago(t23.savedAt)
			local autoLoad = t23.autoName() or "off"
			local t29 = {
				v305,
				v306,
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

			local v308 = t23.list()

			pcall(function()
				t23.drop:Refresh(v308)
			end)

			if p135 and table.find(v308, p135) then
				t23.selected = p135
				pcall(function()
					t23.drop:Select(p135)
				end)
			end
		end
		t23.save = function(p136, p137)
			local v309 = t23.clean(p136)

			if v309 == "" then
				v188("Config", "Type a config name first.")

				return false
			end

			local v310 = t23.encode(t23.payload())

			if t23.canFiles and v310 and t23.ensureFolders() then
				if pcall(writefile, t23.path(v309), v310) then
					local now = os.clock()

					t23.current = v309
					t23.savedAt = now
					t23.savedText = v310

					if not p137 then
						v188("Config Saved", "Saved as \"" .. v309 .. "\".")
					end

					t23.refresh(v309)
					t23.status()

					return true
				end
			end

			v188("Save Failed", t23.canFiles and "Could not write the config file." or "Your executor does not support saving files.")

			return false
		end
		t23.load = function(p138, p139)
			local v312 = t23.clean(p138)
			local ok2, result2 = pcall(readfile, t23.path(v312))
			local v315 = ok2 and t23.decode(result2) or nil

			if type(v315) ~= "table" then
				if not p139 then
					v188("Load Failed", "Could not read \"" .. v312 .. "\".")
				end

				return false
			end

			local v316 = t23.apply(v315)

			t23.current = v312
			t23.savedText = t23.encode(t23.payload())

			if not p139 then
				v188("Config Loaded", "\"" .. v312 .. "\": applied " .. v316 .. " settings.")
			end

			t23.status()

			return true, v316
		end

		local function v317()
			if t23.selected then
				return true
			end

			v188("Config", "Pick a config in Select Config first.")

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
				local v319 = type(p140) == "table" and p140[1] or p140

				t23.selected = v319 and t23.clean(v319) or nil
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
				if v317() then
					t23.load(t23.selected)
				end
			end
		})
		Config:Button({
			Title = "Overwrite Selected",
			Callback = function()
				if v317() then
					t23.save(t23.selected)
				end
			end
		})
		Config:Button({
			Title = "Rename Selected",
			Callback = function()
				if not v317() then
					return
				end

				local selected = t23.selected
				local v322 = t23.clean(t23.typed)

				if v322 ~= "" then
					if v322 ~= selected then
						local ok2, result2 = pcall(readfile, t23.path(selected))

						if not ok2 or type(result2) ~= "string" or not pcall(writefile, t23.path(v322), result2) then
							v188("Rename Failed", "Could not rename that config.")

							return
						end

						if type(delfile) == "function" then
							pcall(delfile, t23.path(selected))

							if t23.autoName() == selected then
								pcall(writefile, t23.AUTOLOAD, v322)
							end
						elseif t23.autoName() == selected then
							pcall(writefile, t23.AUTOLOAD, v322)
						end

						if t23.current == selected then
							t23.current = v322
						end

						v188("Config", "Renamed to \"" .. v322 .. "\".")
						t23.refresh(v322)
						t23.status()

						return
					end
				end

				v188("Config", "Type the new name in Config Name first.")
			end
		})
		Config:Button({
			Title = "Delete Selected",
			Callback = function()
				if not v317() then
					return
				end

				local selected = t23.selected
				local ok2, result2 = pcall(isfile, t23.path(selected))

				if not t23.canFiles or type(delfile) ~= "function" or not ok2 or not result2 then
					v188("Delete Failed", "Could not delete that config.")

					return
				end

				pcall(delfile, t23.path(selected))

				if t23.autoName() == selected then
					pcall(delfile, t23.AUTOLOAD)
				end

				if t23.current == selected then
					t23.current = nil
				end

				v188("Config", "Deleted \"" .. selected .. "\".")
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
						v188("Config", "Pick or save a config first, then turn this on.")

						return
					end

					t23.ensureFolders()
					pcall(writefile, t23.AUTOLOAD, selected)
					v188("Config", "\"" .. selected .. "\" will load when the script starts.")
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
					v188("Config", "Load or save a config first; auto save keeps that one up to date.")
				end
			end
		})

		local Config3 = t1.section("Config", "Clipboard")

		Config3:Button({
			Title = "Export Settings To Clipboard",
			Callback = function()
				local v331 = t23.encode(t23.payload())
				local setclipboard_ = setclipboard or toclipboard

				if v331 then
					if type(setclipboard_) == "function" and pcall(setclipboard_, v331) then
						v188("Exported", "Settings copied to clipboard.")

						return
					end
				end

				v188("Export Failed", "Your executor does not support the clipboard.")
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
				local v333 = string.match(tostring(t23.importText or ""), "^%s*(.-)%s*$")

				if v333 == "" then
					v188("Import Failed", "Paste exported settings into the box first.")

					return
				end

				local v334 = t23.decode(v333)

				if type(v334) == "table" then
					local v335 = t23.apply(v334)

					if v335 == 0 then
						v188("Import Failed", "Nothing in there matched this script.")

						return
					end

					v188("Imported", "Applied " .. v335 .. " settings. Save them as a config to keep them.")

					return
				end

				v188("Import Failed", "That is not valid exported settings.")
			end
		})
		t1.section("Config", "Reset"):Button({
			Title = "Reset All Settings To Default",
			Callback = function()
				if os.clock() - t23.resetArmed > 4 then
					t23.resetArmed = os.clock()
					v188("Reset", "Tap again within 4 seconds to reset every setting to default.")

					return
				end

				t23.resetArmed = 0

				local t30 = {}

				for _, v in ipairs(t1.order) do
					local v339 = t1.Registry[v]

					if not (v339.default == nil or v339.nosave) then
						local default = v339.default

						if v339.kind == "Color" then
							local ok2, result2 = pcall(function()
								return default:ToHex()
							end)

							default = ok2 and result2 or nil
						end

						if default ~= nil then
							t30[v] = {
								kind = v339.kind,
								value = default
							}
						end
					end
				end

				local v343 = t23.apply(t30)

				t23.current = nil
				t23.status()
				v188("Reset", "Reset " .. v343 .. " settings to default.")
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
					local v344 = t23.encode(t23.payload())

					if v344 and v344 ~= t23.savedText then
						t23.save(t23.current, true)
					end
				end

				t23.status()
			end
		end)
		pcall(function()
			u55:SelectTab(1)
		end)
		v188(t1.TITLE, "Loaded Successfully! Press RightControl to hide or show the menu.")
		task.delay(1, function()
			if not t1.alive then
				return
			end

			local v345 = t23.autoName()

			if not v345 then
				return
			end

			local v346, v347 = t23.load(v345, true)

			if v346 then
				t23.refresh(v345)
				v188("Config Auto-Loaded", "\"" .. v345 .. "\": applied " .. tostring(v347) .. " settings.")
			end
		end)
	end
	t1.unload = function()
		if not t1.alive then
			return
		end

		for _, v in ipairs(t1.order) do
			local v350 = t1.Registry[v]

			if v350.kind == "Toggle" and v350.obj.Value == true and v350.default ~= true then
				pcall(function()
					v350.obj:SetValue(false)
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

		if _G_.NEOX_ANT_Unload == t1.unload then
			_G_.NEOX_ANT_Unload = nil
		end
	end
	_G_.NEOX_ANT_Unload = t1.unload

	return t8
end

local v355 = v4()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")
local GuiService = game:GetService("GuiService")
local NX = v355.NX
local LocalPlayer = Players.LocalPlayer
local t31 = {
	alive = true,
	markers = {},
	fxHidden = {},
	noclipParts = {},
	fails = {},
	blocked = {},
	tried = {},
	zonePts = {},
	nextBite = 0,
	abilityReady = 0,
	stats = {
		evolves = 0,
		rebirths = 0,
		bites = 0,
		rolls = 0,
		hatches = 0,
		eggs = 0,
		powerups = 0,
		worms = 0,
		claims = 0
	}
}
local t32 = {
	autoFarm = false,
	farmZone = nil,
	farmDelay = 200,
	autoLostEggs = false,
	autoPowerUps = false,
	powerKinds = {},
	autoWorms = false,
	killAura = false,
	attackTargets = {},
	autoHunt = false,
	huntPriority = nil,
	huntRange = 400,
	riskyFights = false,
	rareAlerts = false,
	goldenAlerts = false,
	autoFlee = false,
	fleeAt = 30,
	fleeResume = 90,
	rollAmount = nil,
	rollReserve = 0,
	hatchEgg = nil,
	hatchReserve = 0,
	moleItems = {},
	espTargets = {},
	walkSpeed = 16,
	jumpPower = 50,
	flySpeed = 60,
	infJump = false,
	antiAfk = false,
	autoReconnect = false,
	zonePick = nil,
	playerPick = nil
}
local t33 = {}
local t34 = {}

local function v371(p145, ...)
	local ok, result, result2, result3 = pcall(p145, ...)

	if ok then
		return result, result2, result3
	end

	return nil
end
local function v376(p146, p147)
	local connection = p146:Connect(p147)

	table.insert(t33, connection)

	return connection
end
local function v378(p148, p149, p150)
	if t34[p148] then
		return
	end

	local t35 = {}

	t34[p148] = t35
	task.spawn(function()
		if t31.alive then
			if t34[p148] ~= t35 then
				return
			end

			while true do
				local ok, result = pcall(p150)

				if not ok then
					warn("[NEOX HUB] " .. p148 .. ": " .. tostring(result))
				end

				if t34[p148] == t35 then
					if p149 and p149 > 0 then
						task.wait(p149)
					else
						task.wait()
					end

					if t31.alive and t34[p148] == t35 then
						continue
					end
				end

				break
			end
		end
	end)
end
local function v382(p151)
	t34[p151] = nil
end
local function v383(p152, p153)
	NX.notify(p152, p153, 4)
end
local function v384()
	return LocalPlayer.Character
end
local function v385(p154)
	if not p154 or not p154.Parent then
		return nil
	end

	local PrimaryPart = p154.PrimaryPart or p154:FindFirstChild("HumanoidRootPart")

	if PrimaryPart and PrimaryPart:IsA("BasePart") then
		return PrimaryPart
	end

	return nil
end
local function v387()
	return v385(v384())
end
local function v388()
	local v389 = v384()

	return v389 and v389:FindFirstChildOfClass("Humanoid")
end
local function v390(p155)
	local v391 = v387()

	if not v391 then
		return false
	end

	local cFrame = typeof(p155) == "CFrame" and p155 or CFrame.new(p155) * (v391.CFrame - v391.CFrame.Position)

	v391.AssemblyLinearVelocity = Vector3.zero
	v391.AssemblyAngularVelocity = Vector3.zero
	v391.CFrame = cFrame

	return true
end
local function v393(p156)
	local v394 = tonumber(p156) or 0
	local t36 = {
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
	local n4 = 1

	while math.abs(v394) >= 1000 and n4 < #t36 do
		v394 /= 1000
		n4 += 1
	end

	if n4 == 1 then
		return tostring(math.floor(v394))
	end

	return string.format("%.2f%s", v394, t36[n4])
end
local function v397(p157)
	local v398 = string.lower(tostring(p157 or ""))

	return (v398:gsub("(%a)([%w]*)", function(p158, p159)
		return string.upper(p158) .. p159
	end))
end
local function v399(p160, p161)
	local v400 = t31.tried[p160]

	if v400 and os.clock() < v400 then
		return true
	end

	if p161 then
		t31.tried[p160] = os.clock() + p161
	end

	return false
end

local t37

t37 = {
	attempt = function(p162, p163, p164)
		if t37.blocked(p162) then
			return false
		end

		t37.fail(p162, p163, p164)

		return true
	end
}
t37.blocked = function(p165)
	local v402 = t31.blocked[p165]

	if v402 then
		if os.clock() < v402 then
			return true
		end
	end

	t31.blocked[p165] = nil

	return false
end
t37.fail = function(p166, p167, p168)
	local v403 = (t31.fails[p166] or 0) + 1

	if (p167 or 3) <= v403 then
		t31.fails[p166] = nil
		t31.blocked[p166] = os.clock() + (p168 or 60)
	else
		t31.fails[p166] = v403
	end
end
t37.ok = function(p169)
	t31.fails[p169] = nil
end

local t38 = {
	get = function(p170)
		local AntRemotes = ReplicatedStorage:FindFirstChild("AntRemotes")

		return AntRemotes and AntRemotes:FindFirstChild(p170)
	end
}

t38.fire = function(p171, ...)
	local v406 = t38.get(p171)

	if v406 then
		if v406:IsA("RemoteEvent") then
			return pcall(v406.FireServer, v406, ...)
		end
	end

	return false
end
t38.invoke = function(p172, ...)
	local v407 = t38.get(p172)

	if v407 then
		if v407:IsA("RemoteFunction") then
			local ok, result = pcall(v407.InvokeServer, v407, ...)

			if ok then
				return result
			end

			return nil
		end
	end

	return nil
end
t38.ok = function(p173)
	if type(p173) == "table" then
		return p173.ok == true, p173.msg
	end

	return p173 == true, nil
end

local t39

t39 = {
	cache = {},
	miss = {},
	get = function(p174, ...)
		local v411 = t39.cache[p174]

		if v411 then
			return v411
		end

		if t39.miss[p174] and os.clock() - t39.miss[p174] < 5 then
			return nil
		end

		local v412 = ReplicatedStorage

		for _, v in ipairs({ ... }) do
			v412 = v412 and v412:FindFirstChild(v)
		end

		local v415 = false
		local result

		if v412 and v412:IsA("ModuleScript") then
			v415, result = pcall(require, v412)
		end

		if v415 and result ~= nil then
			t39.cache[p174] = result

			return result
		end

		t39.miss[p174] = os.clock()

		return nil
	end
}

local function v417(p175)
	local attribute = LocalPlayer:GetAttribute(p175)

	if type(attribute) ~= "string" or attribute == "" then
		return {}
	end

	local ok, result = pcall(HttpService.JSONDecode, HttpService, attribute)

	if ok and type(result) == "table" then
		return result
	end

	return {}
end

local t40 = {
	cfg = function()
		return t39.get("Config", "Ant", "Config")
	end,
	registry = function()
		return t39.get("Registry", "Ant", "Client", "Registry")
	end,
	antsMod = function()
		return t39.get("Ants", "Ant", "Client", "Ants")
	end,
	n = function(p176)
		return tonumber(LocalPlayer:GetAttribute(p176)) or 0
	end,
	json = v417
}

t40.now = function()
	local ok, result = pcall(function()
		return workspace:GetServerTimeNow()
	end)
	local now = ok and result or os.time()

	return now
end
t40.stage = function()
	return math.max(1, math.floor(t40.n("Stage")))
end
t40.species = function(p177)
	local v425 = t40.cfg()
	local v426 = v425

	if v426 then
		v426 = v371(v425.SpeciesAt, p177 or t40.stage())
	end

	return type(v426) == "table" and v426 or nil
end
t40.length = function(p178)
	local v427 = p178 or v384()

	if v427 then
		local v428 = tonumber(v427:GetAttribute("Length"))

		if v428 and v428 > 0 then
			return v428
		end
	end

	if v427 ~= v384() then
		return 5
	end

	local v429 = t40.species()

	return v429 and v429.length or 5
end
t40.bodyRadius = function(p179)
	local v430 = t40.cfg()

	return tonumber(v430 and v430.BodyRadius and v371(v430.BodyRadius, p179)) or p179 * 0.32
end
t40.biteRange = function(p180)
	local v431 = t40.cfg()

	return tonumber(v431 and v431.BiteRange and v371(v431.BiteRange, p180)) or p180
end
t40.dead = function()
	local v432 = v384()

	return LocalPlayer:GetAttribute("Dead") == true or not v432 or v432:GetAttribute("Dead") == true or not v387()
end
t40.hp = function()
	local v433 = v384()

	return tonumber(v433 and v433:GetAttribute("HP")), tonumber(v433 and v433:GetAttribute("MaxHP"))
end
t40.evolving = function()
	local v434 = v384()
	local attribute = v434 and v434:GetAttribute("Evolving")

	return type(attribute) == "number" and attribute > t40.now() - 3
end
t40.inDungeon = function()
	return LocalPlayer:GetAttribute("InDungeon") == true
end
t40.inSafe = function(p181)
	local v436 = t40.cfg()

	if v436 and v436.InSafeZone and p181 then
		return v371(v436.InSafeZone, p181) == true
	end

	return false
end
t40.zoneAt = function(p182)
	local v437 = t40.cfg()
	local ZoneAt = v437 and v437.ZoneAt and v371(v437.ZoneAt, p182)

	return type(ZoneAt) == "table" and ZoneAt or nil
end
t40.zones = function()
	local v439 = t40.cfg()

	return v439 and type(v439.Zones) == "table" and v439.Zones or {}
end
t40.ground = function(p183)
	local raycastParams = RaycastParams.new()

	raycastParams.FilterType = Enum.RaycastFilterType.Include

	local filterDescendantsInstances = { workspace.Terrain }
	local Map = workspace:FindFirstChild("Map")

	if Map then
		table.insert(filterDescendantsInstances, Map)
	end

	raycastParams.FilterDescendantsInstances = filterDescendantsInstances

	local hit = workspace:Raycast(Vector3.new(p183.X, 500, p183.Z), Vector3.new(0, -1000, 0), raycastParams)

	return hit and hit.Position or nil
end
t40.zonePoint = function(p184)
	if t31.zonePts[p184] then
		return t31.zonePts[p184]
	end

	local Game = workspace:FindFirstChild("Game")
	local Gates = Game and Game:FindFirstChild("Gates")

	if not Gates then
		return nil
	end

	local vector3

	if p184 == "Meadow" then
		local vector32 = Vector3.zero

		for _, child in ipairs(Gates:GetChildren()) do
			local Position = child:GetPivot().Position
			local vector33 = Vector3.new(Position.X, 0, Position.Z)

			if vector33.Magnitude > 1 then
				vector32 += vector33.Unit
			end
		end

		local v452 = (vector32.Magnitude > 0.01 and -vector32.Unit or Vector3.new(0, 0, 1)) * 110

		vector3 = t40.ground(v452) or Vector3.new(v452.X, 30, v452.Z)
	else
		local v453 = Gates:FindFirstChild("Gate_" .. tostring(p184))

		if not v453 then
			return nil
		end

		local Position = v453:GetPivot().Position
		local v455 = Vector3.new(Position.X, 0, Position.Z) * 1.6

		vector3 = t40.ground(v455) or Vector3.new(v455.X, 30, v455.Z)
	end

	t31.zonePts[p184] = vector3

	return vector3
end
t40.zoneByName = function(p185)
	for _, v in ipairs(t40.zones()) do
		if v.name == p185 or v.id == p185 then
			return v
		end
	end

	return nil
end
t40.bestZone = function()
	local v458
	local v459 = t40.stage()

	for _, v in ipairs(t40.zones()) do
		if (tonumber(v.level) or 1) <= v459 then
			if v458 then
				local index = v.index or 0

				if not ((v458.index or 0) < index) then
					continue
				end
			end

			v458 = v
		end
	end

	return v458
end
t40.safePoint = function()
	local Game = workspace:FindFirstChild("Game")
	local Spawns = Game and Game:FindFirstChild("Spawns")
	local Spawn1 = Spawns and Spawns:FindFirstChild("Spawn1")

	if Spawn1 and Spawn1:IsA("BasePart") then
		return Spawn1.Position
	end

	return Vector3.new(0, 11, 0)
end

local t41 = {
	to = function(p186, p187)
		if not v387() then
			return false
		end

		local v467 = p186 + Vector3.new(0, t40.bodyRadius(t40.length()) + 0.6, 0)
		local cFrame

		if p187 then
			local vector3 = Vector3.new(p187.X, v467.Y, p187.Z)

			if (vector3 - v467).Magnitude > 0.05 then
				cFrame = CFrame.lookAt(v467, vector3)
			end
		end

		return v390(cFrame or v467)
	end,
	face = function(p188)
		local v470 = v387()

		if not v470 then
			return
		end

		local vector3 = Vector3.new(p188.X, v470.Position.Y, p188.Z)

		if (vector3 - v470.Position).Magnitude > 0.05 then
			v470.CFrame = CFrame.lookAt(v470.Position, vector3)
		end
	end
}
local t42 = {
	cache = nil,
	cacheAt = 0,
	KINDS = {
		"Critters",
		"Golden Bugs",
		"Bosses",
		"Bots",
		"Players"
	},
	models = function()
		local t43 = {}
		local t44 = {}
		local v475 = t40.antsMod()
		local All = v475 and v475.All and v371(v475.All)
		local Ants, ipairs_, descendants, Character

		if type(All) == "table" then
			for _, v in pairs(All) do
				if typeof(v) == "Instance" and v:IsA("Model") and not t44[v] then
					t44[v] = true
					table.insert(t43, v)
				end
			end

			if #t43 == 0 then
				Ants = workspace:FindFirstChild("Ants")
				ipairs_ = ipairs
				descendants = Ants and Ants:GetDescendants() or {}

				for _, descendant in ipairs_(descendants) do
					if descendant:IsA("Model") and descendant:GetAttribute("EntityId") ~= nil and not t44[descendant] then
						t44[descendant] = true
						table.insert(t43, descendant)
					end
				end

				for _, player in ipairs(Players:GetPlayers()) do
					Character = player.Character

					if Character then
						if not t44[Character] then
							t44[Character] = true
							table.insert(t43, Character)
						end
					end
				end
			end
		elseif #t43 == 0 then
			Ants = workspace:FindFirstChild("Ants")
			ipairs_ = ipairs
			descendants = Ants and Ants:GetDescendants() or {}

			for _, descendant in ipairs_(descendants) do
				if descendant:IsA("Model") and descendant:GetAttribute("EntityId") ~= nil and not t44[descendant] then
					t44[descendant] = true
					table.insert(t43, descendant)
				end
			end

			for _, player in ipairs(Players:GetPlayers()) do
				Character = player.Character

				if Character then
					if not t44[Character] then
						t44[Character] = true
						table.insert(t43, Character)
					end
				end
			end
		end

		return t43
	end,
	rebirthMult = function(p189)
		local v491 = t40.cfg()
		local RebirthMult = v491 and v491.RebirthMult

		if RebirthMult then
			local v493 = v371
			local RebirthMult2 = v491.RebirthMult
			local max = math.max
			local n5 = 0
			local floor = math.floor

			RebirthMult = v493(RebirthMult2, max(n5, floor(tonumber(p189) or 0)))
		end

		return tonumber(RebirthMult) or 1
	end,
	hitShare = function()
		local v498 = t40.cfg()
		local v499 = v498 and v498.Combat and tonumber(v498.Combat.MaxHitShare)

		return v499 or 0.34
	end
}

t42.me = function()
	local v500 = t40.species()
	local v501, v502 = t40.hp()
	local hp = v502 or v500 and v500.hp or 100

	return {
		hp = v501 or hp,
		max = hp,
		bite = math.max(1, (v500 and tonumber(v500.bite) or 10) * t42.rebirthMult(t40.n("Rebirths")))
	}
end
t42.info = function(p190, p191)
	if p190 ~= v384() then
		if not p190:GetAttribute("IsPet") then
			if p190:GetAttribute("Dead") == true then
				return nil
			end

			local v504 = tonumber(p190:GetAttribute("HP"))

			if v504 and v504 <= 0 then
				return nil
			end

			local attribute = p190:GetAttribute("EntityId")
			local v506 = v385(p190)

			if type(attribute) ~= "number" or not v506 then
				return nil
			end

			local v507 = t40.cfg()
			local t45 = {
				model = p190,
				root = v506,
				id = attribute,
				pos = v506.Position,
				hp = v504,
				maxHp = tonumber(p190:GetAttribute("MaxHP")),
				len = t40.length(p190)
			}
			local playerFromCharacter = Players:GetPlayerFromCharacter(p190)

			if p190:GetAttribute("IsCritter") then
				local attribute2 = p190:GetAttribute("Kind")
				local Critters = v507 and v507.Critters and (v507.Critters[attribute2] or v507.Critters[p190.Name])

				t45.name = Critters and Critters.name or p190.Name
				t45.dna = Critters and tonumber(Critters.dna) or 1
				t45.stage = Critters and tonumber(Critters.stageEq) or nil

				local bite = Critters and tonumber(Critters.bite)

				t45.bite = bite or 0
				t45.biteShare = Critters and tonumber(Critters.biteShare) or nil
				t45.takeShare = Critters and tonumber(Critters.hitShare) or nil
				t45.hp = t45.hp or Critters and tonumber(Critters.hp)

				local aggressive = Critters and Critters.aggressive

				t45.hostile = aggressive == "hunt" or aggressive == "swarm"
				t45.fightsBack = t45.hostile or aggressive == "retaliate"

				if p190:GetAttribute("IsBoss") then
					t45.kind = "Bosses"
					t45.hostile = true
					t45.fightsBack = true
				elseif not Critters then
					t45.kind = "Critters"
				elseif (tonumber(Critters.hp) or 0) >= 100000 then
					t45.kind = "Bosses"
					t45.hostile = true
					t45.fightsBack = true
				elseif Critters.golden then
					t45.kind = "Golden Bugs"
				elseif (tonumber(Critters.dna) or 0) >= 200 then
					t45.kind = "Golden Bugs"
				else
					t45.kind = "Critters"
				end
			else
				if playerFromCharacter then
					if playerFromCharacter == LocalPlayer then
						return nil
					end

					t45.kind = "Players"
					t45.player = playerFromCharacter
					t45.stage = tonumber(p190:GetAttribute("Stage")) or tonumber(playerFromCharacter:GetAttribute("Stage"))
					t45.name = playerFromCharacter.DisplayName

					local rebirths = tonumber(p190:GetAttribute("Rebirths")) or tonumber(playerFromCharacter:GetAttribute("Rebirths"))

					t45.rebirths = rebirths or 0
				else
					if not p190:GetAttribute("IsBot") then
						return nil
					end

					t45.kind = "Bots"
					t45.stage = tonumber(p190:GetAttribute("Stage"))
					t45.name = tostring(p190:GetAttribute("DisplayName") or p190.Name)
					t45.rebirths = tonumber(p190:GetAttribute("Rebirths")) or 0
				end

				local stage = t45.stage and t40.species(t45.stage)

				t45.species = stage and stage.name
				t45.dna = (t45.stage or 1) * 6
				t45.bite = (stage and tonumber(stage.bite) or 10) * t42.rebirthMult(t45.rebirths)
				t45.hp = t45.hp or stage and tonumber(stage.hp)
				t45.takeShare = t42.hitShare()
				t45.hostile = true
				t45.fightsBack = true
			end

			t45.maxHp = t45.maxHp or t45.hp
			t45.dist = p191 and (t45.pos - p191).Magnitude or 0

			return t45
		end
	end

	return nil
end
t42.hitOnMe = function(p192, p193)
	if not p192.fightsBack then
		return 0
	end

	if p192.biteShare then
		return p192.biteShare * p193.max
	end

	local huge = (p192.kind == "Players" or p192.kind == "Bots") and p193.max * t42.hitShare() or math.huge

	return math.min(p192.bite or 0, huge)
end
t42.hitOnThem = function(p194, p195)
	return math.max(1, math.min(p195.bite, p194.takeShare and p194.maxHp and p194.maxHp * p194.takeShare or math.huge))
end
t42.judge = function(p196, p197, p198)
	local v517 = math.ceil((p196.hp or 1) / t42.hitOnThem(p196, p198))
	local v518 = t42.hitOnMe(p196, p198)

	for _, v in ipairs(p197) do
		if v ~= p196 then
			if v.hostile and (v.pos - p196.pos).Magnitude <= 30 + v.len then
				v518 += t42.hitOnMe(v, p198)
			end
		end
	end

	p196.myHits = v517

	if v518 <= 0 then
		p196.theirHits = math.huge
		p196.winnable = v517 <= 80

		return
	end

	local v521 = math.ceil(p198.hp / v518)

	p196.theirHits = v521
	p196.winnable = v517 <= 80 and v517 <= math.max(1, math.floor(v521 * (t32.riskyFights and 1 or 0.5)))
end
t42.scan = function()
	if t42.cache and os.clock() - t42.cacheAt < 0.25 then
		return t42.cache
	end

	local v522 = v387()
	local Position = v522 and v522.Position
	local cache = {}

	for _, v in ipairs(t42.models()) do
		local v527 = t42.info(v, Position)

		if v527 then
			table.insert(cache, v527)
		end
	end

	local v528 = t42.me()

	for _, v in ipairs(cache) do
		t42.judge(v, cache, v528)

		local v531 = math.ceil(v528.hp / math.max(t42.hitOnMe(v, v528), 1e-09))
		local danger = v.hostile and t42.hitOnMe(v, v528) > 0

		if danger then
			danger = math.ceil((v.hp or 1) / t42.hitOnThem(v, v528)) >= v531
		end

		v.danger = danger
	end

	local now = os.clock()

	t42.cache = cache
	t42.cacheAt = now

	return cache
end
t42.dangers = function()
	local t46 = {}

	for _, v in ipairs(t42.scan()) do
		if v.danger then
			table.insert(t46, v)
		end
	end

	return t46
end
t42.nearDanger = function(p199, p200)
	for _, v in ipairs(t42.dangers()) do
		if (v.pos - p199).Magnitude <= (p200 or 45) + v.len then
			return v
		end
	end

	return nil
end
t42.allowed = function(p201, p202)
	if not p202 or next(p202) == nil or p202[p201.kind] then
		return true
	end

	return false
end
t42.list = function(p203, p204, p205)
	local t47 = {}

	for _, v in ipairs(t42.scan()) do
		if t42.allowed(v, p203) and (not p204 or v.dist <= p204) and not t40.inSafe(v.pos) then
			local v542 = tonumber(v.model:GetAttribute("Evolving"))

			if (not v542 or not (t40.now() - v542 < 3)) and (not p205 or v.winnable) then
				table.insert(t47, v)
			end
		end
	end

	return t47
end
t42.reach = function(p206)
	local v543 = t40.length()

	return t40.biteRange(v543) + t40.bodyRadius(p206.len) + t40.bodyRadius(v543) + 1
end
t42.bite = function(p207)
	if os.clock() < t31.nextBite then
		return false
	end

	local v544 = t40.cfg()
	local v545 = v544 and v544.Combat and tonumber(v544.Combat.BiteCooldown)

	v545 = v545 or 0.55
	t41.face(p207.pos)

	if not t38.fire("Bite", p207.id) then
		return false
	end

	t31.nextBite = os.clock() + v545 + 0.03

	local stats = t31.stats

	stats.bites += 1

	return true
end
t42.aura = function()
	if not t32.killAura or t40.dead() or t40.evolving() or t31.fleeing then
		return
	end

	if os.clock() < t31.nextBite then
		return
	end

	local v547

	for _, v in ipairs(t42.list(t32.attackTargets, 80, true)) do
		if v.dist <= t42.reach(v) then
			if v547 then
				if not ((v.hp or math.huge) < (v547.hp or math.huge)) then
					continue
				end
			end

			v547 = v
		end
	end

	if v547 then
		t42.bite(v547)
	end
end

local t48

t48 = {
	score = function(p208)
		local huntPriority = t32.huntPriority

		if huntPriority == "Most DNA" then
			return (p208.dna or 0) * 1000 - p208.dist
		end

		if huntPriority == "Lowest HP" then
			return -(p208.hp or 0) - p208.dist * 0.01
		end

		return -p208.dist
	end,
	valid = function(p209)
		local v552 = p209 and p209.winnable and t42.allowed(p209, t32.attackTargets) and not t40.inSafe(p209.pos)

		if v552 then
			v552 = p209.dist <= (t32.huntRange or 400) + 60
		end

		return v552 and not t42.nearDanger(p209.pos, 35)
	end,
	pick = function()
		local huntTarget = t31.huntTarget

		if huntTarget then
			if huntTarget.model.Parent and not t37.blocked("hunt" .. tostring(huntTarget.id)) then
				local exitTo
				local v555

				for _, v in ipairs(t42.scan()) do
					if v.model == huntTarget.model then
						v555 = v
						exitTo = 1

						break
					end
				end

				if exitTo == 1 and t48.valid(v555) then
					t31.huntTarget = v555

					return v555
				end
			end
		end

		t31.huntTarget = nil

		local v558
		local v559

		t48.skipped = 0

		local list = t42.list
		local attackTargets = t32.attackTargets
		local huntRange = t32.huntRange or 400

		for _, v in ipairs(list(attackTargets, huntRange, false)) do
			if not t37.blocked("hunt" .. tostring(v.id)) then
				if t48.valid(v) then
					local v565 = t48.score(v)

					if not v559 or v559 < v565 then
						v558 = v
						v559 = v565
					end
				else
					t48.skipped += 1
				end
			end
		end

		if v558 then
			t31.huntTarget = v558
			t31.huntSince = os.clock()
			t31.huntHp = v558.hp
		end

		return v558
	end,
	step = function()
		if not t40.dead() then
			if not t40.evolving() then
				local v566 = t48.pick()

				if not v566 then
					t48.note = (t48.skipped or 0) > 0 and "No safe targets (" .. t48.skipped .. " too strong or guarded)" or "No targets in range"

					return false
				end

				if v566.hp == t31.huntHp then
					if os.clock() - (t31.huntSince or os.clock()) > 12 then
						t31.blocked["hunt" .. tostring(v566.id)] = os.clock() + 30
						t31.huntTarget = nil

						return true
					end
				else
					t31.huntHp = v566.hp
					t31.huntSince = os.clock()
				end

				local v567 = v387().Position - v566.pos
				local vector3 = Vector3.new(v567.X, 0, v567.Z)
				local Unit = vector3.Magnitude > 0.1 and vector3.Unit or Vector3.new(1, 0, 0)
				local v570 = t40.length()
				local v571 = t40.bodyRadius(v566.len) + t40.bodyRadius(v570) + math.max(0.5, t40.biteRange(v570) * 0.4)

				t41.to(Vector3.new(v566.pos.X, v566.pos.Y - t40.bodyRadius(v566.len), v566.pos.Z) + Unit * v571, v566.pos)
				t42.bite(v566)
				t48.note = "Hunting " .. tostring(v566.name) .. (v566.hp and " (" .. v393(v566.hp) .. " HP)" or "")
				task.wait(0.12)

				return true
			end
		end

		t48.note = "Waiting for your ant"

		return false
	end
}

local t49

t49 = {
	api = function()
		local v573 = t40.registry()

		return v573 and type(v573.Orbs) == "table" and v573.Orbs or nil
	end,
	magnet = function()
		local v574 = t49.api()
		local MagnetRadius = v574 and v574.MagnetRadius and v371(v574.MagnetRadius)

		return math.max(6, tonumber(MagnetRadius) or 8)
	end,
	count = function()
		local v576 = t49.api()

		return tonumber(v576 and v576.Count and v371(v576.Count)) or 0
	end,
	targetZone = function()
		local farmZone = t32.farmZone

		if farmZone == nil or farmZone == "Current Zone" then
			return nil
		end

		if farmZone == "Best Unlocked Zone" then
			local v578 = t40.bestZone()

			return v578 and v578.id
		end

		local v579 = t40.zoneByName(farmZone)

		return v579 and v579.id
	end,
	pickSpot = function(p210)
		local v580 = t49.api()
		local v581 = v387()

		if v580 then
			if v580.Near and v581 then
				local v582 = t40.zoneAt(v581.Position)
				local Position = v581.Position
				local v584 = false

				if p210 and (not v582 or v582.id ~= p210) then
					Position = t40.zonePoint(p210) or Position
					v584 = true
				end

				local v585 = v371(v580.Near, Position, 240) or {}
				local t50 = {}

				for _, v in ipairs(v585) do
					if typeof(v) == "Vector3" then
						local v589 = not t42.nearDanger(v, 40)

						if p210 then
							local v590 = t40.zoneAt(v)

							v589 = v590 ~= nil and v590.id == p210
						end

						if v589 then
							table.insert(t50, {
								p = v,
								d = (v - v581.Position).Magnitude
							})
						end
					end
				end

				if #t50 == 0 then
					local v591
					local v592 = v584 and Position or nil

					return v591, v592
				end

				table.sort(t50, function(p211, p212)
					return p211.d < p212.d
				end)

				local v593 = t49.magnet()
				local p
				local v595

				for i = 1, math.min(#t50, 30) do
					local v597 = t50[i]
					local v598 = #(v371(v580.Near, v597.p, v593) or {}) * 10 - v597.d / 15

					if not v595 or v595 < v598 then
						p = v597.p
						v595 = v598
					end
				end

				return p
			end
		end

		return nil
	end
}
t49.step = function()
	if t40.dead() or t40.evolving() then
		t49.note = "Waiting for your ant"

		return false
	end

	local v599 = t49.targetZone()
	local v600, v601 = t49.pickSpot(v599)

	if v600 then
		t41.to(v600)

		local v602 = v599 and t40.zoneByName(v599)

		t49.note = "Eating food" .. (v602 and " in " .. tostring(v602.name) or "")
		task.wait(math.clamp((t32.farmDelay or 200) / 1000, 0.05, 2))

		return true
	end

	if v601 then
		t41.to(v601)
		t49.note = "Moving to the farm zone"
		task.wait(0.6)

		return true
	end

	local v603 = v387()
	local v604 = v603 and t42.nearDanger(v603.Position, 30)

	if not v604 then
		t49.note = "No safe food nearby, waiting for spawns"

		return false
	end

	t41.to(t40.safePoint() - Vector3.new(0, 2, 0))
	t49.note = "Hiding from " .. tostring(v604.name) .. " (too strong)"
	task.wait(1)

	return true
end

local t51 = {
	gameFolder = function(p213)
		local Game = workspace:FindFirstChild("Game")

		return Game and Game:FindFirstChild(p213)
	end
}

t51.lostEggList = function()
	local t52 = {}

	for _, v in pairs(t40.json("LostEggs")) do
		local v610 = tonumber(v)

		if v610 then
			t52[v610] = true
		end
	end

	local t53 = {}
	local LostEggs = t51.gameFolder("LostEggs")
	local children = LostEggs and LostEggs:GetChildren() or {}

	for _, child in ipairs(children) do
		local v616 = tonumber(child:GetAttribute("EggIndex"))

		if child:IsA("BasePart") and v616 and not t52[v616] then
			table.insert(t53, {
				part = child,
				idx = v616
			})
		end
	end

	local v617 = v387()

	if v617 then
		table.sort(t53, function(p214, p215)
			return (p214.part.Position - v617.Position).Magnitude < (p215.part.Position - v617.Position).Magnitude
		end)
	end

	local v618 = t53
	local v619 = LostEggs and #LostEggs:GetChildren() or 0

	return v618, v619
end
t51.lostEggs = function()
	if t40.dead() then
		return false
	end

	for _, v in ipairs(t51.lostEggList()) do
		if not v399("egg" .. v.idx, nil) and t37.attempt("egg" .. v.idx, 3, 300) then
			v399("egg" .. v.idx, 8)
			t51.note = "Collecting lost egg #" .. v.idx
			t41.to(v.part.Position)
			task.wait(0.8)

			for _, v2 in pairs(t40.json("LostEggs")) do
				if tonumber(v2) == v.idx then
					local stats = t31.stats

					stats.eggs += 1
					t37.ok("egg" .. v.idx)

					break
				end
			end

			return true
		end
	end

	return false
end
t51.powerKind = function(p216)
	local attribute = p216:GetAttribute("Kind")

	if type(attribute) == "string" then
		return attribute
	end

	return p216.Name:match("PowerUp_(.+)") or p216.Name
end
t51.powerList = function()
	local t54 = {}
	local AntPowerUps = workspace:FindFirstChild("AntPowerUps")
	local children = AntPowerUps and AntPowerUps:GetChildren() or {}

	for _, child in ipairs(children) do
		if child:IsA("BasePart") and child:GetAttribute("Gone") ~= true then
			local attribute = child:GetAttribute("TakenBy")

			if attribute == nil or attribute == 0 or attribute == "" then
				table.insert(t54, {
					part = child,
					kind = t51.powerKind(child)
				})
			end
		end
	end

	return t54
end
t51.powerUps = function()
	if t40.dead() then
		return false
	end

	local powerKinds = t32.powerKinds
	local v633 = v387()
	local v634
	local v635

	for _, v in ipairs(t51.powerList()) do
		if next(powerKinds or {}) == nil or powerKinds[v.kind] then
			if not v399("pu" .. tostring(v.part:GetDebugId()), nil) then
				if not t37.blocked("pu" .. tostring(v.part:GetDebugId())) then
					local Magnitude = v633 and (v.part.Position - v633.Position).Magnitude or 0

					if not v635 or Magnitude < v635 then
						v634 = v
						v635 = Magnitude
					end
				end
			end
		end
	end

	if not v634 then
		return false
	end

	v399("pu" .. tostring(v634.part:GetDebugId()), 3)
	t37.fail("pu" .. tostring(v634.part:GetDebugId()), 3, 90)
	t51.note = "Grabbing " .. v634.kind .. " power-up"
	t41.to(v634.part.Position)
	task.wait(0.4)

	local part = v634.part

	if not part.Parent or part:GetAttribute("Gone") == true or part:GetAttribute("TakenBy") ~= nil and part:GetAttribute("TakenBy") ~= 0 then
		local stats = t31.stats

		stats.powerups += 1
	end

	return true
end
t51.wormList = function()
	local t55 = {}
	local Worms = t51.gameFolder("Worms")
	local children = Worms and Worms:GetChildren() or {}

	for _, child in ipairs(children) do
		if child:IsA("BasePart") and child:GetAttribute("Dig") ~= true and child:GetAttribute("Id") ~= nil then
			local attribute = child:GetAttribute("TakenBy")

			if attribute == nil or attribute == 0 or attribute == "" then
				table.insert(t55, child)
			end
		end
	end

	return t55
end
t51.worms = function()
	if t40.dead() then
		return false
	end

	local v647 = v387()
	local v648
	local v649

	for _, v in ipairs(t51.wormList()) do
		local attribute = v:GetAttribute("Id")

		if not v399("worm" .. tostring(attribute), nil) and not t37.blocked("worm" .. tostring(attribute)) then
			local Magnitude = v647 and (v.Position - v647.Position).Magnitude or 0

			if not v649 or Magnitude < v649 then
				v648 = v
				v649 = Magnitude
			end
		end
	end

	if not v648 then
		return false
	end

	local attribute = v648:GetAttribute("Id")

	v399("worm" .. tostring(attribute), 3)
	t37.fail("worm" .. tostring(attribute), 3, 90)
	t41.to(v648.Position)
	task.wait(0.15)
	t38.fire("CollectWorm", { attribute })
	task.wait(0.25)

	if not v648.Parent or v648:GetAttribute("TakenBy") ~= nil then
		local stats = t31.stats

		stats.worms += 1
	end

	t51.note = "Collecting worms"

	return true
end

local t56

t56 = {
	topStage = function()
		local v657 = t40.cfg()

		return tonumber(v657 and v657.TopStage and v371(v657.TopStage, math.max(0, math.floor(t40.n("Rebirths"))))) or v657 and v657.MaxStage or 29
	end,
	barFull = function()
		local Need = t40.n("Need")

		return Need > 0 and t40.n("Power") >= Need
	end,
	evolve = function()
		if t40.dead() or t40.evolving() or t40.inDungeon() or not t56.barFull() then
			return false
		end

		local v659 = t40.stage()

		if t56.topStage() <= v659 then
			return false
		end

		local v660 = t40.stage()

		if not t38.ok(t38.invoke("Evolve")) then
			return false
		end

		local stats = t31.stats

		stats.evolves += 1
		task.wait(0.5)

		return t40.stage() ~= v660
	end,
	rebirth = function()
		if not t40.dead() then
			if not t40.evolving() and not t40.inDungeon() then
				if t40.stage() < t56.topStage() or not t56.barFull() then
					return false
				end

				local v662 = t38.ok(t38.invoke("Rebirth"))

				if v662 then
					local stats = t31.stats

					stats.rebirths += 1
					t31.huntTarget = nil
					t42.cache = nil
					v383("Rebirth", "Rebirthed! You now have " .. math.floor(t40.n("Rebirths")) .. " rebirths.")
					task.wait(2)
				end

				return v662
			end
		end

		return false
	end
}
t56.rollCost = function()
	local v664 = t40.cfg()

	return v664 and tonumber(v664.RollCostDna) or 120
end
t56.canRoll = function(p217)
	return math.max(0, math.floor(t40.n("RollTokens"))) + math.floor(math.max(0, math.floor(t40.n("DNA")) - (t32.rollReserve or 0)) / t56.rollCost()) >= p217
end
t56.roll = function()
	local v665 = t32.rollAmount == "5 Rolls" and 5

	v665 = v665 or 1

	if not t56.canRoll(v665) then
		return false
	end

	local v666 = t38.ok(t38.invoke("RollMutation", v665))

	if v666 then
		local stats = t31.stats

		stats.rolls += v665
	end

	return v666
end
t56.mutationRank = function(p218, p219)
	local v668 = t40.cfg()
	local MutationByKey = v668 and v668.MutationByKey and v668.MutationByKey[p218]

	if not MutationByKey then
		return -1
	end

	local n6 = 0
	local Rarities = v668.Rarities or {}

	for _, Rarity in ipairs(Rarities) do
		if Rarity.key == MutationByKey.rarity then
			n6 = tonumber(Rarity.order) or 0
		end
	end

	return n6 * 100 + (tonumber(p219) or 1)
end
t56.ownedMutations = function()
	local t57 = {}

	for _, v in pairs(t40.json("Mutations")) do
		if type(v) == "table" and type(v.key) == "string" then
			table.insert(t57, {
				key = v.key,
				rank = t56.mutationRank(v.key, v.stars or v.s or v.level or v.lvl)
			})
		elseif type(v) == "string" then
			table.insert(t57, {
				key = v,
				rank = t56.mutationRank(v, 1)
			})
		end
	end

	table.sort(t57, function(p220, p221)
		return p220.rank > p221.rank
	end)

	return t57
end
t56.equipBestMutations = function()
	local v677 = math.max(1, math.floor(t40.n("Slots")))
	local v678 = t56.ownedMutations()
	local t58 = {}
	local t59 = {}
	local v681, v682, v683 = ipairs(v678)
	local v684 = geniter(v681, v682, v683)

	while true do
		local v685 = table.pack(v684())

		if not v685[1] then
			break
		end

		local v686 = v685[3]

		if v677 <= #t59 then
			break
		end

		if not t58[v686.key] and v686.rank >= 0 then
			t58[v686.key] = true
			table.insert(t59, v686.key)
		end
	end

	local Equipped = t40.json("Equipped")
	local t60 = {}

	for i = 1, v677 do
		local v690 = Equipped[i]

		if type(v690) == "string" and v690 ~= "" then
			t60[v690] = i
		end
	end

	local v691, v692, v693 = ipairs(t59)

	for _, v in v691, v692, v693 do
		if not t60[v] then
			for i = 1, v677 do
				local v697 = Equipped[i]

				if type(v697) ~= "string" then
					return (t38.ok(t38.invoke("EquipMutation", v, i)))
				end

				if v697 == "" or not t58[v697] then
					return (t38.ok(t38.invoke("EquipMutation", v, i)))
				end
			end
		end
	end

	return false
end
t56.eggs = function()
	local v698 = t40.cfg()
	local t61 = {}
	local PetEggByKey = v698 and v698.PetEggByKey or {}

	for k, v in pairs(PetEggByKey) do
		if type(v) == "table" and tonumber(v.cost) then
			table.insert(t61, {
				key = k,
				cost = tonumber(v.cost),
				label = v397(v.name or k) .. " (" .. v393(v.cost) .. " DNA)"
			})
		end
	end

	table.sort(t61, function(p222, p223)
		return p222.cost < p223.cost
	end)

	return t61
end
t56.hatch = function()
	local v703

	for _, v in ipairs(t56.eggs()) do
		if v.label == t32.hatchEgg then
			v703 = v
		end
	end

	if not v703 then
		return false
	end

	if math.floor(t40.n("DNA")) - (t32.hatchReserve or 0) < v703.cost then
		return false
	end

	local v706 = t38.ok(t38.invoke("HatchPet", v703.key))

	if v706 then
		local stats = t31.stats

		stats.hatches += 1
	end

	return v706
end
t56.equipBestPets = function()
	return t38.ok(t38.invoke("EquipPet", "best"))
end
t56.fusePets = function()
	local v708 = t40.cfg()

	if v708 then
		if v708.PetFuseCost then
			local PetsOwned = t40.json("PetsOwned")
			local PetLevels = t40.json("PetLevels")
			local t62 = {}

			for _, v in pairs(t40.json("PetsEquipped")) do
				if type(v) == "string" then
					t62[v] = (t62[v] or 0) + 1
				end
			end

			local v714 = tonumber(v708.PetMaxLevel and v371(v708.PetMaxLevel)) or 99
			local v715 = false

			for k, v in pairs(PetsOwned) do
				local v718 = tonumber(v) or 0
				local v719 = math.max(1, math.floor(tonumber(PetLevels[k]) or 1))
				local v720 = tonumber(v371(v708.PetFuseCost, v719)) or 0
				local v721 = v718 - math.max(1, t62[k] or 0)

				if v719 < v714 and v720 > 0 and v720 <= v721 then
					if t38.ok(t38.invoke("FusePet", k)) then
						v715 = true
					end

					task.wait(0.3)
				end
			end

			return v715
		end
	end

	return false
end
t56.moleItems = function()
	local v722 = t40.cfg()
	local t63 = {}
	local MoleShop = v722 and v722.Content and v722.Content.MoleShop or {}

	for _, v in ipairs(MoleShop) do
		table.insert(t63, {
			key = v.key,
			cost = tonumber(v.cost) or 0,
			once = v.once == true,
			label = v397(v.name or v.key) .. " (" .. tostring(v.cost) .. " Worms)"
		})
	end

	return t63
end
t56.moleBuy = function(p224)
	local t64 = {}

	for k, v in pairs(t40.json("MoleBought")) do
		t64[type(v) == "string" and v or k] = true
	end

	local v730 = false

	for _, v in ipairs(t56.moleItems()) do
		if p224[v.label] and (not v.once or not t64[v.key]) and v.cost <= t40.n("Worms") then
			if t38.ok(t38.invoke("MoleBuy", v.key)) then
				v730 = true
			end

			task.wait(0.3)
		end
	end

	return v730
end

local t65

t65 = {
	current = function()
		local v734 = t40.cfg()

		if v734 then
			if v734.MutationByKey then
				local v735, v736, v737 = pairs(t40.json("Equipped"))
				local v738 = geniter(v735, v736, v737)
				local v739 = table.pack(v738())

				if not v739[1] then
					return nil
				end

				local v740 = v739[3]
				local v741

				while true do
					v741 = type(v740) == "string" and v734.MutationByKey[v740]

					if not v741 or not v741.ability then
						local v742 = table.pack(v738())

						if not v742[1] then
							return nil
						end

						v740 = v742[3]

						continue
					end

					if not v734.IsButtonAbility or v371(v734.IsButtonAbility, v741.ability) then
						break
					end

					local v743 = table.pack(v738())

					if not v743[1] then
						return nil
					end

					v740 = v743[3]
				end

				return v741.ability
			end
		end

		return nil
	end,
	range = function(p225, p226)
		local v744 = t40.cfg()
		local Abilities = v744 and v744.Abilities and v744.Abilities[p225]

		if not Abilities then
			return 0
		end

		if p225 == "Spit" or p225 == "Meteor" then
			return (Abilities.Range or 60) + p226 * 4
		end

		if p225 == "Web" then
			return (Abilities.Range or 60) + p226 * 3
		end

		return (Abilities.Radius or 1) * p226 + (Abilities.RadiusAdd or 6)
	end,
	step = function()
		if not t40.dead() then
			if not t40.evolving() and not t40.inDungeon() and not (os.clock() < t31.abilityReady) then
				local v746 = t65.current()

				if not v746 or v746 == "Dash" or v746 == "Fly" then
					return
				end

				local v747 = t40.cfg().Abilities[v746]
				local v748 = v387()

				if not v747 or not v748 then
					return
				end

				local v749

				for _, v in ipairs(t42.list(t32.attackTargets, t65.range(v746, t40.length()), true)) do
					if not v749 or v.dist < v749.dist then
						v749 = v
					end
				end

				if not v749 then
					return
				end

				local pos = (v746 == "Spit" or v746 == "Meteor" or v746 == "Web") and v749.pos or v748.Position

				t41.face(v749.pos)

				if t38.fire("Ability", v746, pos) then
					t31.abilityReady = os.clock() + (tonumber(v747.Cooldown) or 10) + 0.15
				end

				return
			end
		end
	end
}

local t66

t66 = {
	seen = {},
	goldenHour = function()
		local AntState = ReplicatedStorage:FindFirstChild("AntState")

		if not AntState then
			return nil
		end

		local v755 = tonumber(AntState:GetAttribute("GoldenStart")) or 0
		local v756 = tonumber(AntState:GetAttribute("GoldenEnd")) or 0
		local v757 = t40.now()

		if v755 > 0 and v755 <= v757 and v757 < v756 then
			return true, v756 - v757
		end

		if v757 < v755 then
			return false, v755 - v757
		end

		return false, nil
	end,
	watch = function()
		if t32.goldenAlerts then
			local v758 = t66.goldenHour()

			if v758 and not t66.ghOn then
				NX.notify("Golden Hour", "Golden Hour started: double DNA and power for 20 minutes!", 8, true)
			end

			t66.ghOn = v758
		end

		if t32.rareAlerts then
			local v759 = v387()

			for _, v in ipairs(t42.models()) do
				if not t66.seen[v] then
					local v762 = t42.info(v, v759 and v759.Position)

					if v762 and (v762.kind == "Golden Bugs" or v762.kind == "Bosses") then
						t66.seen[v] = true
						NX.notify(v762.kind == "Bosses" and "Boss Spawned" or "Rare Bug Spawned", tostring(v762.name) .. " is " .. math.floor(v762.dist) .. "m away.", 8, true)
					end
				end
			end

			for k in pairs(t66.seen) do
				if not k.Parent then
					t66.seen[k] = nil
				end
			end
		end
	end
}

local t67 = {
	claim = function(p227, ...)
		local v765 = t38.ok(t38.invoke(p227, ...))

		if v765 then
			local stats = t31.stats

			stats.claims += 1
		end

		return v765
	end
}

t67.daily = function()
	local DailyNext = t40.n("DailyNext")

	if DailyNext > 0 and t40.now() < DailyNext then
		return false
	end

	return t67.claim("ClaimDaily")
end
t67.playtime = function()
	local v768 = t40.cfg()
	local Playtime = v768 and v768.Playtime

	Playtime = Playtime or {}

	local PlaytimeClaimed = t40.json("PlaytimeClaimed")
	local t68 = {}

	for k, v in pairs(PlaytimeClaimed) do
		if v == true then
			t68[tonumber(k) or k] = true
		elseif tonumber(v) then
			t68[tonumber(v)] = true
		end
	end

	local PlayStart = t40.n("PlayStart")
	local huge = PlayStart > 0 and t40.now() - PlayStart or math.huge
	local v776 = false

	for i, v in ipairs(Playtime) do
		if not t68[i] then
			if (tonumber(v.minutes) or 0) * 60 <= huge then
				if t67.claim("ClaimPlaytime", i) then
					v776 = true
				end

				task.wait(0.2)
			end
		end
	end

	return v776
end
t67.quests = function()
	local v779 = false

	for _, v in ipairs({
		1,
		2,
		3,
		4,
		5,
		"bonus"
	}) do
		if t67.claim("ClaimQuest", v) then
			v779 = true
		end

		task.wait(0.15)
	end

	return v779
end
t67.records = function()
	local v782 = t40.cfg()
	local v783 = false
	local List = v782 and v782.Records and v782.Records.List or {}

	for _, v in ipairs(List) do
		if v.key and t67.claim("ClaimRecord", v.key) then
			v783 = true
		end

		task.wait(0.15)
	end

	return v783
end
t67.kills = function()
	local v787 = t40.cfg()
	local Content = v787 and v787.Content

	Content = Content and v787.Content.Kills and v787.Content.Kills.Milestones or {}

	local KillTrack = t40.json("KillTrack")
	local v790 = false

	for i = 1, #Content do
		if not KillTrack[i] and not KillTrack[tostring(i)] then
			if t67.claim("ClaimKill", i) then
				v790 = true
			end

			task.wait(0.15)
		end
	end

	return v790
end
t67.pass = function()
	local PassAction = t67.claim("PassAction", "claimAll")
	local v793 = t40.cfg()
	local v794 = v793 and v793.Content and v793.Content.Weekly and tonumber(v793.Content.Weekly.Count) or 5

	for i = 1, v794 do
		if t67.claim("PassAction", "weekly", i) then
			PassAction = true
		end

		task.wait(0.15)
	end

	if t67.claim("PassAction", "weeklyBonus") then
		PassAction = true
	end

	return PassAction
end
t67.codes = function()
	local v796 = t40.cfg()
	local n7 = 0
	local Codes = v796 and v796.Codes or {}

	for k in pairs(Codes) do
		if t67.claim("Redeem", tostring(k)) then
			n7 += 1
		end

		task.wait(0.3)
	end

	return n7
end
t67.community = function()
	return t67.claim("CommunityClaim")
end
t67.all = function()
	t67.daily()
	t67.playtime()
	t67.quests()
	t67.records()
	t67.kills()
	t67.pass()
	t67.community()
end

local labels = {
	flee = "Healing in the safe zone",
	eggs = "Collecting lost eggs"
}

labels.power = "Grabbing power-ups"
labels.worms = "Collecting worms"
labels.hunt = "Hunting"
labels.farm = "Farming food"

local t69 = {
	LABELS = labels
}
local t70 = {
	"eggs",
	"autoLostEggs",
	t51.lostEggs
}
local t71 = {
	"power",
	"autoPowerUps",
	t51.powerUps
}
local t72 = {
	"worms",
	"autoWorms",
	t51.worms
}
local t73 = {
	"hunt",
	"autoHunt",
	t48.step
}
local t74 = {
	"farm",
	"autoFarm",
	t49.step
}

t69.JOBS = {
	{
		"flee",
		"autoFlee",
		({
			step = function()
				if t40.dead() then
					t31.fleeing = false

					return false
				end

				if t32.autoFlee then
					local v807 = v387()
					local v808 = v807 and not t40.inSafe(v807.Position) and t42.nearDanger(v807.Position, 20)

					if v808 then
						if v808.model:GetAttribute("Dead") ~= true then
							local v809, v810 = t40.hp()

							if v809 and v810 and v810 > 0 and v809 / v810 < 0.6 then
								t31.fleeing = true
							end
						end
					end
				end

				if not t32.autoFlee then
					t31.fleeing = false

					return false
				end

				local v811, v812 = t40.hp()

				if not v811 or not v812 or v812 <= 0 then
					return false
				end

				local v813 = v811 / v812 * 100

				if not t31.fleeing then
					if v813 < (t32.fleeAt or 30) then
						t31.fleeing = true
					end
				elseif math.max(t32.fleeResume or 90, (t32.fleeAt or 30) + 5) <= v813 then
					t31.fleeing = false

					return false
				end

				if not t31.fleeing then
					return false
				end

				local v814 = v387()

				if v814 and not t40.inSafe(v814.Position) then
					t41.to(t40.safePoint() - Vector3.new(0, 2, 0))
				end

				task.wait(0.4)

				return true
			end
		}).step
	},
	t70,
	t71,
	t72,
	t73,
	t74
}
t69.any = function()
	for _, job in ipairs(t69.JOBS) do
		if t32[job[2]] then
			return true
		end
	end

	return false
end
t69.status = function()
	if not t69.any() then
		return "Off"
	end

	if t31.job == "hunt" and t48.note then
		return t48.note
	end

	if t31.job == "farm" and t49.note then
		return t49.note
	end

	if t31.job then
		return t69.LABELS[t31.job] or t31.job
	end

	return t69.idle or "Waiting"
end
t69.tick = function()
	if t31.manual then
		return
	end

	if t40.inDungeon() then
		t31.job = nil
		t69.idle = "Paused while in the dungeon"

		return
	end

	if t40.dead() then
		t31.job = nil
		t31.huntTarget = nil
		t69.idle = "Waiting to respawn"

		return
	end

	for _, job in ipairs(t69.JOBS) do
		if not t32[job[2]] or t37.blocked("job" .. job[1]) then
			continue
		end

		t31.job = job[1]

		local ok, result = pcall(job[3])

		if not ok then
			t31.job = nil
			t31.blocked["job" .. job[1]] = os.clock() + 5
			warn("[NEOX HUB] " .. job[1] .. ": " .. tostring(result))

			continue
		end

		if result then
			return
		end

		t31.job = nil
	end

	t69.idle = "Nothing to do right now"
end
t69.refresh = function()
	if t69.any() then
		v378("Brain", 0.05, t69.tick)
	else
		v382("Brain")
		t31.job = nil
		t31.huntTarget = nil
		t31.fleeing = false
	end
end

local t75

t75 = {
	stop = function()
		if t75.bv then
			t75.bv:Destroy()
			t75.bv = nil
		end

		if t75.bg then
			t75.bg:Destroy()
			t75.bg = nil
		end

		local v822 = v388()

		if v822 then
			v822.PlatformStand = false
		end
	end,
	step = function()
		local v823 = v387()
		local v824 = v388()

		if not v823 then
			return
		end

		if not t75.bv or t75.bv.Parent ~= v823 then
			t75.stop()
			t75.bv = Instance.new("BodyVelocity")
			t75.bv.MaxForce = Vector3.new(1000000, 1000000, 1000000)
			t75.bv.Velocity = Vector3.zero
			t75.bv.Parent = v823
			t75.bg = Instance.new("BodyGyro")
			t75.bg.MaxTorque = Vector3.new(1000000, 1000000, 1000000)
			t75.bg.P = 9000
			t75.bg.Parent = v823
		end

		if v824 then
			v824.PlatformStand = true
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

		if v824 and v824.MoveDirection.Magnitude > 0 and vector3.Magnitude == 0 then
			vector3 = v824.MoveDirection
		end

		t75.bv.Velocity = vector3.Magnitude > 0 and vector3.Unit * t32.flySpeed or Vector3.zero
		t75.bg.CFrame = workspace.CurrentCamera.CFrame
	end
}

local t76 = {}

t76.folder = function()
	if not t76.root or not t76.root.Parent then
		local Folder = Instance.new("Folder")

		Folder.Name = "NeoxAntEsp"
		Folder.Parent = workspace.CurrentCamera or workspace
		t76.root = Folder
	end

	return t76.root
end
t76.set = function(p228, p229, p230, p231, p232, p233)
	local v828 = p228 .. ":" .. p229
	local v829 = t31.markers[v828]

	if not v829 then
		v829 = {
			group = p228,
			part = Instance.new("Part")
		}
		v829.part.Anchored = true
		v829.part.CanCollide = false
		v829.part.CanQuery = false
		v829.part.CanTouch = false
		v829.part.Transparency = 1
		v829.part.Size = Vector3.new(0.2, 0.2, 0.2)
		v829.part.Parent = t76.folder()
		v829.bb = Instance.new("BillboardGui")
		v829.bb.AlwaysOnTop = true
		v829.bb.Size = UDim2.fromOffset(200, 28)
		v829.bb.StudsOffset = Vector3.new(0, 2.5, 0)
		v829.bb.Adornee = v829.part
		v829.bb.Parent = t76.folder()
		v829.label = Instance.new("TextLabel")
		v829.label.BackgroundTransparency = 1
		v829.label.Size = UDim2.fromScale(1, 1)
		v829.label.Font = Enum.Font.GothamBold
		v829.label.TextSize = 13
		v829.label.TextStrokeTransparency = 0.4
		v829.label.Parent = v829.bb
		t31.markers[v828] = v829
	end

	v829.seen = true

	if p230 then
		v829.part.CFrame = CFrame.new(p230)
	end

	if p233 then
		if not v829.hl then
			v829.hl = Instance.new("Highlight")
			v829.hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			v829.hl.FillTransparency = 0.65
			v829.hl.Parent = t76.folder()
		end

		v829.hl.Adornee = p233
		v829.hl.FillColor = p232
		v829.hl.OutlineColor = p232
	end

	v829.label.Text = p231
	v829.label.TextColor3 = p232
end
t76.sweep = function(p234)
	for k, marker in pairs(t31.markers) do
		if marker.group == p234 then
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
t76.clear = function(p235)
	for k, marker in pairs(t31.markers) do
		if p235 == nil or marker.group == p235 then
			marker.part:Destroy()
			marker.bb:Destroy()

			if marker.hl then
				marker.hl:Destroy()
			end

			t31.markers[k] = nil
		end
	end
end

local function v834(p236)
	local v835 = v387()

	return v835 and math.floor((p236 - v835.Position).Magnitude) or 0
end
local function v836(p237)
	if p237 then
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
local function v845(p238)
	if p238 then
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
local function v849(p239)
	local v850 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p239)
	local ok, result = pcall(function()
		return game:HttpGet(v850)
	end)

	if not ok then
		return {}
	end

	local ok2, result2 = pcall(function()
		return HttpService:JSONDecode(result)
	end)

	if ok2 then
		if type(result2) == "table" and type(result2.data) == "table" then
			return result2.data
		end
	end

	return {}
end
local function v855(p240)
	pcall(function()
		TeleportService:TeleportToPlaceInstance(game.PlaceId, p240, LocalPlayer)
	end)
end
local function v856(p241)
	local t77 = {}
	local v858 = v849
	local v859 = p241 and "Asc" or "Desc"

	for _, v in ipairs(v858(v859)) do
		if v.id ~= game.JobId then
			if (v.playing or 0) < (v.maxPlayers or 0) then
				if p241 then
					if not ((v.playing or 0) > 0) then
						continue
					end
				end

				table.insert(t77, v)
			end
		end
	end

	if #t77 == 0 then
		return false
	end

	v855(p241 and t77[1].id or t77[math.random(1, #t77)].id)

	return true
end
local function v862()
	if #Players:GetPlayers() <= 1 then
		pcall(function()
			TeleportService:Teleport(game.PlaceId, LocalPlayer)
		end)
	else
		v855(game.JobId)
	end
end
local function v863(p242)
	if type(setfpscap) == "function" then
		pcall(setfpscap, p242)

		return true
	end

	return false
end
local function v864(p243)
	local v865 = v387()

	return v865 and math.floor((p243 - v865.Position).Magnitude) or 0
end

local t78

t78 = {
	COLORS = {
		Critters = Color3.fromRGB(120, 220, 120),
		["Golden Bugs"] = Color3.fromRGB(255, 214, 64),
		Bosses = Color3.fromRGB(255, 60, 60),
		Bots = Color3.fromRGB(120, 180, 255),
		Players = Color3.fromRGB(200, 140, 255)
	},
	creatures = function()
		local v867 = t42.list(t32.espTargets, 700)

		table.sort(v867, function(p244, p245)
			return p244.dist < p245.dist
		end)

		for i, v in ipairs(v867) do
			if i > 60 then
				break
			end

			local hp = v.hp

			if hp then
				hp = " [" .. v393(v.hp) .. (v.maxHp and "/" .. v393(v.maxHp) or "") .. " HP]"
			end

			hp = hp or ""

			local v871 = v.species and " " .. v.species or ""
			local v872 = v.danger and " DANGER" or v.winnable and " CAN WIN" or " RISKY"

			t76.set("ants", tostring(v.id), v.pos + Vector3.new(0, v.len * 0.4, 0), string.format("%s%s%s%s %dm", tostring(v.name), v871, hp, v872, math.floor(v.dist)), v.danger and Color3.fromRGB(255, 60, 60) or t78.COLORS[v.kind] or Color3.new(1, 1, 1), v.model)
		end

		t76.sweep("ants")
	end,
	lostEggs = function()
		for _, v in ipairs(t51.lostEggList()) do
			t76.set("eggs", tostring(v.idx), v.part.Position, string.format("Lost Egg #%d %dm", v.idx, v864(v.part.Position)), Color3.fromRGB(255, 226, 140))
		end

		t76.sweep("eggs")
	end
}
t78.powerUps = function()
	for _, v in ipairs(t51.powerList()) do
		t76.set("power", v.part:GetDebugId(), v.part.Position, string.format("%s Power-Up %dm", v.kind, v864(v.part.Position)), Color3.fromRGB(80, 230, 255))
	end

	t76.sweep("power")
end
t78.worms = function()
	for _, v in ipairs(t51.wormList()) do
		t76.set("worms", tostring(v:GetAttribute("Id")), v.Position, string.format("Worm %dm", v864(v.Position)), Color3.fromRGB(255, 160, 200))
	end

	t76.sweep("worms")
end

local function v879()
	t31.alive = false
	table.clear(t34)

	for k in pairs(t32) do
		if type(t32[k]) == "boolean" then
			t32[k] = false
		end
	end

	v836(false)
	v845(false)
	t75.stop()
	t76.clear()

	if t76.root then
		pcall(function()
			t76.root:Destroy()
		end)
	end

	for k in pairs(t31.noclipParts) do
		if k.Parent then
			k.CanCollide = true
		end
	end

	local v882 = v388()

	if v882 and t31.walkSet then
		v882.WalkSpeed = 16
	end

	if v882 and t31.jumpSet then
		v882.JumpPower = 50
	end

	pcall(function()
		RunService:Set3dRenderingEnabled(true)
	end)

	for _, v in ipairs(t33) do
		pcall(function()
			v:Disconnect()
		end)
	end

	table.clear(t33)
end
local function v885(p246, p247, p248)
	local v886 = NX.card(p246, p247)
	local ok, result = pcall(p248, v886)

	if not ok then
		warn("[NEOX HUB] " .. p246 .. "/" .. p247 .. ": " .. tostring(result))
		pcall(function()
			v886:AddParagraph({
				Title = "This section hit an error",
				Content = tostring(result)
			})
		end)
	end
end
local function v889(p249, p250, p251, p252, p253, p254)
	local _

	return p249:AddToggle(p250, {
		Text = p251,
		Callback = function(p255)
			if p255 then
				v378(p250, p252, p253)
			else
				v382(p250)
			end

			if p254 then
				p254(p255)
			end
		end
	})
end
local function v893(p256, p257, p258)
	task.spawn(function()
		local v894
		local u895 = false
		local u896

		while t31.alive do
			if not u895 then
				u895 = true
				task.spawn(function()
					local ok, result = pcall(p257)

					if not ok then
						warn("[NEOX HUB] status: " .. tostring(result))
						result = "Info unavailable right now"
					end

					u896 = result
					u895 = false
				end)
			end

			local v899 = u896

			if type(v899) == "string" and v899 ~= v894 then
				v894 = v899
				pcall(function()
					p256:SetText(v899)
				end)
			end

			task.wait(p258 or 0.5)
		end
	end)
end
local function v900(p259)
	local v901 = tonumber(p259)

	if v901 and v901 == v901 then
		return tostring(math.floor(v901))
	end

	return "0"
end
local function v902(p260)
	local function v903(p261)
		t32[p260] = p261
	end

	return v903
end
local function v904()
	local t79 = {}

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			table.insert(t79, player.DisplayName)
		end
	end

	table.sort(t79)

	return t79
end
local function v908(p262)
	for _, player in ipairs(Players:GetPlayers()) do
		if player.DisplayName == p262 or player.Name == p262 then
			return player
		end
	end

	return nil
end
local function v911(p263)
	local t80 = {}

	for _, v in ipairs(p263) do
		table.insert(t80, v.label)
	end

	return t80
end
local function v915()
	local v916 = t40.cfg()
	local t81 = {}

	for _, v in ipairs(t40.zones()) do
		table.insert(t81, v.name)
	end

	if #t81 == 0 then
		t81 = {
			"Grass Meadow",
			"Dusty Dunes",
			"Flower Field",
			"Mushroom Hollow"
		}
	end

	local t82 = {
		"Current Zone",
		"Best Unlocked Zone"
	}

	for _, v in ipairs(t81) do
		table.insert(t82, v)
	end

	local t83 = {}
	local PowerUpByKey = v916 and v916.PowerUpByKey or {}

	for k in pairs(PowerUpByKey) do
		table.insert(t83, tostring(k))
	end

	table.sort(t83)

	if #t83 == 0 then
		t83 = {
			"Frenzy",
			"Jaws",
			"Magnet",
			"Shield",
			"Speed"
		}
	end

	local function v926(p264, p265, p266, p267)
		local _

		return p264:AddToggle(p265, {
			Text = p266,
			Callback = function(p268)
				t32[p267] = p268

				if not p268 and p267 == "autoHunt" then
					t31.huntTarget = nil
				end

				t69.refresh()
			end
		})
	end
	local function v930(p269, p270)
		task.spawn(function()
			if t31.manual then
				v383(p269, "Still finishing the last action.")

				return
			end

			t31.manual = true

			local now = os.clock()

			while t31.job and os.clock() - now < 3 do
				task.wait(0.05)
			end

			local ok, result = pcall(p270)

			if not ok then
				v383(p269, "Error: " .. tostring(result))
			end

			t31.manual = nil
		end)
	end
	local function v934(p271)
		local v935 = t40.zoneByName(p271)

		return v935 and t40.zonePoint(v935.id)
	end

	v885("Farming", "Status", function(p272)
		local function v936()
			local v937 = t40.species()
			local Need = t40.n("Need")
			local Power = t40.n("Power")
			local v940 = Need > 0 and math.floor(math.min(Power / Need, 1) * 100) or 0
			local v941, v942 = t40.hp()
			local v943 = v387()
			local v944 = v943 and t40.zoneAt(v943.Position)
			local name, name2, v947, v948, v949, v950, v951, v952, v953, v954, v955, v956, v957

			name = v937 and v937.name or "?"
			v957 = v900(t40.stage())
			v956 = v900(t56.topStage())
			v955 = v393(Power)
			v954 = v393(Need)
			v953 = v393(t40.n("DNA"))
			v952 = v900(t40.n("Rebirths"))
			v951 = v900(t40.n("RollTokens"))
			v950 = v900(t40.n("Worms"))
			v949 = v900(t40.n("Kills"))
			v948 = v941 and v393(v941) .. " / " .. v393(v942) or "?"
			name2 = v944 and v944.name

			if not name2 then
				name2 = v943

				if not name2 then
					name2 = "?"
					v947 = function()
						local v958, v959 = t66.goldenHour()

						if v958 then
							return "ACTIVE (" .. math.floor(v959 / 60) .. "m left)"
						end

						if v959 then
							return "in " .. math.floor(v959 / 60) .. "m"
						end

						return "Not scheduled"
					end

					return "Species: " .. name .. "  |  Stage: " .. v957 .. " / " .. v956 .. "\nPower: " .. v955 .. " / " .. v954 .. " (" .. v940 .. "%)" .. "\nDNA: " .. v953 .. "  |  Rebirths: " .. v952 .. "  |  Rolls: " .. v951 .. "\nWorms: " .. v950 .. "  |  Kills: " .. v949 .. "\nHP: " .. v948 .. "  |  Zone: " .. name2 .. "\nGolden Hour: " .. v947() .. "\nDoing: " .. t69.status()
				end

				name2 = t40.inSafe(v943.Position) and "Nest"

				if not name2 then
					name2 = "?"
					v947 = function()
						local v960, v961 = t66.goldenHour()

						if v960 then
							return "ACTIVE (" .. math.floor(v961 / 60) .. "m left)"
						end

						if v961 then
							return "in " .. math.floor(v961 / 60) .. "m"
						end

						return "Not scheduled"
					end

					return "Species: " .. name .. "  |  Stage: " .. v957 .. " / " .. v956 .. "\nPower: " .. v955 .. " / " .. v954 .. " (" .. v940 .. "%)" .. "\nDNA: " .. v953 .. "  |  Rebirths: " .. v952 .. "  |  Rolls: " .. v951 .. "\nWorms: " .. v950 .. "  |  Kills: " .. v949 .. "\nHP: " .. v948 .. "  |  Zone: " .. name2 .. "\nGolden Hour: " .. v947() .. "\nDoing: " .. t69.status()
				end
			end

			v947 = function()
				local v962, v963 = t66.goldenHour()

				if v962 then
					return "ACTIVE (" .. math.floor(v963 / 60) .. "m left)"
				end

				if v963 then
					return "in " .. math.floor(v963 / 60) .. "m"
				end

				return "Not scheduled"
			end

			return "Species: " .. name .. "  |  Stage: " .. v957 .. " / " .. v956 .. "\nPower: " .. v955 .. " / " .. v954 .. " (" .. v940 .. "%)" .. "\nDNA: " .. v953 .. "  |  Rebirths: " .. v952 .. "  |  Rolls: " .. v951 .. "\nWorms: " .. v950 .. "  |  Kills: " .. v949 .. "\nHP: " .. v948 .. "  |  Zone: " .. name2 .. "\nGolden Hour: " .. v947() .. "\nDoing: " .. t69.status()
		end

		v893(p272:AddParagraph({
			Title = "Your Ant",
			Content = "Updating..."
		}), v936, 0.5)
		v893(p272:AddParagraph({
			Title = "Session",
			Content = "Updating..."
		}), function()
			local stats = t31.stats

			return "Evolves: " .. v900(stats.evolves) .. "  |  Rebirths: " .. v900(stats.rebirths) .. "  |  Bites: " .. v900(stats.bites) .. "\nRolls: " .. v900(stats.rolls) .. "  |  Pets Hatched: " .. v900(stats.hatches) .. "  |  Rewards: " .. v900(stats.claims) .. "\nLost Eggs: " .. v900(stats.eggs) .. "  |  Power-Ups: " .. v900(stats.powerups) .. "  |  Worms: " .. v900(stats.worms)
		end, 1)
		p272:AddButton({
			Text = "Reset Session Stats",
			Func = function()
				for k in pairs(t31.stats) do
					t31.stats[k] = 0
				end
			end
		})
	end)
	v885("Farming", "Food Farm", function(p273)
		v893(p273:AddParagraph({
			Title = "Food",
			Content = "Updating..."
		}), function()
			local v966 = t40.bestZone()

			return "Food On Map: " .. v900(t49.count()) .. "  |  Magnet Range: " .. v900(t49.magnet()) .. "\nBest Unlocked Zone: " .. (v966 and v966.name or "?") .. "\nStatus: " .. (t32.autoFarm and (t49.note or "Starting") or "Off")
		end, 0.5)
		v926(p273, "AutoFarm", "Auto Farm Food", "autoFarm")
		p273:AddDropdown("FarmZone", {
			Text = "Farm Zone",
			Values = t82,
			Callback = v902("farmZone")
		})
		p273:AddSlider("FarmDelay", {
			Text = "Farm Teleport Delay (ms)",
			Min = 50,
			Max = 1000,
			Default = 200,
			Rounding = 0,
			Callback = v902("farmDelay")
		})
	end)
	v885("Farming", "Collectibles", function(p274)
		local spilled = {}

		v893(p274:AddParagraph({
			Title = "Collectibles",
			Content = "Updating..."
		}), function()
			local v968, v969 = t51.lostEggList()

			return "Lost Eggs Left: " .. v900(#v968) .. " / " .. v900(v969) .. "\nPower-Ups On Map: " .. v900(#t51.powerList()) .. "\nWorms On Map: " .. v900(#t51.wormList()) .. "  |  Your Worms: " .. v900(t40.n("Worms"))
		end, 1)
		v926(p274, "AutoLostEggs", "Auto Collect Lost Eggs", "autoLostEggs")
		v926(p274, "AutoPowerUps", "Auto Grab Power-Ups", "autoPowerUps")
		p274:AddDropdown("PowerKinds", {
			Text = "Power-Up Types",
			Values = t83,
			Multi = true,
			Callback = v902("powerKinds")
		})
		v926(p274, "AutoWorms", "Auto Collect Worms", "autoWorms")
	end)
	v885("Combat", "Targets", function(p275)
		p275:AddParagraph({
			Title = "How Targets Work",
			Content = "Kill Aura, Auto Hunt and Auto Use Ability only attack targets picked here (empty = all). They only fight what you can beat: the hub compares your HP and bite against the enemy and anything guarding it."
		})
		p275:AddDropdown("AttackTargets", {
			Text = "Attack Targets",
			Values = t42.KINDS,
			Multi = true,
			Callback = function(p276)
				t32.attackTargets = p276
				t31.huntTarget = nil

				return
			end
		})

		do
			v893(p275:AddParagraph({
				Title = "Nearby Fights",
				Content = "Updating..."
			}), function()
				local n8 = 0
				local n9 = 0
				local n10 = 0

				for _, v in ipairs(t42.scan()) do
					if v.dist <= 300 then
						if v.danger then
							n10 += 1
						elseif v.winnable then
							n8 += 1
						else
							n9 += 1
						end
					end
				end

				local v975 = t42.me()

				return "Your HP: " .. v393(v975.hp) .. " / " .. v393(v975.max) .. "  |  Your Bite: ~" .. v393(v975.bite) .. "\nWithin 300m: " .. n8 .. " beatable, " .. n9 .. " not worth it, " .. n10 .. " dangerous"
			end, 1)
			p275:AddToggle("RiskyFights", {
				Text = "Allow Risky Fights",
				Callback = function(p277)
					t32.riskyFights = p277
					t31.huntTarget = nil
					t42.cache = nil
				end
			})

			return
		end
	end)
	v885("Combat", "Kill Aura", function(p278)
		v889(p278, "KillAura", "Kill Aura", 0.05, t42.aura, function(p279)
			t32.killAura = p279
		end)
	end)
	v885("Combat", "Auto Hunt", function(p280)
		v893(p280:AddParagraph({
			Title = "Hunt",
			Content = "Updating..."
		}), function()
			local huntTarget = t31.huntTarget

			return "Target: " .. (huntTarget and tostring(huntTarget.name) .. " [" .. huntTarget.kind .. "]" or "None") .. "\nStatus: " .. (t32.autoHunt and (t48.note or "Starting") or "Off")
		end, 0.5)
		v926(p280, "AutoHunt", "Auto Hunt", "autoHunt")
		p280:AddDropdown("HuntPriority", {
			Text = "Hunt Priority",
			Values = {
				"Closest",
				"Most DNA",
				"Lowest HP"
			},
			Callback = function(p281)
				t32.huntPriority = p281
				t31.huntTarget = nil
			end
		})
		p280:AddSlider("HuntRange", {
			Text = "Hunt Range",
			Min = 50,
			Max = 1500,
			Default = 400,
			Rounding = 0,
			Callback = function(p282)
				t32.huntRange = p282
				t31.huntTarget = nil
			end
		})
	end)
	v885("Combat", "Abilities", function(p283)
		v893(p283:AddParagraph({
			Title = "Ability",
			Content = "Updating..."
		}), function()
			local v977 = t65.current()
			local v978 = math.max(0, t31.abilityReady - os.clock())

			return "Equipped Ability: " .. (v977 or "None (equip an ability mutation)") .. "\nReady: " .. (v978 > 0 and string.format("%.1f", v978) .. "s" or "Yes")
		end, 0.5)
		v889(p283, "AutoAbility", "Auto Use Ability", 0.25, t65.step)
	end)
	v885("Combat", "Survival", function(p284)
		v926(p284, "AutoFlee", "Auto Heal When Low HP", "autoFlee")
		p284:AddSlider("FleeAt", {
			Text = "Retreat Below HP %",
			Min = 5,
			Max = 90,
			Default = 30,
			Rounding = 0,
			Callback = v902("fleeAt")
		})

		do
			p284:AddSlider("FleeResume", {
				Text = "Return At HP %",
				Min = 20,
				Max = 100,
				Default = 90,
				Rounding = 0,
				Callback = v902("fleeResume")
			})
			v889(p284, "AutoRespawn", "Auto Respawn", 0.5, function()
				if LocalPlayer:GetAttribute("Dead") == true then
					local RespawnAt = t40.n("RespawnAt")

					if RespawnAt <= 0 or RespawnAt <= t40.now() then
						t38.fire("Respawn")
						task.wait(1.5)
					end
				end
			end)

			return
		end
	end)

	local function v980(p285)
		v893(p285:AddParagraph({
			Title = "Evolve",
			Content = "Updating..."
		}), function()
			local v981 = t56.topStage()
			local v982 = t40.stage()
			local v983 = t40.species()
			local v984 = t40.species(math.min(v982 + 1, v981))
			local Need = t40.n("Need")
			local v986 = t56.barFull()
			local s5

			if v981 <= v982 then
				s5 = "Top species reached, rebirth to go further"
			else
				s5 = (v984 and v984.name or "?") .. " (stage " .. v900(v982 + 1) .. ")"
			end

			return "Current: " .. (v983 and v983.name or "?") .. " (stage " .. v900(v982) .. " / " .. v900(v981) .. ")" .. "\nNext: " .. s5 .. "\nBar: " .. (v986 and "Full" or v393(math.max(0, Need - t40.n("Power"))) .. " power to go")
		end, 0.5)
		v889(p285, "AutoEvolve", "Auto Evolve", 0.4, t56.evolve)
		p285:AddButton({
			Text = "Evolve Now",
			Func = function()
				task.spawn(function()
					local v988 = t40.stage()

					if t56.topStage() <= v988 then
						v383("Evolution", "You're at the top species, rebirth instead.")

						return
					end

					local v989, v990 = t38.ok(t38.invoke("Evolve"))

					if v989 then
						local stats = t31.stats

						stats.evolves += 1
					end

					local v992 = v383
					local s6 = "Evolution"
					local v994 = v989 and "Evolved!"

					if not v994 then
						v994 = tostring(v990 or "Fill your power bar first.")
					end

					v992(s6, v994)
				end)
			end
		})
	end

	v885("Evolution", "Evolve", v980)
	v885("Evolution", "Rebirth", function(p286)
		v893(p286:AddParagraph({
			Title = "Rebirth",
			Content = "Updating..."
		}), function()
			local v995 = math.max(0, math.floor(t40.n("Rebirths")))
			local v996 = t56.topStage()
			local v997 = t40.species(v996)
			local v998 = v916 and v916.RebirthDna and tonumber(v371(v916.RebirthDna, v995 + 1))
			local v999 = t40.stage() >= v996 and t56.barFull()
			local v1000

			if not v999 then
				if v996 <= t40.stage() then
					v1000 = "Fill the " .. (v997 and v997.name or "top") .. " power bar"
				else
					v1000 = "Reach " .. (v997 and v997.name or "stage " .. v900(v996)) .. " (stage " .. v900(v996) .. ") and fill its bar"
				end
			else
				v1000 = "Ready now"
			end

			return "Rebirths: " .. v900(v995) .. "  |  Power Bonus: x" .. string.format("%.2f", t42.rebirthMult(v995)) .. " -> x" .. string.format("%.2f", t42.rebirthMult(v995 + 1)) .. "\nNext Reward: " .. (v998 and v393(v998) .. " DNA" or "?") .. "\nRequirement: " .. v1000 .. "\nKeeps: DNA, mutations, pets, passes"
		end, 0.5)
		v889(p286, "AutoRebirth", "Auto Rebirth", 1, t56.rebirth)
		p286:AddButton({
			Text = "Rebirth Now",
			Func = function()
				task.spawn(function()
					local v1001, v1002 = t38.ok(t38.invoke("Rebirth"))

					if v1001 then
						local stats = t31.stats

						stats.rebirths += 1
					end

					local v1004 = v383
					local s7 = "Rebirth"
					local v1006 = v1001 and "Rebirthed!"

					if not v1006 then
						v1006 = tostring(v1002 or "Reach the top species and fill its bar first.")
					end

					v1004(s7, v1006)
				end)

				return
			end
		})
	end)
	v885("Mutations", "Rolling", function(p287)
		v893(p287:AddParagraph({
			Title = "Rolls",
			Content = "Updating..."
		}), function()
			local v1007 = math.floor(t40.n("RollTokens"))
			local v1008 = math.max(0, math.floor(t40.n("DNA")) - (t32.rollReserve or 0))

			return "Roll Tokens: " .. v900(v1007) .. "  |  DNA Rolls: " .. v900(math.floor(v1008 / t56.rollCost())) .. "\nCost Per Roll: " .. v900(t56.rollCost()) .. " DNA  |  Luck: x" .. tostring(LocalPlayer:GetAttribute("LuckMult") or 1)
		end, 1)
		v889(p287, "AutoRoll", "Auto Roll Mutations", 1.5, t56.roll)
		p287:AddDropdown("RollAmount", {
			Text = "Roll Amount",
			Values = {
				"1 Roll",
				"5 Rolls"
			},
			Callback = v902("rollAmount")
		})
		p287:AddSlider("RollReserve", {
			Text = "Keep DNA For Rolls",
			Min = 0,
			Max = 50000,
			Default = 0,
			Rounding = 0,
			Callback = v902("rollReserve")
		})
		p287:AddButton({
			Text = "Roll Once Now",
			Func = function()
				task.spawn(function()
					local v1009, v1010 = t38.ok(t38.invoke("RollMutation", 1))

					if v1009 then
						local stats = t31.stats

						stats.rolls += 1
					end

					local v1012 = v383
					local s8 = "Mutations"
					local v1014 = v1009 and "Rolled a mutation."

					if not v1014 then
						v1014 = tostring(v1010 or "Not enough DNA or roll tokens.")
					end

					v1012(s8, v1014)
				end)
			end
		})
	end)
	v885("Mutations", "Equipping", function(p288)
		v893(p288:AddParagraph({
			Title = "Mutations",
			Content = "Updating..."
		}), function()
			local v1015 = t56.ownedMutations()
			local t84 = {}

			for _, v in pairs(t40.json("Equipped")) do
				if type(v) == "string" and v ~= "" then
					local MutationByKey = v916 and v916.MutationByKey and v916.MutationByKey[v]

					table.insert(t84, MutationByKey and MutationByKey.name or v)
				end
			end

			local v1020 = v1015[1]
			local MutationByKey = v1020 and v916 and v916.MutationByKey and v916.MutationByKey[v1020.key]
			local v1022 = v900(#v1015)
			local v1023 = v900(math.max(1, t40.n("Slots")))
			local v1024 = #t84 > 0 and table.concat(t84, ", ") or "None"

			return "Owned: " .. v1022 .. "  |  Slots: " .. v1023 .. "\nEquipped: " .. v1024 .. "\nBest Owned: " .. (MutationByKey and MutationByKey.name .. " [" .. tostring(MutationByKey.rarity) .. "]" or "None")
		end, 1)
		v889(p288, "AutoEquipMuts", "Auto Equip Best Mutations", 3, t56.equipBestMutations)
		p288:AddButton({
			Text = "Equip Best Mutations Now",
			Func = function()
				task.spawn(function()
					local n11 = 0

					for i = 1, 8 do
						if not t56.equipBestMutations() then
							break
						end

						n11 += 1
						task.wait(0.4)
					end

					v383("Mutations", n11 > 0 and "Equipped " .. n11 .. " better mutations." or "Your best mutations are already equipped.")
				end)
			end
		})
	end)
	v885("Pets", "Hatching", function(p289)
		local v1027 = t56.eggs()

		p289:AddDropdown("HatchEgg", {
			Text = "Egg",
			Values = v911(v1027),
			Callback = v902("hatchEgg")
		})
		v889(p289, "AutoHatch", "Auto Hatch Eggs", 1.5, t56.hatch)
		p289:AddSlider("HatchReserve", {
			Text = "Keep DNA For Hatching",
			Min = 0,
			Max = 50000,
			Default = 0,
			Rounding = 0,
			Callback = v902("hatchReserve")
		})
		p289:AddButton({
			Text = "Hatch Once Now",
			Func = function()
				task.spawn(function()
					if not t32.hatchEgg then
						v383("Pets", "Pick an egg first.")

						return
					end

					v383("Pets", t56.hatch() and "Egg hatched!" or "Not enough DNA for that egg.")
				end)
			end
		})
	end)
	v885("Pets", "Managing", function(p290)
		v893(p290:AddParagraph({
			Title = "Pets",
			Content = "Updating..."
		}), function()
			local n12 = 0
			local n13 = 0

			for _, v in pairs(t40.json("PetsOwned")) do
				n13 += 1
				n12 += tonumber(v) or 0
			end

			local n14 = 0

			for _ in pairs(t40.json("PetsEquipped")) do
				n14 += 1
			end

			return "Pets Owned: " .. v900(n12) .. "  |  Types: " .. v900(n13) .. "  |  Equipped: " .. v900(n14)
		end, 1)
		v889(p290, "AutoEquipPets", "Auto Equip Best Pets", 20, t56.equipBestPets)
		v889(p290, "AutoFusePets", "Auto Fuse Pets", 10, t56.fusePets)
		p290:AddButton({
			Text = "Equip Best Pets Now",
			Func = function()
				task.spawn(function()
					v383("Pets", t56.equipBestPets() and "Best pets equipped." or "Your best pets are already equipped.")
				end)
			end
		})
		p290:AddButton({
			Text = "Fuse Pets Now",
			Func = function()
				task.spawn(function()
					v383("Pets", t56.fusePets() and "Pets fused." or "No pets ready to fuse.")
				end)
			end
		})
	end)
	v885("Shop", "Mole Shop", function(p291)
		local v1034 = t56.moleItems()

		p291:AddDropdown("MoleItems", {
			Text = "Mole Shop Items",
			Values = v911(v1034),
			Multi = true,
			Callback = v902("moleItems")
		})
		v889(p291, "AutoMole", "Auto Buy Mole Shop Items", 5, function()
			if next(t32.moleItems or {}) then
				t56.moleBuy(t32.moleItems)
			end
		end)
		p291:AddButton({
			Text = "Buy Selected Items Now",
			Func = function()
				task.spawn(function()
					if next(t32.moleItems or {}) == nil then
						v383("Shop", "Pick the items to buy first.")

						return
					end

					v383("Shop", t56.moleBuy(t32.moleItems) and "Bought your items." or "Not enough worms right now.")
				end)
			end
		})
		p291:AddButton({
			Text = "Teleport To Mole Shop",
			Func = function()
				local Game = workspace:FindFirstChild("Game")
				local MoleShop = Game and Game:FindFirstChild("MoleShop")

				if MoleShop then
					t41.to(MoleShop:GetPivot().Position + MoleShop:GetPivot().LookVector * 10)
				end
			end
		})
	end)
	v885("Rewards", "Auto Claim", function(p292)
		v889(p292, "AutoDaily", "Auto Claim Daily Reward", 60, t67.daily)
		v889(p292, "AutoPlaytime", "Auto Claim Playtime Rewards", 30, t67.playtime)
		v889(p292, "AutoQuests", "Auto Claim Quests", 20, t67.quests)
		v889(p292, "AutoRecords", "Auto Claim Records", 30, t67.records)
		v889(p292, "AutoKills", "Auto Claim Kill Rewards", 30, t67.kills)
		v889(p292, "AutoPass", "Auto Claim Battle Pass", 30, t67.pass)
	end)
	v885("Rewards", "Instant", function(p293)
		p293:AddButton({
			Text = "Redeem All Codes",
			Func = function()
				task.spawn(function()
					local v1037 = t67.codes()
					local v1038 = v383
					local s9 = "Rewards"
					local v1040 = v1037 > 0

					v1038(s9, v1040 and "Redeemed " .. v1037 .. " codes." or "All codes already redeemed.")
				end)
			end
		})
		p293:AddButton({
			Text = "Claim Group Reward",
			Func = function()
				task.spawn(function()
					v383("Rewards", t67.community() and "Group reward claimed." or "Join the group first, or it's already claimed.")
				end)
			end
		})
		p293:AddButton({
			Text = "Claim Everything Now",
			Func = function()
				task.spawn(function()
					local claims = t31.stats.claims

					t67.all()
					v383("Rewards", "Claimed " .. v900(t31.stats.claims - claims) .. " rewards.")
				end)
			end
		})
	end)
	v885("Player", "Movement", function(p294)
		local n15 = 1053045120
		local n16
		local n17

		v889(p294, "WalkOn", "Walk Speed", 0, function()
			n16 = 457058177
			n17 = 1048378315

			local v1045 = v388()

			if v1045 then
				v1045.WalkSpeed = t32.walkSpeed
				t31.walkSet = true
			end
		end, function(p295)
			local v1046 = v388()

			if not p295 and v1046 and t31.walkSet then
				v1046.WalkSpeed = 16
				t31.walkSet = false
			end
		end)
		p294:AddSlider("WalkSpeed", {
			Text = "Walk Speed Value",
			Min = 16,
			Max = 250,
			Default = 16,
			Callback = v902("walkSpeed")
		})

		local n18

		v889(p294, "JumpOn", "Jump Power", 0.2, function()
			local v1048 = v388()

			if v1048 then
				v1048.UseJumpPower = true
				v1048.JumpPower = t32.jumpPower
				t31.jumpSet = true
			end
		end, function(p296)
			n18 = 603585937

			local v1049 = v388()

			if not p296 and v1049 and t31.jumpSet then
				v1049.JumpPower = 50
				t31.jumpSet = false
			end
		end)
		p294:AddSlider("JumpPower", {
			Text = "Jump Power Value",
			Min = 50,
			Max = 250,
			Default = 50,
			Callback = v902("jumpPower")
		})

		local t85 = {
			Text = "Infinite Jump",
			Callback = v902("infJump")
		}

		n15(n16, n17, n18)
		v889(p294, "Fly", "Fly", 0, t75.step, function(p297)
			if not p297 then
				t75.stop()
			end
		end)
		p294:AddSlider("FlySpeed", {
			Text = "Fly Speed",
			Min = 20,
			Max = 250,
			Default = 60,
			Callback = v902("flySpeed")
		})
		v889(p294, "Noclip", "Noclip", 0, function()
			local v1051 = v384()
			local descendants = v1051 and v1051:GetDescendants() or {}

			for _, descendant in ipairs(descendants) do
				if descendant:IsA("BasePart") and descendant.CanCollide then
					t31.noclipParts[descendant] = true
					descendant.CanCollide = false
				end
			end
		end, function(p298)
			if not p298 then
				for k in pairs(t31.noclipParts) do
					if k.Parent then
						k.CanCollide = true
					end
				end

				table.clear(t31.noclipParts)
			end
		end)
	end)
	v885("Player", "Protection", function(p299)
		p299:AddToggle("AntiAfk", {
			Text = "Anti AFK",
			Callback = v902("antiAfk")
		})
		p299:AddToggle("AutoReconnect", {
			Text = "Auto Reconnect On Kick",
			Callback = v902("autoReconnect")
		})
	end)
	v885("Teleport", "Zones", function(p300)
		p300:AddDropdown("ZonePick", {
			Text = "Zone",
			Values = t81,
			Callback = v902("zonePick")
		})
		p300:AddButton({
			Text = "Teleport To Zone",
			Func = function()
				local zonePick = t32.zonePick and v934(t32.zonePick)

				if zonePick then
					t41.to(zonePick)
				else
					v383("Teleport", "Pick a zone first.")
				end
			end
		})
		p300:AddButton({
			Text = "Teleport To Best Unlocked Zone",
			Func = function()
				local v1057 = t40.bestZone()
				local v1058 = v1057 and t40.zonePoint(v1057.id)

				if v1058 then
					t41.to(v1058)
				end
			end
		})
	end)
	v885("Teleport", "Places", function(p301)
		p301:AddButton({
			Text = "Teleport To Nest (Safe Zone)",
			Func = function()
				t41.to(t40.safePoint() - Vector3.new(0, 2, 0))
			end
		})
		p301:AddButton({
			Text = "Teleport To Dungeon Portal",
			Func = function()
				local Game = workspace:FindFirstChild("Game")
				local DungeonPortal = Game and Game:FindFirstChild("DungeonPortal")

				if DungeonPortal then
					local pivot = DungeonPortal:GetPivot()

					t41.to(pivot.Position + pivot.LookVector * 12)
				end
			end
		})
		p301:AddButton({
			Text = "Teleport To Nearest Golden Bug",
			Func = function()
				local v1062

				for _, v in ipairs(t42.list({
					["Golden Bugs"] = true
				})) do
					if not v1062 or v.dist < v1062.dist then
						v1062 = v
					end
				end

				if v1062 then
					t41.to(v1062.pos - Vector3.new(0, t40.bodyRadius(v1062.len), 0) + Vector3.new(t40.bodyRadius(v1062.len) + 3, 0, 0), v1062.pos)
				else
					v383("Teleport", "No golden bugs on the map right now.")
				end
			end
		})
		p301:AddButton({
			Text = "Teleport To Nearest Lost Egg",
			Func = function()
				local v1065 = t51.lostEggList()[1]

				if v1065 then
					t41.to(v1065.part.Position)
				else
					v383("Teleport", "You've found every lost egg.")
				end
			end
		})
	end)
	v885("Teleport", "Players", function(p302)
		local PlayerPick = p302:AddDropdown("PlayerPick", {
			Text = "Player",
			Values = v904(),
			Callback = v902("playerPick")
		})

		p302:AddButton({
			Text = "Refresh Players",
			Func = function()
				pcall(function()
					PlayerPick:SetValues(v904())
				end)
			end
		})
		p302:AddButton({
			Text = "Teleport To Player",
			Func = function()
				local playerPick = t32.playerPick and v908(t32.playerPick)
				local v1068 = playerPick and v385(playerPick.Character)

				if v1068 then
					t41.to(v1068.Position - v1068.CFrame.LookVector * 6)
				else
					v383("Teleport", "Pick a player first.")
				end
			end
		})
	end)
	v885("Visuals", "ESP", function(p303)
		v889(p303, "AntEsp", "Creature ESP", 0.3, t78.creatures, function(p304)
			if not p304 then
				t76.clear("ants")
			end
		end)
		p303:AddDropdown("EspTargets", {
			Text = "ESP Targets",
			Values = t42.KINDS,
			Multi = true,
			Callback = v902("espTargets")
		})
		v889(p303, "EggEsp", "Lost Egg ESP", 1, t78.lostEggs, function(p305)
			if not p305 then
				t76.clear("eggs")
			end
		end)
		v889(p303, "PowerEsp", "Power-Up ESP", 0.5, t78.powerUps, function(p306)
			if not p306 then
				t76.clear("power")
			end
		end)
		v889(p303, "WormEsp", "Worm ESP", 0.5, t78.worms, function(p307)
			if not p307 then
				t76.clear("worms")
			end
		end)
	end)
	v885("Visuals", "World", function(p308)
		v889(p308, "FullBright", "Full Bright", 1, function()
			v836(true)
		end, function(p309)
			if not p309 then
				v836(false)
			end
		end)
		p308:AddToggle("NoEffects", {
			Text = "Remove Particles",
			Callback = v845
		})
	end)
	v885("Visuals", "Alerts", function(p310)
		p310:AddToggle("RareAlerts", {
			Text = "Alert On Golden Bug And Boss Spawns",
			Callback = function(p311)
				t32.rareAlerts = p311

				if p311 then
					for _, v in ipairs(t42.models()) do
						t66.seen[v] = true
					end
				end
			end
		})
		p310:AddToggle("GoldenAlerts", {
			Text = "Alert When Golden Hour Starts",
			Callback = function(p312)
				t32.goldenAlerts = p312
				t66.ghOn = t66.goldenHour()
			end
		})
	end)
	v885("Performance", "Performance", function(p313)
		p313:AddToggle("FpsCapOn", {
			Text = "FPS Cap",
			Callback = function(p314)
				t32.fpsCapOn = p314

				if not v863(p314 and (t32.fps or 240) or 0) and p314 then
					v383("Performance", "Your executor does not support FPS cap.")
				end
			end
		})
		p313:AddSlider("FpsValue", {
			Text = "Max FPS",
			Min = 15,
			Max = 360,
			Default = 240,
			Callback = function(p315)
				t32.fps = p315

				if t32.fpsCapOn then
					v863(p315)
				end
			end
		})
		p313:AddToggle("NoRender", {
			Text = "No Rendering",
			Callback = function(p316)
				pcall(function()
					RunService:Set3dRenderingEnabled(not p316)
				end)
			end
		})
	end)
	v885("Server", "Server", function(p317)
		p317:AddButton({
			Text = "Rejoin",
			Func = v862
		})
		p317:AddButton({
			Text = "Server Hop",
			Func = function()
				task.spawn(function()
					if not v856(false) then
						v383("Server", "No other server found.")
					end
				end)
			end
		})
		p317:AddButton({
			Text = "Join Smallest Server",
			Func = function()
				task.spawn(function()
					if not v856(true) then
						v383("Server", "No other server found.")
					end
				end)
			end
		})
	end)
	v885("Server", "Utility", function(p318)
		p318:AddButton({
			Text = "Copy Job Id",
			Func = function()
				if type(setclipboard) == "function" then
					pcall(setclipboard, game.JobId)
					v383("Server", "Job Id copied.")
				end
			end
		})
	end)
end

v378("Events", 1, t66.watch)
v376(UserInputService.JumpRequest, function()
	if t32.infJump then
		local v1071 = v388()

		if v1071 then
			v1071:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end
end)
v376(LocalPlayer.Idled, function()
	if t32.antiAfk then
		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)
	end
end)
v376(GuiService.ErrorMessageChanged, function()
	if t32.autoReconnect then
		task.delay(4, v862)
	end
end)
v376(LocalPlayer.CharacterAdded, function()
	t31.job = nil
	t31.huntTarget = nil
	t31.fleeing = false
end)
table.insert(NX.unloadHooks, v879)
v355:CreateWindow({
	OnUnlocked = v915
})