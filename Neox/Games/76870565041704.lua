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

	if type(_G_.NEOX_USMP_Unload) == "function" then
		pcall(_G_.NEOX_USMP_Unload)
	end

	local t1 = {
		TITLE = "NEOX HUB - Unstable SMP FFA",
		LOGO = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
		DIR = "NEOX HUB/Unstable SMP FFA",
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
			"Kill Aura",
			"swords",
			"Combat"
		},
		{
			"Aim",
			"crosshair",
			"Combat"
		},
		{
			"Reach",
			"maximize",
			"Combat"
		},
		{
			"Weapons",
			"sword",
			"Combat"
		},
		{
			"Mace",
			"hammer",
			"Combat"
		},
		{
			"Spear",
			"zap",
			"Combat"
		},
		{
			"Ranged",
			"target",
			"Combat"
		},
		{
			"Combo",
			"repeat",
			"Combat"
		},
		{
			"Traps",
			"grid-3x3",
			"Combat"
		},
		{
			"Knockback",
			"shield",
			"Movement"
		},
		{
			"Player",
			"footprints",
			"Movement"
		},
		{
			"Elytra",
			"plane",
			"Movement"
		},
		{
			"Auto Chase",
			"route",
			"Movement"
		},
		{
			"Clutch",
			"droplets",
			"Movement"
		},
		{
			"Healing",
			"heart",
			"Items"
		},
		{
			"Buffs",
			"flask-conical",
			"Items"
		},
		{
			"Inventory",
			"backpack",
			"Items"
		},
		{
			"ESP",
			"scan-eye",
			"Visuals"
		},
		{
			"Camera",
			"camera",
			"Visuals"
		},
		{
			"Skins",
			"palette",
			"Visuals"
		},
		{
			"World",
			"sun",
			"Visuals"
		},
		{
			"Misc",
			"layout-grid",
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
		TriggerBot = true,
		AimAssist = true,
		AimLock = true,
		AutoChase = true,
		AutoWeb = true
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
		["Kill Aura"] = {
			{
				"Status",
				"activity",
				true
			},
			{
				"Kill Aura",
				"swords",
				true
			},
			{
				"Targets",
				"users",
				true
			}
		},
		Aim = { {
			"Aim",
			"crosshair",
			true
		} },
		Reach = { {
			"Reach & Hitbox",
			"maximize",
			true
		} },
		Weapons = {
			{
				"Weapon Swap",
				"sword",
				true
			},
			{
				"Shields",
				"shield",
				true
			}
		},
		Mace = { {
			"Mace",
			"hammer",
			true
		} },
		Spear = { {
			"Spear",
			"zap",
			true
		} },
		Ranged = { {
			"Bow",
			"target",
			true
		} },
		Combo = { {
			"Combo",
			"repeat",
			true
		} },
		Traps = { {
			"Cobwebs",
			"grid-3x3",
			true
		} },
		Knockback = { {
			"Knockback",
			"shield",
			true
		} },
		Player = { {
			"Movement",
			"footprints",
			true
		} },
		Elytra = { {
			"Elytra",
			"plane",
			true
		} },
		["Auto Chase"] = { {
			"Auto Chase",
			"route",
			true
		} },
		Clutch = {
			{
				"Water Clutch",
				"droplets",
				true
			},
			{
				"Escape",
				"log-out",
				true
			}
		},
		Healing = { {
			"Healing",
			"heart",
			true
		} },
		Buffs = { {
			"Potion Buffs",
			"flask-conical",
			true
		} },
		Inventory = { {
			"Inventory",
			"backpack",
			true
		} },
		ESP = {
			{
				"ESP",
				"scan-eye",
				true
			},
			{
				"Target HUD",
				"user",
				true
			}
		},
		Camera = { {
			"Camera",
			"camera",
			true
		} },
		Skins = { {
			"Weapon Skins",
			"palette",
			true
		} },
		World = { {
			"World",
			"sun",
			true
		} },
		Misc = { {
			"Utility",
			"wrench",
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

	local function v41(p4)
		if p4.obj then
			return p4.obj
		end

		local Misc = t1.tabs[p4.tabName] or t1.tabs.Misc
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
				return Misc:Section({
					Title = p4.header,
					Icon = p5,
					Box = true,
					BoxBorder = true,
					Opened = v43.opened,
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

		local icon = v43.icon and v44(v43.icon) or v44(nil)

		if icon then
			pcall(function()
				icon.ElementFrame.LayoutOrder = v43.order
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
			p8 = "Misc"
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

		if content == "" or not t1.alerts and not p13 then
			return
		end

		pcall(function()
			local v59 = v21
			local Notify = v21.Notify
			local t9 = {
				Title = tostring(p10 or "NEOX HUB"),
				Content = content,
				Duration = tonumber(p12) or 4,
				Icon = "bell"
			}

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
		elseif Type == "Dropdown" then
			if p27.Multi then
				local v85 = v62(p28)

				p27.building = true
				pcall(function()
					p27.element:Select(v66(v85, p27.Values))
				end)
				p27.building = false
				v73(p27, v85)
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
				v73(p27, p28)
			end
		else
			local v86 = tostring(p28 or "")

			p27.building = true
			pcall(function()
				p27.element:Set(v86)
			end)
			p27.building = false
			v73(p27, v86)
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
				p29.element:Select(v66(p29.Value or {}, p29.Values))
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

			local v90 = table.find(t1.order, p39.Idx)

			if v90 then
				table.remove(t1.order, v90)
			end
		end

		if p39.picker then
			local v91 = table.find(t1.pickers, p39.picker)

			if v91 then
				table.remove(t1.pickers, v91)
			end

			p39.picker = nil
		end
	end

	local function v92(p40, p41, p42, p43, p44)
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

	local function addToggle(p45, p46, p47)
		local v97 = p47 or {}
		local obj = setmetatable({
			Value = false,
			Callback = v97.Callback,
			building = true,
			title = title(v97.Text),
			Initialized = true
		}, t12)

		v92(obj, "Toggle", p46, false, v97.NoSave)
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

	t13.AddToggle = addToggle
	t13.AddCheckbox = t13.AddToggle
	t13.AddSlider = function(p49, p50, p51)
		local v100 = p51 or {}
		local v101 = tonumber(v100.Min) or 0
		local v102 = tonumber(v100.Max) or 100
		local v103 = math.clamp(tonumber(v100.Default) or v101, v101, v102)
		local v104 = tonumber(v100.Rounding) or 0
		local v105 = v104 > 0 and 10 ^ (-v104) or 1
		local obj = setmetatable({
			Value = v103,
			Min = v101,
			Max = v102,
			Callback = v100.Callback,
			building = true,
			title = title(v100.Text)
		}, t12)

		v92(obj, "Slider", p50, v103, v100.NoSave)
		obj.element = p49.tab:Slider({
			Title = obj.title,
			Step = v105,
			Value = {
				Min = v101,
				Max = v102,
				Default = v103
			},
			Callback = function(p52)
				local v107 = tonumber(p52) or v103
				local v108

				if v104 > 0 then
					local v109 = 10 ^ v104

					v108 = math.floor(v107 * v109 + 0.5) / v109
				else
					v108 = math.floor(v107 + 0.5)
				end

				v73(obj, v108)
			end
		})
		obj.building = false
		obj.box = p49.tab
		p49.tab.count = (p49.tab.count or 0) + 1

		return obj
	end
	t13.AddDropdown = function(p53, p54, p55)
		local v110 = p55 or {}
		local Values = type(v110.Values) == "table" and v110.Values or {}
		local v112 = v110.Multi == true
		local v113 = v112 and {} or nil
		local obj = setmetatable({
			Value = v113,
			Values = Values,
			Multi = v112,
			Callback = v110.Callback,
			building = true,
			title = title(v110.Text)
		}, t12)

		v92(obj, "Dropdown", p54, v112 and v66(v113, Values) or v113, v110.NoSave)
		obj.element = p53.tab:Dropdown({
			Title = obj.title,
			Values = Values,
			Value = v112 and v66(v113, Values) or v113,
			Multi = v112,
			AllowNone = v112 or nil,
			SearchBarEnabled = v110.Searchable == true or #Values > 10 or nil,
			Callback = function(p56)
				if v112 then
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
		local v115 = p59 or {}
		local v116 = tostring(v115.Default or "")
		local obj = setmetatable({
			Value = v116,
			Callback = v115.Callback,
			building = true,
			title = title(v115.Text)
		}, t12)

		v92(obj, "Input", p58, v116, v115.NoSave)

		local tab = p57.tab
		local v119 = tab
		local Input = tab.Input

		obj.element = Input(v119, {
			Title = obj.title,
			Value = v116,
			Placeholder = v115.Placeholder or v115.Numeric and "Number" or "",
			Callback = function(p60)
				local v121 = tostring(p60 or "")

				if v115.Numeric and not (v121 == "" or tonumber(v121)) then
					return
				end

				v73(obj, v121)
			end
		})
		obj.building = false
		obj.box = p57.tab
		p57.tab.count = (p57.tab.count or 0) + 1

		return obj
	end

	local function v122(p61, p62)
		local v123 = p62 or {}
		local tab = p61.tab

		tab.count = (p61.tab.count or 0) + 1

		local v125 = title(v123.Text)
		local Func = v123.Func or v123.Callback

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
					return v122(p61, p64)
				end
			}
		})
	end

	t13.AddButton = function(p65, p66)
		return v122(p65, p66)
	end
	t13.AddParagraph = function(p67, p68)
		local v129 = p68 or {}
		local u130
		local Content = v129.Content or v129.Desc
		local u132 = tostring(Content or "")

		p67.tab.count = (p67.tab.count or 0) + 1
		pcall(function()
			u130 = p67.tab:Paragraph({
				Title = tostring(v129.Title or ""),
				Desc = u132
			})
		end)

		local function v133(p69)
			local v134 = tostring(p69)

			if u130 then
				if v134 ~= u132 then
					u132 = v134
					pcall(function()
						u130:SetDesc(v134)
					end)

					return
				end
			end
		end

		return {
			SetText = function(p70, p71)
				v133(p71)
			end,
			SetDesc = function(p72, p73)
				v133(p73)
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

	local function v135(p78)
		local v136 = t3[tostring(p78)]

		if v136 then
			return v136[1], v136[2]
		end

		return "Misc", title(p78)
	end

	t1.card = function(p79, p80)
		return setmetatable({
			tab = t1.section(p79, p80)
		}, t13)
	end

	local t14 = {}

	t14.__index = t14
	t14.AddLeftGroupbox = function(p81, p82)
		local v138, v139 = v135(p82)

		return t1.card(v138, v139)
	end
	t14.AddRightGroupbox = t14.AddLeftGroupbox

	local t15 = {}

	t15.__index = t15

	local function addTabSection()
	end

	t15.AddTabSection = addTabSection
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

			local v146 = Api.HookMetamethod(proxy, "__index", function()
				return "hooked"
			end)
			local v147 = type(v146) == "function" and proxy.probe == "hooked" and v146(proxy, "probe") == "plain"

			return v147
		end,
		Connections = function()
			if not compat.Api.GetConnections then
				return false
			end

			local BindableEvent = Instance.new("BindableEvent")
			local n2 = 0

			local function v150()
				n2 += 1
			end

			local connection = BindableEvent.Event:Connect(v150)

			for _, v in ipairs(compat.Api.GetConnections(BindableEvent.Event)) do
				if v.Function == v150 then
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
			local v154 = t16[p84]

			if not v154 then
				return nil
			end

			local thread = coroutine.create(v154)
			local v156, v157 = coroutine.resume(thread)
			local v158 = v156 and coroutine.status(thread) == "dead" and v157 == true

			if coroutine.status(thread) == "suspended" then
				pcall(coroutine.close, thread)
			end

			rawset(p83, p84, v158)

			return v158
		end
	})
	compat.Has = function(p85)
		local v159 = type(p85) == "table"

		v159 = v159 and p85 or { p85 }

		for _, v in ipairs(v159) do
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

		local u162 = p88

		pcall(function()
			local v163 = compat.Api.NewCClosure(p88)

			if type(v163) == "function" then
				u162 = v163
			end
		end)

		local ok2, result2 = pcall(compat.Api.HookMetamethod, p86, p87, u162)

		if ok2 then
			if type(result2) == "function" then
				local function v166()
					compat.Api.HookMetamethod(p86, p87, result2)
				end

				table.insert(compat.Restores, v166)

				local function v167()
					local v168 = table.find(compat.Restores, v166)

					if v168 then
						table.remove(compat.Restores, v168)
						pcall(v166)

						return
					end
				end

				return result2, v167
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

	local function v170(p89)
		if type(p89) == "string" then
			return t8.Options[p89]
		end

		return p89
	end

	compat.NeedCap = function(p90, p91)
		local v171 = v170(p90)

		if type(v171) == "table" and v171.Hide and not compat.Has(p91) then
			v171:Hide()
		end
	end
	compat.Block = function(p92)
		local v172 = v170(p92)

		if type(v172) == "table" and v172.Hide then
			v172:Hide()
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

	local function onUnload(p96, p97)
		table.insert(t1.unloadHooks, 1, p97)
	end

	t8.OnUnload = onUnload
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
			u55:SetToggleKey(Enum.KeyCode.Q)
		end)
		pcall(function()
			v21:SetNotificationLower(true)
		end)

		local t17 = {}

		for _, v in ipairs(t2) do
			local v179 = v[3]
			local v180 = u55

			if v179 then
				if t17[v179] == nil then
					local ok2, result2 = pcall(function()
						return u55:Section({
							Title = v179,
							Opened = true
						})
					end)

					t17[v179] = ok2 and type(result2) == "table" and type(result2.Tab) == "function" and result2 or false
				end

				v180 = t17[v179] or u55
			end

			local ok2, result2 = pcall(function()
				return v180:Tab({
					Title = v[1],
					Icon = v[2]
				})
			end)

			if not ok2 or type(result2) ~= "table" then
				ok2, result2 = pcall(function()
					return v180:Tab({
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
				local u185 = false

				task.spawn(function()
					local ok2, result2 = pcall(p101.OnUnlocked)

					if not ok2 then
						warn("[NEOX HUB] " .. tostring(result2))
					end

					u185 = true
				end)

				local v188 = os.clock() + 3

				while not u185 and os.clock() < v188 do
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

	local function finish()
		local function v191(p102, p103)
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
				local v195 = ok2 and result2 or nil

				return v195
			end,
			dur = function(p105)
				local v196 = math.max(0, math.floor(p105))

				if v196 < 60 then
					return v196 .. "s"
				end

				if v196 < 3600 then
					return string.format("%dm %ds", v196 // 60, v196 % 60)
				end

				if v196 < 86400 then
					return string.format("%dh %dm", v196 // 3600, v196 % 3600 // 60)
				end

				return string.format("%dd %dh", v196 // 86400, v196 % 86400 // 3600)
			end,
			isPremium = function()
				local neoxKeyType = t19.genv("NEOX_KEY_TYPE")

				return neoxKeyType == "lifetime" or neoxKeyType == "1month"
			end
		}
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

			local v200 = math.floor(neoxKeyExpiry - os.time())

			if v200 <= 0 then
				return "Expired"
			end

			return t19.dur(v200)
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
				v191("Copied", p110)
			else
				v191("NEOX HUB", p111 or p109)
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
				local v203, v204 = identifyexecutor()

				if type(v203) == "string" and v203 ~= "" then
					t19.executor = type(v204) == "string" and v204 ~= "" and v203 .. " " .. v204 or v203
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
			local v213 = tostring(game.JobId)

			if #v213 > 18 then
				v213 = string.sub(v213, 1, 18) .. "..."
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
			local Game = field("Game", "Unstable SMP FFA [" .. tostring(game.PlaceId) .. "]", color32)
			local Server = field("Server", v213, color33)
			local Players2 = field("Players", #Players:GetPlayers() .. "/" .. tostring(Players.MaxPlayers), color33)
			local sessionTime = field("Session time", t19.dur(os.clock() - t19.start), color34)
			local keyType = field("Key Type", t19.keyType(), color32)
			local timeLeft = field("Time Left", t19.timeLeft(), color34)
			local expiresOn = field("Expires On", t19.expiresOn(), color33)
			local Usage = field("Usage", type(neoxKeyUsageCount) == "number" and tostring(neoxKeyUsageCount) or "-", color33)
			local Discord = field("Discord", type(neoxKeyDiscord) == "string" and neoxKeyDiscord ~= "" and neoxKeyDiscord or "Not Linked", color32)
			local v231 = field
			local s3 = "HWID"
			local v233 = type(neoxActiveHwid) == "string" and #neoxActiveHwid >= 4 and "****" .. string.sub(neoxActiveHwid, -4) or "Unknown"

			return User .. "\n" .. Executor .. "\n" .. Game .. "\n" .. Server .. "\n" .. Players2 .. "\n" .. sessionTime .. "\n" .. keyType .. "\n" .. timeLeft .. "\n" .. expiresOn .. "\n" .. Usage .. "\n" .. Discord .. "\n" .. v231(s3, v233, color33) .. "\n" .. field("Ping", s1, color3) .. "\n" .. field("FPS", tostring(t19.fps), color3) .. "\n" .. field("Account Age", s2, color33)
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

			local function v237(p115, p116, p117)
				if t20[p115] then
					return
				end

				t20[p115] = true
				v191(p116, p117 .. "\nCopy the link in Home > Copy Premium Link.")
			end

			while t1.alive do
				local neoxKeyExpiry = t19.genv("NEOX_KEY_EXPIRY")
				local v239 = type(neoxKeyExpiry) == "number" and math.floor(neoxKeyExpiry - os.time()) or nil

				if v239 and v239 > 0 then
					if v239 <= 900 then
						v237("15m", "Key Expiring Soon", "Your free key ends in about " .. math.max(1, math.floor(v239 / 60)) .. " minutes. Premium never stops your session.")
					elseif v239 <= 3600 then
						v237("60m", "Key Ends In 1 Hour", "Your free key has about 1 hour left. With Premium you never need a new key.")
					end
				end

				if os.clock() - now >= 1800 then
					v237("play", "Nice Session!", "You've been playing for 30+ minutes. Premium keeps it going all night with no key resets.")
				end

				task.wait(30)
			end
		end)

		local Settings = t1.card("Settings", "Appearance")
		local t21 = {}

		pcall(function()
			local t22 = {}
			local v243, v244, v245 = pairs(v21:GetThemes())
			local v246 = geniter(v243, v244, v245)

			while true do
				local v247 = table.pack(v246())

				if not v247[1] then
					break
				end

				local v248 = v247[2]
				local v249 = v247[3]

				while true do
					local Name = type(v248) == "string" and v248 or type(v249) == "string" and v249 or type(v249) == "table" and v249.Name or nil

					if type(Name) ~= "string" or t22[Name] then
						break
					end

					t22[Name] = true
					table.insert(t21, Name)

					local v251 = table.pack(v246())

					if v251[1] then
						v248 = v251[2]
						v249 = v251[3]

						continue
					end

					return
				end
			end
		end)
		table.sort(t21)

		local v252 = table.find(t21, "NEOX")

		if v252 then
			table.remove(t21, v252)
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
				local v254 = Enum.KeyCode[tostring(p121)]

				if v254 then
					pcall(function()
						u55:SetToggleKey(v254)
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
				local v258 = table.clone(t18)
				local default = type(picker.default) == "string" and picker.default ~= "" and picker.default or "None"

				if not table.find(v258, default) then
					table.insert(v258, 2, default)
				end

				picker.bound = default ~= "None" and default or nil
				Settings3:AddDropdown(picker.key, {
					Text = picker.text,
					Values = v258,
					Default = default,
					Callback = function(p123)
						picker.bound = p123 and p123 ~= "None" and p123 or nil
					end
				})
			end

			connect(UserInputService.InputBegan, function(p124, p125)
				if not p125 then
					if t1.alive then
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

			if p128.kind ~= "Dropdown" or not p128.obj.Multi then
				local kind = type(Value)

				if kind ~= "boolean" then
					if kind ~= "number" and kind ~= "string" then
						return nil
					end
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

			for _, v in ipairs(t1.order) do
				local v286 = t1.Registry[v]
				local v287 = not v286.nosave and v273(v286) or nil

				if v287 ~= nil then
					t26[v] = {
						kind = v286.kind,
						value = v287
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
				local v292 = t1.Registry[k]

				if v292 and not v292.nosave and type(v) == "table" and v.value ~= nil then
					table.insert(t28, {
						entry = v292,
						value = v.value
					})
				end
			end

			table.sort(t28, function(p130, p131)
				local v293 = t27[p130.entry.kind] or 6
				local v294 = t27[p131.entry.kind] or 6

				if v293 == v294 then
					return p130.entry.order < p131.entry.order
				end

				return v293 < v294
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
			local v300 = ok2 and result2 or nil

			return v300
		end
		t23.decode = function(p133)
			local ok2, result2 = pcall(function()
				return HttpService:JSONDecode(p133)
			end)
			local v303 = ok2 and result2 or nil

			return v303
		end
		t23.ago = function(p134)
			if not p134 then
				return "never"
			end

			local v304 = math.max(0, math.floor(os.clock() - p134))

			if v304 < 60 then
				return v304 .. "s ago"
			end

			if v304 < 3600 then
				return math.floor(v304 / 60) .. "m ago"
			end

			return math.floor(v304 / 3600) .. "h ago"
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
			local v309 = ok3 and t23.clean(result3) or ""

			return v309 ~= "" and v309 or nil
		end
		t23.status = function()
			if not t23.statusRef then
				return
			end

			local v311 = "Current: " .. (t23.current or "none loaded")
			local v312 = "Last saved: " .. t23.ago(t23.savedAt)
			local autoLoad = t23.autoName() or "off"
			local t29 = {
				v311,
				v312,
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

			local v314 = t23.list()

			pcall(function()
				t23.drop:Refresh(v314)
			end)

			if p135 then
				if table.find(v314, p135) then
					t23.selected = p135
					pcall(function()
						t23.drop:Select(p135)
					end)
				end
			end
		end
		t23.save = function(p136, p137)
			local v315 = t23.clean(p136)

			if v315 == "" then
				v191("Config", "Type a config name first.")

				return false
			end

			local v316 = t23.encode(t23.payload())

			if t23.canFiles and v316 and t23.ensureFolders() then
				if pcall(writefile, t23.path(v315), v316) then
					local now = os.clock()

					t23.current = v315
					t23.savedAt = now
					t23.savedText = v316

					if not p137 then
						v191("Config Saved", "Saved as \"" .. v315 .. "\".")
					end

					t23.refresh(v315)
					t23.status()

					return true
				end
			end

			v191("Save Failed", t23.canFiles and "Could not write the config file." or "Your executor does not support saving files.")

			return false
		end
		t23.load = function(p138, p139)
			local v318 = t23.clean(p138)
			local ok2, result2 = pcall(readfile, t23.path(v318))
			local v321 = ok2 and t23.decode(result2) or nil

			if type(v321) ~= "table" then
				if not p139 then
					v191("Load Failed", "Could not read \"" .. v318 .. "\".")
				end

				return false
			end

			local v322 = t23.apply(v321)

			t23.current = v318
			t23.savedText = t23.encode(t23.payload())

			if not p139 then
				v191("Config Loaded", "\"" .. v318 .. "\": applied " .. v322 .. " settings.")
			end

			t23.status()

			return true, v322
		end

		local function v323()
			if t23.selected then
				return true
			end

			v191("Config", "Pick a config in Select Config first.")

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
				local v325 = type(p140) == "table" and p140[1]
				local v326 = v325 or p140

				t23.selected = v326 and t23.clean(v326) or nil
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
				if v323() then
					t23.load(t23.selected)
				end
			end
		})
		Config:Button({
			Title = "Overwrite Selected",
			Callback = function()
				if v323() then
					t23.save(t23.selected)
				end
			end
		})
		Config:Button({
			Title = "Rename Selected",
			Callback = function()
				if not v323() then
					return
				end

				local selected = t23.selected
				local v329 = t23.clean(t23.typed)

				if v329 == "" or v329 == selected then
					v191("Config", "Type the new name in Config Name first.")

					return
				end

				local ok2, result2 = pcall(readfile, t23.path(selected))

				if ok2 then
					if type(result2) == "string" and pcall(writefile, t23.path(v329), result2) then
						if type(delfile) == "function" then
							pcall(delfile, t23.path(selected))
						end

						if t23.autoName() == selected then
							pcall(writefile, t23.AUTOLOAD, v329)
						end

						if t23.current == selected then
							t23.current = v329
						end

						v191("Config", "Renamed to \"" .. v329 .. "\".")
						t23.refresh(v329)
						t23.status()

						return
					end
				end

				v191("Rename Failed", "Could not rename that config.")
			end
		})
		Config:Button({
			Title = "Delete Selected",
			Callback = function()
				if not v323() then
					return
				end

				local selected = t23.selected
				local ok2, result2 = pcall(isfile, t23.path(selected))

				if not t23.canFiles or type(delfile) ~= "function" or not ok2 or not result2 then
					v191("Delete Failed", "Could not delete that config.")

					return
				end

				pcall(delfile, t23.path(selected))

				if t23.autoName() == selected then
					pcall(delfile, t23.AUTOLOAD)
				end

				if t23.current == selected then
					t23.current = nil
				end

				v191("Config", "Deleted \"" .. selected .. "\".")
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
						v191("Config", "Pick or save a config first, then turn this on.")

						return
					end

					t23.ensureFolders()
					pcall(writefile, t23.AUTOLOAD, selected)
					v191("Config", "\"" .. selected .. "\" will load when the script starts.")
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

				if t23.autoSave then
					if not t23.current then
						v191("Config", "Load or save a config first; auto save keeps that one up to date.")
					end
				end
			end
		})

		local Config3 = t1.section("Config", "Clipboard")

		Config3:Button({
			Title = "Export Settings To Clipboard",
			Callback = function()
				local v338 = t23.encode(t23.payload())
				local setclipboard_ = setclipboard or toclipboard

				if v338 then
					if type(setclipboard_) == "function" and pcall(setclipboard_, v338) then
						v191("Exported", "Settings copied to clipboard.")

						return
					end
				end

				v191("Export Failed", "Your executor does not support the clipboard.")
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
				local v340 = string.match(tostring(t23.importText or ""), "^%s*(.-)%s*$")

				if v340 == "" then
					v191("Import Failed", "Paste exported settings into the box first.")

					return
				end

				local v341 = t23.decode(v340)

				if type(v341) ~= "table" then
					v191("Import Failed", "That is not valid exported settings.")

					return
				end

				local v342 = t23.apply(v341)

				if v342 == 0 then
					v191("Import Failed", "Nothing in there matched this script.")

					return
				end

				v191("Imported", "Applied " .. v342 .. " settings. Save them as a config to keep them.")
			end
		})
		t1.section("Config", "Reset"):Button({
			Title = "Reset All Settings To Default",
			Callback = function()
				if os.clock() - t23.resetArmed > 4 then
					t23.resetArmed = os.clock()
					v191("Reset", "Tap again within 4 seconds to reset every setting to default.")

					return
				end

				t23.resetArmed = 0

				local t30 = {}

				for _, v in ipairs(t1.order) do
					local v346 = t1.Registry[v]

					if v346.default ~= nil and not v346.nosave then
						local default = v346.default

						if v346.kind == "Color" then
							local ok2, result2 = pcall(function()
								return default:ToHex()
							end)

							default = ok2 and result2 or nil
						end

						if default ~= nil then
							t30[v] = {
								kind = v346.kind,
								value = default
							}
						end
					end
				end

				local v350 = t23.apply(t30)

				t23.current = nil
				t23.status()
				v191("Reset", "Reset " .. v350 .. " settings to default.")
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
					local v351 = t23.encode(t23.payload())

					if v351 and v351 ~= t23.savedText then
						t23.save(t23.current, true)
					end
				end

				t23.status()
			end
		end)
		pcall(function()
			u55:SelectTab(1)
		end)
		v191(t1.TITLE, "Loaded Successfully! Press Q to hide or show the menu.")
		task.delay(1, function()
			if not t1.alive then
				return
			end

			local v352 = t23.autoName()

			if not v352 then
				return
			end

			local v353, v354 = t23.load(v352, true)

			if v353 then
				t23.refresh(v352)
				v191("Config Auto-Loaded", "\"" .. v352 .. "\": applied " .. tostring(v354) .. " settings.")
			end
		end)
	end

	t8.Finish = finish
	t1.unload = function()
		if not t1.alive then
			return
		end

		for _, v in ipairs(t1.order) do
			local v357 = t1.Registry[v]

			if v357.kind == "Toggle" and v357.obj.Value == true and v357.default ~= true then
				pcall(function()
					v357.obj:SetValue(false)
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

		if _G_.NEOX_USMP_Unload == t1.unload then
			_G_.NEOX_USMP_Unload = nil
		end
	end
	_G_.NEOX_USMP_Unload = t1.unload

	return t8
end

local v362 = v4()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualUser, Lighting, Workspace, UserInputService, HttpService, NX, LocalPlayer, n4, vector3, t31
local t32, t33, v377, v378, v379, v380, v381, v382, v383, t34
local v385

do
	local ReplicatedStorage = game:GetService("ReplicatedStorage")

	VirtualUser = game:GetService("VirtualUser")
	Lighting = game:GetService("Lighting")
	Workspace = game:GetService("Workspace")
	UserInputService = game:GetService("UserInputService")
	HttpService = game:GetService("HttpService")
	NX = v362.NX
	LocalPlayer = Players.LocalPlayer
	n4 = 1.5702963267948966
	vector3 = Vector3.new(0, -1, 0)
	t31 = {
		alive = true,
		antiAfk = false,
		hits = 0,
		target = nil,
		tinfo = nil,
		pressed = false,
		savedYaw = nil,
		savedPitch = nil,
		strafeDir = 1,
		strafeFlipAt = 0,
		dodgeDir = 1,
		dodgeFlipAt = 0,
		switchAt = 0,
		lastTarget = nil,
		friends = {},
		job = nil,
		lastJob = nil,
		lastJobAt = 0,
		swapBack = nil,
		wtapTick = nil,
		jumpTapTick = nil,
		airTop = nil,
		rocketAt = 0,
		pearlAt = 0,
		windAt = 0,
		webAt = 0,
		bowAt = 0,
		lungeAt = 0,
		healAt = 0,
		eatAt = 0,
		buffAt = 0,
		escapeAt = 0,
		totemAt = 0,
		waterAt = nil,
		chasing = nil,
		tvel = {},
		tlast = {},
		layout = {},
		wasAlive = false,
		invAt = 0,
		invVersion = 0,
		invWait = nil,
		startKills = nil,
		startAt = os.clock()
	}
	t32 = {
		killAura = false,
		auraRange = 3,
		auraSpam = false,
		auraCharge = 0.92,
		auraMobs = false,
		auraSilent = false,
		auraPriority = "Nearest",
		auraTurnSpeed = 100,
		auraFov = 360,
		switchTargets = false,
		ignoreFriends = false,
		triggerBot = false,
		aimAssist = false,
		aimLock = false,
		aimStrength = 35,
		aimFov = 60,
		aimPart = "Closest",
		reach = false,
		reachValue = 3.5,
		hitbox = false,
		hitboxValue = 0.3,
		autoWeapon = false,
		swapHit = false,
		swapWeapon = "Best Damage",
		shieldBreak = false,
		waitShields = false,
		maceSmash = false,
		maceSwap = false,
		maceCombo = false,
		autoSpear = false,
		spearRange = 4.4,
		spearLunge = false,
		bowAim = false,
		autoBow = false,
		autoCrossbow = false,
		bowRange = 40,
		criticals = false,
		wTap = false,
		hitAndRun = false,
		autoDodge = false,
		targetStrafe = false,
		autoWeb = false,
		webRange = 4,
		antiKb = false,
		kbPercent = 0,
		keepSprint = false,
		autoSprint = false,
		autoJump = false,
		noFall = false,
		noSlow = false,
		autoElytra = false,
		autoRockets = false,
		rocketSpeed = 1.2,
		autoChase = false,
		chaseRange = 40,
		autoJumpChase = false,
		chaseElytra = false,
		autoPearl = false,
		pearlMin = 20,
		waterClutch = false,
		clutchMin = 5,
		pickupWater = false,
		autoEscape = false,
		escapeHealth = 6,
		autoGapple = false,
		gappleHealth = 10,
		autoHealPotion = false,
		potionHealth = 8,
		autoEat = false,
		eatAt = 14,
		buffs = {},
		buffsCombat = false,
		autoTotem = false,
		autoRefill = false,
		stock = {},
		autoArmor = false,
		espPlayers = false,
		espBoxes = false,
		espTracers = false,
		espHealth = false,
		espDistance = false,
		espHeld = false,
		targetHud = false,
		fovOn = false,
		fovValue = 90,
		fovLock = false,
		noHurtTilt = false,
		noBobbing = false,
		showHitboxes = false,
		skinOn = false,
		skinSet = nil,
		fullBright = false
	}
	t33 = {}
	v377 = function(p145)
		t33[#t33 + 1] = p145

		return p145
	end
	v378 = function(p146, ...)
		local ok, result = pcall(p146, ...)

		if ok then
			return result
		end

		return nil
	end
	v379 = function(p147, p148)
		task.spawn(function()
			while t31.alive do
				pcall(p148)
				task.wait(p147)
			end
		end)
	end

	local t35 = {
		label = "#b8a6ff",
		good = "#64e6a0",
		warn = "#ffb35a",
		bad = "#ff7a7a",
		money = "#8cff3c",
		muted = "#8f86b0",
		info = "#7fb8ff"
	}

	local function v390(p149)
		return (string.gsub(tostring(p149), "[<>&]", {
			["<"] = "&lt;",
			[">"] = "&gt;",
			["&"] = "&amp;"
		}))
	end

	v380 = function(p150, p151)
		return string.format("<font color=\"%s\">%s</font>", t35[p151] or p151, v390(p150))
	end
	v381 = function(p152, p153, p154)
		return v380(p152, "label") .. "   " .. (p154 and v380(p153, p154) or v390(p153))
	end
	v382 = function(p155)
		local t36 = {}

		for _, v in ipairs(p155) do
			local ok, result = pcall(v)

			if ok and type(result) == "string" and result ~= "" then
				t36[#t36 + 1] = result
			end
		end

		return #t36 > 0 and table.concat(t36, "\n") or v380("Waiting for game data...", "muted")
	end
	v383 = function(p156)
		local v396 = math.max(0, math.floor(p156))

		if v396 < 3600 then
			return string.format("%02d:%02d", v396 // 60, v396 % 60)
		end

		return string.format("%d:%02d:%02d", v396 // 3600, v396 % 3600 // 60, v396 % 60)
	end
	t34 = {
		found = false,
		triedAt = 0
	}
	v385 = function()
		if t34.found then
			return true
		end

		if os.clock() - t34.triedAt < 3 then
			return false
		end

		t34.triedAt = os.clock()

		local function v397(p157)
			if rawget(p157, "beforeTick") and rawget(p157, "tickCount") ~= nil and rawget(p157, "yaw") ~= nil and rawget(p157, "eye") then
				t34.Controller = p157
			elseif rawget(p157, "setVirtual") and rawget(p157, "takeLook") and rawget(p157, "isDown") then
				t34.Input = p157
			elseif rawget(p157, "pick") and rawget(p157, "targets") and rawget(p157, "models") and rawget(p157, "feet") then
				t34.World = p157
			elseif rawget(p157, "heldDef") and rawget(p157, "strength") and rawget(p157, "inv") then
				t34.Hands = p157
			elseif rawget(p157, "send") and rawget(p157, "emit") and rawget(p157, "request") and rawget(p157, "on") then
				t34.Net = p157
			elseif rawget(p157, "REACH") and rawget(p157, "BLOCK") and rawget(p157, "TPS") and rawget(p157, "ROOT_OFFSET") then
				t34.Config = p157
			elseif rawget(p157, "Types") and rawget(p157, "def") and rawget(p157, "ench") and rawget(p157, "durabilityLeft") then
				t34.Items = p157
			elseif rawget(p157, "options") and rawget(p157, "binds") and rawget(p157, "layouts") and rawget(p157, "save") then
				t34.Settings = p157
			elseif rawget(p157, "tick") and rawget(p157, "canGlide") and rawget(p157, "newState") and rawget(p157, "elytraVelocity") then
				t34.Physics = p157
			elseif rawget(p157, "strength") and rawget(p157, "bowPower") and rawget(p157, "maceBonus") then
				t34.Combat = p157
			end
		end
		local function v398(p158)
			if t34.invSend then
				return
			end

			local ok, result = pcall(debug.info, p158, "n")

			if ok then
				if result == "send" then
					local ok2, result2 = pcall(debug.info, p158, "s")

					if ok2 and type(result2) == "string" and result2:sub(-16) == ".InventoryScreen" then
						t34.invSend = p158
					end

					return
				end
			end
		end

		if type(getgc) == "function" then
			local ok, result = pcall(getgc, true)

			if ok and type(result) == "table" then
				for _, v in ipairs(result) do
					local kind = type(v)

					if kind == "table" then
						pcall(v397, v)
					elseif kind == "function" then
						pcall(v398, v)
					end
				end
			end
		end

		local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
		local MC = PlayerScripts and PlayerScripts:FindFirstChild("MC")

		local function v410(p159, p160)
			if t34[p160] then
				return
			end

			local v411 = MC and MC:FindFirstChild(p159)

			if v411 and v411:IsA("ModuleScript") then
				local ok, result = pcall(require, v411)

				if ok and type(result) == "table" then
					t34[p160] = result
				end
			end
		end
		local function v414(p161, p162)
			if t34[p162] then
				return
			end

			local MC2 = ReplicatedStorage:FindFirstChild("MC")
			local v416 = MC2 and MC2:FindFirstChild(p161)

			if v416 and v416:IsA("ModuleScript") then
				local ok, result = pcall(require, v416)

				if ok and type(result) == "table" then
					t34[p162] = result
				end
			end
		end

		v410("Controller", "Controller")
		v410("Input", "Input")
		v410("World", "World")
		v410("Hands", "Hands")
		v410("Net", "Net")
		v410("Settings", "Settings")
		v414("Items", "Items")
		v414("Config", "Config")
		v414("Physics", "Physics")
		v414("Combat", "Combat")
		t34.found = t34.Controller ~= nil and t34.Input ~= nil and t34.World ~= nil and t34.Hands ~= nil and t34.Net ~= nil and t34.Config ~= nil

		return t34.found
	end
end

do
	task.spawn(function()
		for i = 1, 40 do
			if not v385() and t31.alive then
				task.wait(3)
			else
				break
			end
		end
	end)
end

local t37 = {
	reach = nil,
	width = nil,
	emit = nil,
	useMult = nil,
	physTick = nil
}
local t38 = {
	options = {},
	skin = nil
}

local function v422()
	if not t34.found then
		return false
	end

	local Character = LocalPlayer.Character

	if not Character or not Character:GetAttribute("Alive") then
		return false
	end

	if Workspace:GetAttribute("JugHold") == true then
		return false
	end

	return (LocalPlayer:GetAttribute("Gamemode") or "survival") ~= "spectator" and t34.Controller.state ~= nil
end
local function v424(p163)
	local attribute = p163:GetAttribute("EntityId")

	if type(attribute) == "number" and attribute > 0 then
		local playerByUserId = Players:GetPlayerByUserId(attribute)

		if playerByUserId then
			return playerByUserId
		end
	end

	local playerFromCharacter = Players:GetPlayerFromCharacter(p163)

	if playerFromCharacter then
		return playerFromCharacter
	end

	return Players:FindFirstChild(p163.Name)
end
local function v428(p164)
	if p164:GetAttribute("Dummy") or p164:GetAttribute("Mob") then
		return false
	end

	return v424(p164) ~= nil
end
local function v429(p165)
	local v430 = v424(p165)

	if v430 then
		if v430 ~= LocalPlayer then
			local v431 = t31.friends[v430.UserId]

			if v431 == nil then
				v431 = false
				t31.friends[v430.UserId] = false
				task.spawn(function()
					local ok, result = pcall(function()
						return LocalPlayer:IsFriendsWith(v430.UserId)
					end)

					t31.friends[v430.UserId] = ok and result == true
				end)
			end

			return v431
		end
	end

	return false
end
local function v434(p166)
	if not p166 or p166 == LocalPlayer.Character then
		return false
	end

	if t32.auraMobs or v428(p166) then
		if t32.ignoreFriends and v429(p166) then
			return false
		end

		return true
	end

	return false
end
local function v435(p167)
	local v436 = v424(p167)

	return tostring(p167:GetAttribute("Nick") or p167:GetAttribute("DisplayName") or v436 and v436.DisplayName or p167.Name)
end
local function v437(p168, p169)
	local v438 = (p168.width or 0.6) / 2
	local feet = p168.feet
	local height = p168.height or 1.8

	return Vector3.new(math.clamp(p169.X, feet.X - v438, feet.X + v438), math.clamp(p169.Y, feet.Y + 0.1, feet.Y + height - 0.1), math.clamp(p169.Z, feet.Z - v438, feet.Z + v438))
end
local function v441(p170)
	local feet = p170.feet

	return feet + Vector3.new(0, (p170.height or 1.8) * 0.5, 0)
end
local function v443(p171, p172)
	local v444 = p172 - p171

	if v444.Magnitude < 0.0001 then
		return nil
	end

	local Unit = v444.Unit

	return math.atan2(-Unit.X, -Unit.Z), math.asin(math.clamp(Unit.Y, -1, 1))
end
local function v446(p173, p174)
	return CFrame.fromEulerAnglesYXZ(p174, p173, 0).LookVector
end
local function v447(p175)
	return (p175 + math.pi) % 6.2831853071795862 - math.pi
end
local function v448(p176)
	local v449 = tonumber(p176:GetAttribute("Health"))

	if not v449 then
		local v450 = v424(p176)

		v449 = v450 and tonumber(v450:GetAttribute("Health")) or nil
	end

	if not v449 then
		return nil
	end

	local v451 = tonumber(p176:GetAttribute("Absorption"))

	if not v451 then
		local v452 = v424(p176)

		v451 = v452 and tonumber(v452:GetAttribute("Absorption")) or 0
	end

	return v449 + v451
end
local function v453(p177, p178)
	local v454 = p178 - p177
	local Magnitude = v454.Magnitude

	if Magnitude < 0.05 then
		return true
	end

	local v456 = v378(t34.World.blockRay, p177, v454, Magnitude, { "Solid" })

	return v456 == nil or v456.dist >= Magnitude - 0.05
end
local function v457()
	local t39 = {}
	local v459 = v378(t34.World.targets)

	v459 = v459 or {}

	for _, v in ipairs(v459) do
		if v.model and v434(v.model) then
			t39[#t39 + 1] = v
		end
	end

	return t39
end
local function v462(p179, p180)
	local v463 = t34.Controller.eye()

	if not v463 then
		return nil
	end

	local v464 = t34.Controller.look()
	local v465
	local huge = math.huge

	for _, v in ipairs(v457()) do
		local v469 = v437(v, v463)
		local v470 = v469 - v463
		local Magnitude = v470.Magnitude

		if Magnitude <= p179 then
			local v472 = Magnitude > 0.0001 and math.deg(math.acos(math.clamp(v470.Unit:Dot(v464), -1, 1))) or 0

			if (not p180 or v472 <= p180) and v453(v463, v469) then
				local v473

				if t32.switchTargets and v.model == t31.lastTarget and os.clock() < t31.switchAt then
					v473 = math.huge / 2
				elseif t32.auraPriority == "Lowest Health" then
					v473 = (v448(v.model) or 20) * 10 + Magnitude
				elseif t32.auraPriority == "Crosshair" then
					v473 = v472 + Magnitude * 0.1
				else
					v473 = Magnitude
				end

				if v473 < huge then
					v465 = v
					huge = v473
					v465.point = v469
					v465.dist = Magnitude
				end
			end
		end
	end

	return v465
end
local function v474(p181, p182)
	local v475 = t34.Controller.eye()

	if not v475 then
		return nil
	end

	local v476
	local v477 = p181

	for _, v in ipairs(v457()) do
		local v480 = v441(v)
		local Magnitude = (v480 - v475).Magnitude

		if Magnitude < v477 and (not p182 or v453(v475, v480)) then
			v476 = v
			v477 = Magnitude
			v476.center = v480
			v476.dist = Magnitude
		end
	end

	return v476
end
local function v482(p183)
	local v483 = t34.Controller.eye()

	if not v483 then
		return 0
	end

	local n5 = 0

	for _, v in ipairs(v457()) do
		if (v441(v) - v483).Magnitude <= p183 then
			n5 += 1
		end
	end

	return n5
end
local function v487()
	return v378(t34.Hands.strength, 0) or 0
end
local function v488(p184, p185, p186)
	local Controller = t34.Controller
	local v490 = v447(p184 - Controller.yaw)
	local v491 = p185 - Controller.pitch

	if p186 then
		v490 = math.clamp(v490, -p186, p186)
		v491 = math.clamp(v491, -p186, p186)
	end

	Controller.yaw += v490
	Controller.pitch = math.clamp(Controller.pitch + v491, -n4, n4)

	return math.abs(v447(p184 - Controller.yaw)) < 0.05 and math.abs(p185 - Controller.pitch) < 0.05
end
local function v492(p187, p188)
	local Controller = t34.Controller

	if t31.savedYaw == nil then
		local pitch = Controller.pitch

		t31.savedYaw = Controller.yaw
		t31.savedPitch = pitch
	end

	local pitch = math.clamp(p188, -n4, n4)

	Controller.yaw = p187
	Controller.pitch = pitch
end
local function v496(p189, p190)
	pcall(t34.Input.setVirtual, p189, p190)
end
local function v497(p191)
	return v378(t34.Input.isDown, p191) == true
end
local function v498(p192)
	local Settings = t34.Settings
	local v500 = Settings and type(Settings.binds) == "table"

	v500 = v500 and Settings.binds[p192]

	if type(v500) ~= "string" then
		return false
	end

	if v500 == "MouseButton1" then
		return UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
	end

	if v500 == "MouseButton2" then
		return UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
	end

	if v500 == "MouseButton3" then
		return UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton3)
	end

	local ok, result = pcall(function()
		return Enum.KeyCode[v500]
	end)

	if ok and result then
		return UserInputService:IsKeyDown(result)
	end

	return false
end
local function v503()
	return math.min(t32.auraRange, t32.reach and t32.reachValue or t37.reach or 3)
end
local function v504()
	local hotbar = t34.Hands.inv and t34.Hands.inv.hotbar

	return hotbar or {}
end
local function v506()
	return t34.Hands.inv and t34.Hands.inv.inventory or {}
end
local function v507()
	return t34.Hands.inv and t34.Hands.inv.offhand or nil
end
local function v508(p193)
	if not p193 then
		return nil
	end

	if t34.Items then
		return v378(t34.Items.def, p193)
	end

	return nil
end
local function v509()
	return v508(v504()[t34.Hands.inv.selected])
end
local function v510(p194)
	if not p194 or t34.Hands.inv and t34.Hands.inv.selected == p194 then
		return
	end

	v496("hotbar" .. p194, true)
	task.defer(function()
		v496("hotbar" .. p194, false)
	end)
end
local function v511(p195)
	for i = 1, 9 do
		local v513 = v504()[i]

		if v513 and p195(v513, v508(v513)) then
			return i
		end
	end

	return nil
end
local function v514(p196)
	local v515 = v506()
	local n6 = 1
	local n7 = 27
	local v518 = 1 - n6

	for i = 1, 27 do
		local v520 = v515[i]

		if v520 then
			while true do
				if p196(v520, v508(v520)) then
					return i
				end

				repeat
					v518 += n6

					if n6 <= 0 then
						if not (v518 >= n7) then
							return nil
						end

						i = v518
					else
						if not (v518 <= n7) then
							return nil
						end

						i = v518
					end

					v520 = v515[i]
				until v520
			end
		end
	end

	return nil
end
local function v521(p197)
	local function v522(p198, p199)
		return p199 and p199.kind == p197
	end

	return v511(v522)
end
local function v523(p200)
	local function v524(p201)
		return p201.id == p200
	end

	return v511(v524)
end

local t40 = {
	sword = true,
	axe = true,
	mace = true,
	pickaxe = true,
	shovel = true,
	fist = true,
	misc = true
}

local function v526()
	local v527 = v509()

	return v527 == nil or t40[v527.kind] == true
end
local function v528()
	local v529
	local n8 = 0

	for i = 1, 9 do
		local v532 = v508(v504()[i])

		if v532 and (v532.kind == "sword" or v532.kind == "axe") then
			local v533 = (v532.damage or 1) * (v532.speed or 1)

			if n8 < v533 then
				v529 = i
				n8 = v533
			end
		end
	end

	return v529
end
local function v534(p202)
	local v535
	local n9 = 0
	local n10 = 1
	local v538

	while true do
		local v539 = v508(v504()[n10])

		if n10 ~= p202 and v539 and (v539.kind == "sword" or v539.kind == "axe" or v539.kind == "mace") then
			local damage = v539.damage or 1

			if n9 < damage then
				v535 = n10
				n9 = damage
			end
		end

		v538 += nil

		if not (nil <= 0) then
			if v538 <= nil then
				n10 = v538

				continue
			end
		elseif v538 >= nil then
			n10 = v538

			continue
		end

		break
	end

	return v535
end
local function v541()
	return tonumber(LocalPlayer:GetAttribute("Health")) or 20
end

local v542

do
	v542 = function()
		return tonumber(LocalPlayer:GetAttribute("Food")) or 20
	end
end

local function v543()
	local t41 = {}
	local attribute = LocalPlayer:GetAttribute("Effects")

	if type(attribute) ~= "string" then
		return t41
	end

	local v546, v547, v548 = string.gmatch(attribute, "([%w_]+):(%d+):(%-?%d+)")
	local v549 = geniter(v546, v547, v548)

	while true do
		local v550 = table.pack(v549())

		if not v550[1] then
			break
		end

		local v551 = (v550[2])[3]

		t41[(v550[2])[1]] = {
			amp = tonumber((v550[2])[2]),
			ticks = tonumber(v551)
		}
	end

	return t41
end
local function v552()
	local Character = LocalPlayer.Character

	return Character ~= nil and Character:GetAttribute("HasElytra") == true
end

local v554

do
	v554 = function(p203)
		local vel = p203.vel or Vector3.zero

		return Vector3.new(vel.X, 0, vel.Z).Magnitude
	end
end

local function v556(p204)
	local v557 = t31.airTop and t31.airTop - p204.pos.Y

	v557 = v557 or 0

	return math.max(p204.fallDistance or 0, v557)
end
local function v558(p205)
	if p205 then
		return v378(t34.Hands.cooldownFraction, p205.id) or 0
	end

	return 0
end

local v559, v560

do
	local function v561(p206)
		return t31.tvel[p206] or Vector3.zero
	end

	v559 = function(p207, p208, p209, p210)
		local v562 = p208 - p207
		local Magnitude = Vector3.new(v562.X, 0, v562.Z).Magnitude

		if Magnitude < 0.3 then
			return nil
		end

		local v564 = p209 * p209
		local v565 = v564 * v564 - p210 * (p210 * Magnitude * Magnitude + 2 * v562.Y * v564)

		if v565 < 0 then
			return nil
		end

		local v566 = math.atan((v564 - math.sqrt(v565)) / (p210 * Magnitude))

		return math.atan2(-v562.X, -v562.Z), v566, Magnitude / math.max(0.01, p209 * math.cos(v566))
	end
	v560 = function(p211, p212, p213, p214, p215)
		local v567 = v441(p212)
		local v568 = v561(p212.model)
		local v569 = v567
		local v570
		local v571

		for i = 1, 4 do
			local v573

			v570, v571, v573 = v559(p211, v569, p213 * (p215 or 1), p214)

			if v570 then
				v569 = v567 + Vector3.new(v568.X, 0, v568.Z) * math.min(v573, 60)

				continue
			end

			return nil
		end

		return v570, v571
	end
end

local function v574(p216, p217)
	if p216:GetAttribute("Using") ~= "shield" then
		return false
	end

	local PrimaryPart = p216.PrimaryPart

	if not PrimaryPart then
		return false
	end

	local v576 = p217 * t34.Config.BLOCK - PrimaryPart.Position
	local LookVector = PrimaryPart.CFrame.LookVector

	return Vector3.new(v576.X, 0, v576.Z):Dot(Vector3.new(LookVector.X, 0, LookVector.Z)) > 0
end
local function v578(p218, p219)
	local PrimaryPart = p218.model.PrimaryPart

	if not PrimaryPart then
		return false
	end

	local LookVector = PrimaryPart.CFrame.LookVector
	local v581 = p219 - (p218.feet + Vector3.new(0, 1.6, 0))
	local vector32 = Vector3.new(v581.X, 0, v581.Z)
	local vector33 = Vector3.new(LookVector.X, 0, LookVector.Z)

	if vector32.Magnitude < 0.05 or vector33.Magnitude < 0.05 then
		return true
	end

	return vector33.Unit:Dot(vector32.Unit) > 0.8
end

local t42 = {
	"forward",
	"back",
	"left",
	"right",
	"jump",
	"sneak",
	"sprint"
}
local t43 = {
	want = {},
	block = {},
	mine = {},
	blocked = {}
}

local function v586()
	for _, v in ipairs(t42) do
		local v589 = t43.want[v]
		local v590 = t43.block[v]
		local v591 = v497(v)

		if v590 then
			if v591 then
				v496(v, false)
			end

			t43.blocked[v] = true
			t43.mine[v] = nil
		else
			if t43.blocked[v] then
				t43.blocked[v] = nil

				if not v589 and v498(v) then
					v496(v, true)
					v591 = true
				end
			end

			if v589 then
				if not v591 then
					v496(v, true)
					t43.mine[v] = true
				end
			elseif t43.mine[v] then
				t43.mine[v] = nil

				if not v498(v) then
					v496(v, false)
				end
			end
		end
	end

	table.clear(t43.want)
	table.clear(t43.block)
end
local function v592()
	for k in pairs(t43.mine) do
		v496(k, false)
	end

	for k in pairs(t43.blocked) do
		if v498(k) then
			v496(k, true)
		end
	end

	table.clear(t43.mine)
	table.clear(t43.blocked)
	table.clear(t43.want)
	table.clear(t43.block)
end
local function v595(p220, p221)
	local Settings = t34.Settings

	if Settings then
		if type(Settings.options) == "table" then
			if t38.options[p220] == nil then
				t38.options[p220] = {
					v = Settings.options[p220]
				}
			end

			if Settings.options[p220] ~= p221 then
				Settings.options[p220] = p221
			end

			return
		end
	end
end
local function v597(p222)
	local v598 = t38.options[p222]

	if not v598 then
		return
	end

	t38.options[p222] = nil

	local Settings = t34.Settings

	if Settings and type(Settings.options) == "table" then
		Settings.options[p222] = v598.v
	end
end
local function v600(p223)
	p223.restore = t34.Hands.inv.selected

	local phase = p223.slot and "select"

	p223.phase = phase or "wait"
	p223.t = 0
	p223.held = 0
	p223.key = p223.key or "use"
	t31.job = p223
	t31.lastJob = p223.name
	t31.lastJobAt = os.clock()
end

local v602

do
	v602 = function()
		local job = t31.job

		t31.job = nil

		if job and job.pressing then
			v496(job.key, false)
		end
	end
end

local function v604()
	local job = t31.job

	if not job then
		return false
	end

	job.t += 1

	local inv = t34.Hands.inv

	if (job.max or 120) < job.t and job.phase ~= "restore" then
		if job.pressing then
			v496(job.key, false)
			job.pressing = false
		end

		job.phase = "restore"
	end

	if job.phase == "select" then
		if inv.selected ~= job.slot then
			if job.t == 1 or job.t % 4 == 0 then
				v510(job.slot)
			end

			if job.t > 12 then
				t31.job = nil
			end

			return true
		end

		job.phase = "wait"
	end

	if job.phase == "wait" then
		if job.check and not job.check() then
			job.phase = "restore"
		else
			if job.ready and not job.ready() then
				return true
			end

			job.phase = "use"
		end
	end

	if job.phase ~= "use" then
		if job.phase == "release" then
			v496(job.key, false)
			job.pressing = false
			job.phase = "restore"

			return true
		end

		if job.phase == "restore" then
			local after = job.after or job.restore

			if job.slot and after and after ~= inv.selected then
				v510(after)
			end

			t31.job = nil

			if job.onDone then
				pcall(job.onDone, job)
			end

			return true
		end

		return true
	end

	if job.aim then
		local v608, v609 = job.aim()

		if v608 then
			if job.visible then
				v488(v608, v609, job.step)
			else
				v492(v608, v609)
			end
		elseif job.strict and not job.pressing then
			job.phase = "restore"

			return true
		end
	end

	if not job.pressing then
		v496(job.key, true)
		job.pressing = true
		job.used = true
		job.held = 0

		if (job.hold or 0) <= 0 then
			job.phase = "release"
		end

		return true
	end

	job.held += 1

	if job.hold and job.held >= job.hold or job.done and job:done() or job.abort and job.abort() then
		v496(job.key, false)
		job.pressing = false
		job.phase = "restore"
	end

	return true
end

local t44, v611, v612, t45, v614

do
	local function v615(p224)
		return p224.held > 4 and not t34.Hands.using
	end
	local function v616(p225)
		if not t34.invSend then
			return false
		end

		local now = os.clock()

		if now - t31.invAt < 0.3 then
			return false
		end

		if t31.invWait ~= nil and t31.invWait == t31.invVersion and now - t31.invAt < 1.2 then
			return false
		end

		t31.invAt = now
		t31.invWait = t31.invVersion

		return (pcall(function()
			t34.invSend({
				op = "open"
			})
			t34.invSend(p225)
			t34.invSend({
				op = "close"
			})
		end))
	end
	local function v618(p226, p227)
		return p227 ~= nil and p227.kind == "totem"
	end
	local function v619(p228)
		return p228.id == "golden_apple" or p228.id == "enchanted_golden_apple"
	end
	local function v620(p229)
		return p229.id == "water_bucket" or p229.id == "salmon_bucket"
	end

	local t46 = {
		Totem = v618,
		["Golden Apple"] = v619,
		["Ender Pearl"] = function(p230, p231)
			return p231 ~= nil and p231.kind == "pearl"
		end,
		["Wind Charge"] = function(p232, p233)
			return p233 ~= nil and p233.kind == "windcharge"
		end,
		["Firework Rocket"] = function(p234, p235)
			return p235 ~= nil and p235.kind == "firework"
		end,
		Cobweb = function(p236)
			return p236.id == "cobweb"
		end,
		["Water Bucket"] = v620,
		["Splash Potion"] = function(p237)
			return p237.id == "splash_potion"
		end,
		Steak = function(p238)
			return p238.id == "cooked_beef"
		end,
		Mace = function(p239, p240)
			return p240 ~= nil and p240.kind == "mace"
		end,
		Axe = function(p241, p242)
			return p242 ~= nil and p242.kind == "axe"
		end,
		Spear = function(p243, p244)
			return p244 ~= nil and p244.kind == "spear"
		end,
		Bow = function(p245, p246)
			return p246 ~= nil and (p246.kind == "bow" or p246.kind == "crossbow")
		end
	}

	t44 = {
		"Totem",
		"Golden Apple",
		"Ender Pearl",
		"Wind Charge",
		"Firework Rocket",
		"Cobweb",
		"Water Bucket",
		"Splash Potion",
		"Steak",
		"Mace",
		"Axe",
		"Spear",
		"Bow"
	}

	local t47 = {
		head = 101,
		chest = 102,
		legs = 103,
		feet = 104
	}

	local function v623(p247, p248)
		local v624 = p247.ench and tonumber(p247.ench.protection) or 0

		return (p248.armor or 0) * 10 + (p248.toughness or 0) * 4 + v624
	end
	local function v625()
		local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
		local MCInventory = PlayerGui and PlayerGui:FindFirstChild("MCInventory")

		return MCInventory ~= nil and MCInventory:IsA("LayerCollector") and MCInventory.Enabled
	end

	v611 = function()
		if not t34.found or not v422() or not t34.invSend then
			return
		end

		local inv = t34.Hands.inv

		if not inv or inv.cursor or v625() then
			return
		end

		if t32.autoTotem and not v618(nil, v508(inv.offhand)) then
			local v629 = v514(v618)

			if v629 and v616({
				op = "key",
				slot = 10 + v629,
				target = 10
			}) then
				return
			end

			local v630 = v511(v618)

			if v630 and v616({
				op = "key",
				slot = v630,
				target = 10
			}) then
				return
			end
		end

		if t32.autoArmor then
			local armor = inv.armor or {}

			for k in pairs(t47) do
				if not armor[k] then
					local v633
					local n11 = -1

					for i = 1, 27 do
						local v636 = v506()[i]
						local v637 = v508(v636)

						if v637 and v637.kind == "armor" and v637.slot == k then
							local v638 = v623(v636, v637)

							if n11 < v638 then
								v633 = 10 + i
								n11 = v638
							end
						end
					end

					for i = 1, 9 do
						local v640 = v504()[i]
						local v641 = v508(v640)

						if v641 and v641.kind == "armor" and v641.slot == k then
							local v642 = v623(v640, v641)

							if n11 < v642 then
								v633 = i
								n11 = v642
							end
						end
					end

					if v633 and v616({
						op = "click",
						shift = true,
						slot = v633,
						right = false
					}) then
						return
					end
				end
			end
		end

		if t32.autoRefill then
			for i = 1, 9 do
				local v644 = t31.layout[i]

				if v644 and not v504()[i] then
					local v645 = v514(function(p249)
						return p249.id == v644.id and p249.potion == v644.potion
					end)

					if v645 and v616({
						op = "key",
						slot = 10 + v645,
						target = i
					}) then
						return
					end
				end
			end
		end

		if next(t32.stock) then
			for _, v in ipairs(t44) do
				local v648 = t46[v]

				if t32.stock[v] and v648 and not v511(v648) then
					local v649 = v514(v648)

					if not v649 then
						continue
					end

					local v650

					for i = 1, 9 do
						if not v504()[i] then
							v650 = i

							break
						end
					end

					if v650 and v616({
						op = "key",
						slot = 10 + v649,
						target = v650
					}) then
						return
					end
				end
			end
		end
	end
	v612 = function()
		local v652 = v422()

		if v652 and not t31.wasAlive then
			table.clear(t31.layout)
		end

		t31.wasAlive = v652

		if not v652 then
			return
		end

		for i = 1, 9 do
			local v654 = v504()[i]

			if v654 then
				local v655 = v508(v654)

				if v655 then
					if (v655.stack or 1) > 1 then
						t31.layout[i] = {
							id = v654.id,
							potion = v654.potion
						}

						continue
					end
				end

				if v655 and (v655.kind == "totem" or v655.kind == "potion" or v655.kind == "bucket") then
					t31.layout[i] = {
						id = v654.id,
						potion = v654.potion
					}

					continue
				end

				t31.layout[i] = nil
			end
		end
	end

	local function v656(p250, p251)
		local _, v658 = v559(p250, p251, 1.5, 0.03)

		return v658
	end
	local function v659(p252, p253, p254)
		local v660 = v511(p253)
		local v661 = v507()
		local v662 = v661 and p253(v661, v508(v661)) and v526()

		if not v660 then
			if not v662 then
				return false
			end
		end

		local v663 = p254 or {}

		v663.name = p252

		if not v662 then
			v663.slot = v660
		end

		v600(v663)

		return true
	end
	local function v664(p255, p256)
		local u665

		if t32.pickupWater and t31.waterAt and p256 - t31.waterAt > 0.15 and (p255.onGround or p255.inWater) then
			local waterAt = t31.waterAt

			t31.waterAt = nil

			if p256 - waterAt < 2.5 then
				u665 = v523("bucket")

				if u665 then
					v600({
						name = "Pickup Water",
						slot = u665,
						hold = 0,
						max = 20,
						aim = function()
							return t34.Controller.yaw, -n4
						end
					})

					return true
				end
			end
		end

		if not t32.waterClutch or p255.onGround or p255.inWater or p255.gliding then
			return false
		end

		local Y = p255.vel and p255.vel.Y or 0

		if Y > -0.4 or v556(p255) < t32.clutchMin then
			return false
		end

		if t32.autoElytra and v552() then
			return false
		end

		return v659("Water Clutch", v620, {
			hold = 0,
			max = 80,
			check = function()
				local state = t34.Controller.state

				return state ~= nil and not state.onGround and not state.inWater
			end,
			ready = function()
				u665 = 693708313

				local v669 = t34.Controller.eye()
				local v670 = v669 and v378(t34.World.blockRay, v669, vector3, 4.4, { "Solid" })

				return v670 ~= nil and v670.normal.Y > 0.5
			end,
			aim = function()
				return t34.Controller.yaw, -n4
			end,
			onDone = function(p257)
				Y = 233246787

				if p257.used then
					t31.waterAt = os.clock()
				end
			end
		})
	end
	local function v671(p258)
		if t32.autoTotem then
			if not t34.invSend then
				if not (p258 - t31.totemAt < 0.5) then
					if v618(nil, v508(v507())) then
						return false
					end

					local v672 = v511(v618)

					if not v672 then
						return false
					end

					t31.totemAt = p258
					v600({
						name = "Totem Swap",
						slot = v672,
						key = "swap",
						hold = 0,
						max = 20
					})

					return true
				end
			end
		end

		return false
	end
	local function v673(p259, p260)
		local v674 = v541()

		if t32.autoHealPotion and v674 <= t32.potionHealth and p260 - t31.healAt > 0.6 then
			if v659("Healing Potion", function(p261)
				return p261.id == "splash_potion" and p261.potion == "healing"
			end, {
				hold = 0,
				max = 20,
				aim = function()
					return t34.Controller.yaw, -n4
				end
			}) then
				t31.healAt = p260

				return true
			end

			if v659("Drink Healing", function(p262)
				return p262.id == "potion" and p262.potion == "healing"
			end, {
				hold = 40,
				done = v615,
				max = 60
			}) then
				t31.healAt = p260

				return true
			end
		end

		if t32.autoEscape and v674 <= t32.escapeHealth and p260 - t31.escapeAt > 1.5 then
			local v675 = v474(7, false)
			local v676 = v521("pearl")

			if v675 and v676 then
				if v558(v504()[v676]) <= 0 then
					local v677 = t34.Controller.eye() - v675.center
					local vector32 = Vector3.new(v677.X, 0, v677.Z)

					if vector32.Magnitude > 0.05 then
						local v679 = math.atan2(-vector32.X, -vector32.Z)

						t31.escapeAt = p260
						v600({
							name = "Escape Pearl",
							slot = v676,
							hold = 0,
							max = 20,
							aim = function()
								return v679, math.rad(32)
							end
						})

						return true
					end
				end
			end
		end

		if t32.autoGapple and v674 <= t32.gappleHealth and p260 - t31.healAt > 0.6 and not t34.Hands.using and v659("Golden Apple", v619, {
			hold = 40,
			done = v615,
			max = 60
		}) then
			t31.healAt = p260

			return true
		end

		return false
	end

	local t48 = {
		Strength = {
			potion = "strength",
			effect = "strength"
		},
		Swiftness = {
			potion = "swiftness",
			effect = "speed"
		},
		["Fire Resistance"] = {
			potion = "fire_resistance",
			effect = "fire_resistance"
		},
		Invisibility = {
			potion = "invisibility",
			effect = "invisibility"
		},
		["Slow Falling"] = {
			potion = "slow_falling",
			effect = "slow_falling"
		}
	}

	t45 = {
		"Strength",
		"Swiftness",
		"Fire Resistance",
		"Invisibility",
		"Slow Falling"
	}

	local function v681(p263, p264)
		if t32.autoEat and p264 - t31.eatAt > 2 and not t34.Hands.using then
			local v682 = v542()

			if v682 <= t32.eatAt and (v682 <= 6 or v482(6) == 0) and v659("Eating", function(p265, p266)
				return p266 ~= nil and p266.kind == "food" and not v619(p265)
			end, {
				hold = 40,
				done = v615,
				max = 60
			}) then
				t31.eatAt = p264

				return true
			end
		end

		if next(t32.buffs) and p264 - t31.buffAt > 2 and not t34.Hands.using then
			if t32.buffsCombat and v482(16) == 0 then
				return false
			end

			local v683 = v543()

			for _, v in ipairs(t45) do
				local v686 = t48[v]

				if t32.buffs[v] and v686 then
					local v687 = v683[v686.effect]

					if v687 then
						if not ((v687.ticks or 0) < 40) then
							continue
						end
					end

					if v659("Buff: " .. v, function(p267)
						return p267.id == "splash_potion" and p267.potion == v686.potion
					end, {
						hold = 0,
						max = 20,
						aim = function()
							return t34.Controller.yaw, -n4
						end
					}) then
						t31.buffAt = p264

						return true
					end

					if v482(6) ~= 0 or not v659("Buff: " .. v, function(p268)
						return p268.id == "potion" and p268.potion == v686.potion
					end, {
						hold = 40,
						done = v615,
						max = 60
					}) then
						continue
					end

					t31.buffAt = p264

					return true
				end
			end
		end

		return false
	end
	local function v688(p269, p270, p271)
		if p269.gliding then
			if not (p271 <= v554(p269)) and not (p270 - t31.rocketAt < 1.2) then
				local v689 = v521("firework")

				if not v689 then
					return false
				end

				t31.rocketAt = p270
				v600({
					name = "Rocket",
					slot = v689,
					hold = 0,
					max = 20
				})

				return true
			end
		end

		return false
	end
	local function v690(p272, p273)
		local vector32 = Vector3.new(math.floor(p272.feet.X), math.floor(p272.feet.Y + 0.01) - 1, math.floor(p272.feet.Z))
		local v692, v693 = v443(p273, Vector3.new(vector32.X + 0.5, vector32.Y + 1, vector32.Z + 0.5))

		if not v692 then
			return nil
		end

		local v694 = v378(t34.World.blockRay, p273, v446(v692, v693), 4.5, {
			"Solid",
			"Webs",
			"Rails"
		})

		if v694 and not (v694.normal.Y < 0.5 or v694.cell ~= vector32) then
			return v692, v693
		end

		return nil
	end
	local function v695(p274, p275)
		if t32.autoWeb then
			if not (p275 - t31.webAt < 0.9) then
				local v696 = v523("cobweb")

				if not v696 then
					return false
				end

				local v697 = v474(t32.webRange + 1.2, true)

				if not v697 then
					return false
				end

				if v378(t34.World.airborne, v697.model) == true then
					return false
				end

				local v698 = t34.Controller.eye()

				if not v690(v697, v698) then
					return false
				end

				t31.webAt = p275

				local model = v697.model

				v600({
					name = "Cobweb",
					slot = v696,
					hold = 0,
					strict = true,
					max = 20,
					check = function()
						for _, v in ipairs(v457()) do
							if v.model == model then
								return v690(v, t34.Controller.eye()) ~= nil
							end
						end

						return false
					end,
					aim = function()
						for _, v in ipairs(v457()) do
							if v.model == model then
								return v690(v, t34.Controller.eye())
							end
						end

						return nil
					end
				})

				return true
			end
		end

		return false
	end
	local function v704(p276, p277)
		if not t32.autoBow and not t32.autoCrossbow or p277 - t31.bowAt < 0.8 then
			return false
		end

		local v705 = v474(t32.bowRange, true)
		local v706 = v503() + 1.5

		if t32.autoCrossbow then
			local v707 = v511(function(p278)
				return p278.id == "crossbow" and p278.loaded == true
			end)

			if v707 and v705 and v706 < v705.dist then
				local model = v705.model

				t31.bowAt = p277
				v600({
					name = "Crossbow Shot",
					slot = v707,
					hold = 0,
					strict = true,
					max = 20,
					aim = function()
						for _, v in ipairs(v457()) do
							if v.model == model then
								return v560(t34.Controller.eye(), v, 3.15, 0.05, 0.97)
							end
						end

						return nil
					end
				})

				return true
			end

			local v711 = v511(function(p279)
				return p279.id == "crossbow" and p279.loaded ~= true
			end)

			if v711 and v482(9) == 0 and v378(t34.Hands.hasItem, "arrow") then
				t31.bowAt = p277
				v600({
					name = "Load Crossbow",
					slot = v711,
					max = 50,
					hold = 40,
					done = function(p280)
						local v712 = v504()[v711]

						return p280.held > 3 and (v712 == nil or v712.loaded == true)
					end,
					abort = function()
						return v482(5) > 0
					end
				})

				return true
			end
		end

		if t32.autoBow and v705 then
			local dist = v705.dist

			if math.max(v706, 7) < dist then
				local v714 = v511(function(p281, p282)
					return p282 ~= nil and p282.kind == "bow"
				end)

				if v714 and v378(t34.Hands.hasItem, "arrow") then
					local model = v705.model

					t31.bowAt = p277 + 0.6
					v600({
						name = "Bow Shot",
						slot = v714,
						hold = 22,
						max = 40,
						aim = function()
							for _, v in ipairs(v457()) do
								if v.model == model then
									return v560(t34.Controller.eye(), v, 3, 0.05, 0.96)
								end
							end

							return nil
						end,
						abort = function()
							return v482(v503()) > 0
						end
					})

					return true
				end
			end
		end

		return false
	end
	local function v718(p283, p284, p285)
		if not p285 then
			return false
		end

		if t32.maceCombo and p285.dist <= 3.2 and p283.onGround and p284 - t31.windAt > 1 then
			local v719 = v521("windcharge")
			local v720 = v521("mace")

			if v719 and v720 and v558(v504()[v719]) <= 0 then
				t31.windAt = p284
				v600({
					name = "Wind Charge Combo",
					slot = v719,
					hold = 0,
					max = 20,
					after = v720,
					aim = function()
						return t34.Controller.yaw, -n4
					end
				})

				return true
			end
		end

		if t32.autoPearl and t32.pearlMin <= p285.dist and p283.onGround and p284 - t31.pearlAt > 1.5 then
			local v721 = v521("pearl")

			if v721 and v558(v504()[v721]) <= 0 then
				local v722 = t34.Controller.eye()
				local v723 = v656(v722, p285.feet + Vector3.new(0, 0.2, 0))
				local v724 = v443(v722, p285.center)

				if v723 and v724 then
					t31.pearlAt = p284
					v600({
						name = "Pearl Chase",
						slot = v721,
						hold = 0,
						max = 20,
						aim = function()
							return v724, v723
						end
					})

					return true
				end
			end
		end

		if t32.spearLunge and p284 - t31.lungeAt > 1 and p285.dist <= 14 and p285.dist > 2.5 and (p283.gliding or v554(p283) > 0.3) then
			local v725 = v521("spear")

			if v725 and v453(t34.Controller.eye(), p285.center) then
				local model = p285.model

				t31.lungeAt = p284 + 3
				v600({
					name = "Spear Lunge",
					slot = v725,
					hold = 64,
					max = 80,
					visible = true,
					step = math.rad(30),
					aim = function()
						for _, v in ipairs(v457()) do
							if v.model == model then
								return v443(t34.Controller.eye(), v441(v))
							end
						end

						return nil
					end,
					abort = function()
						for _, v in ipairs(v457()) do
							if v.model == model then
								return (v441(v) - t34.Controller.eye()).Magnitude > 18
							end
						end

						return true
					end
				})

				return true
			end
		end

		return false
	end
	local function v731(p286)
		if p286.onGround or p286.inWater or p286.gliding then
			t31.airTop = p286.pos.Y
		else
			t31.airTop = math.max(t31.airTop or p286.pos.Y, p286.pos.Y)
		end

		local tickCount = t34.Controller.tickCount
		local t49 = {}
		local v734 = v378(t34.World.targets) or {}

		for _, v in ipairs(v734) do
			local model = v.model

			if model then
				t49[model] = true

				local v738 = t31.tlast[model]

				if v738 and v738.tick < tickCount then
					local v739 = (v.feet - v738.feet) / (tickCount - v738.tick)

					if v739.Magnitude < 6 then
						t31.tvel[model] = (t31.tvel[model] or v739):Lerp(v739, 0.5)
					end
				end

				t31.tlast[model] = {
					feet = v.feet,
					tick = tickCount
				}
			end
		end

		for k in pairs(t31.tlast) do
			if not t49[k] then
				t31.tlast[k] = nil
				t31.tvel[k] = nil
			end
		end
	end
	local function v741(p287)
		if not t32.noFall or p287.onGround or p287.inWater then
			return
		end

		local Y = p287.vel and p287.vel.Y or 0

		if not (Y >= 0) then
			if not ((p287.fallDistance or 0) < 2.5) then
				if (t32.maceSmash or t32.maceSwap) and v474(5, false) then
					return
				end

				if v378(t34.World.blockRay, p287.pos + Vector3.new(0, 0.05, 0), vector3, math.max(1, -Y * 1.6 + 0.6), {
					"Solid",
					"Water"
				}) then
					p287.fallDistance = 0
				end

				return
			end
		end
	end
	local function v743(p288, p289)
		if t31.swapBack then
			local swapBack = t31.swapBack

			t31.swapBack = nil

			if swapBack ~= t34.Hands.inv.selected then
				v510(swapBack)

				return
			end
		end

		if not t32.killAura and not t32.triggerBot then
			t31.target = nil
			t31.tinfo = nil

			return
		end

		if t34.Hands.using then
			return
		end

		local v745 = v503()
		local autoSpear = t32.autoSpear and v521("spear") or nil
		local v747, v748, v749, inv, autoWeapon, v752, v753, v754, v755, v756, point, v758, v759, v760, v761, v762

		if autoSpear then
			local v763 = math.max(v745, math.min(t32.spearRange, 4.45)) or v745

			v747 = v509()

			local v764 = v747 ~= nil and v747.kind == "spear"

			v748 = t34.Controller.eye()
			v749 = nil

			if t32.killAura then
				v749 = v462(v763, t32.auraFov < 360 and t32.auraFov / 2 or nil)
			else
				local v765 = v748

				if v765 then
					v765 = v378(t34.World.pick, v748, t34.Controller.look(), v764 and 4.45 or v745)
				end

				if v765 and v765.model and v434(v765.model) then
					v749 = v765
					v749.point = v437(v765, v748)
					v749.dist = (v749.point - v748).Magnitude
				end
			end

			t31.target = v749 and v749.model or nil
			t31.tinfo = v749

			if not v749 then
				return
			end

			inv = t34.Hands.inv
			autoWeapon = t32.autoWeapon and v528() or nil
			v752 = v556(p288) > 1.6 and not p288.onGround and not p288.gliding and not p288.inWater

			local v766 = autoSpear ~= nil and v749.dist > 2.2 and (v764 and v749.dist > v745 - 0.4 or v749.dist > v745 + 0.1)

			v753 = nil

			if v766 then
				if inv.selected ~= autoSpear then
					v510(autoSpear)

					return
				end

				v754 = v487() >= 1

				if not v754 then
					return
				end

				v755 = v443
				v756 = v748
				point = v749.point or v437(v749, v748)
				v758, v759 = v755(v756, point)

				if not v758 then
					return
				end

				if t32.killAura then
					if t32.auraSilent then
						v492(v758, v759)
					else
						v760 = nil

						if t32.auraTurnSpeed < 100 then
							v760 = math.rad(t32.auraTurnSpeed * 1.2)
						end

						if not v488(v758, v759, v760) then
							return
						end
					end
				end

				if v753 then
					t31.swapBack = inv.selected
					v510(v753)
				end

				v496("attack", true)
				t31.pressed = true
				t31.hits += 1

				if t32.wTap then
					t31.wtapTick = t34.Controller.tickCount + 1
				end

				if t32.switchTargets then
					t31.lastTarget = v749.model
					t31.switchAt = p289 + 0.6
				end

				return
			end

			if autoWeapon and inv.selected ~= autoWeapon and (v764 or not t32.maceSmash or not v752 or not v747 or v747.kind ~= "mace") then
				v510(autoWeapon)

				return
			end

			v761 = v574(v749.model, v748)

			if t32.shieldBreak and v761 then
				local v767 = v521("axe")

				if v767 and v767 ~= inv.selected then
					v753 = v767
				end
			end

			if not v753 and t32.maceSwap and v752 then
				local v768 = v521("mace")

				if v768 and v768 ~= inv.selected then
					v753 = v768
				end
			end

			if not v753 and t32.swapHit then
				if t32.swapWeapon == "Mace" then
					v762 = v521("mace")
				elseif t32.swapWeapon == "Axe" then
					v762 = v521("axe")
				else
					v762 = v534(inv.selected)
				end

				local ok = not (not not v762 and v762 ~= inv.selected)
				local v770, v771

				if not ok then
					v770 = v509()
					v771 = v508(v504()[v762])
					ok = not v771
				end

				if not ok then
					if v770 then
						if (v770.damage or 0) < (v771.damage or 0) or v771.kind == "mace" then
							v753 = v762
						end
					else
						v753 = v762
					end
				end
			end
		else
			local v772 = v745

			v747 = v509()

			local v773 = v747 ~= nil and v747.kind == "spear"

			v748 = t34.Controller.eye()
			v749 = nil

			if t32.killAura then
				v749 = v462(v772, t32.auraFov < 360 and t32.auraFov / 2 or nil)
			else
				local v774 = v748

				if v774 then
					v774 = v378(t34.World.pick, v748, t34.Controller.look(), v773 and 4.45 or v745)
				end

				if v774 and v774.model and v434(v774.model) then
					v749 = v774
					v749.point = v437(v774, v748)
					v749.dist = (v749.point - v748).Magnitude
				end
			end

			t31.target = v749 and v749.model or nil
			t31.tinfo = v749

			if not v749 then
				return
			end

			inv = t34.Hands.inv
			autoWeapon = t32.autoWeapon and v528() or nil
			v752 = v556(p288) > 1.6 and not p288.onGround and not p288.gliding and not p288.inWater

			local v775 = autoSpear ~= nil and v749.dist > 2.2 and (v773 and v749.dist > v745 - 0.4 or v749.dist > v745 + 0.1)

			v753 = nil

			if v775 then
				if inv.selected ~= autoSpear then
					v510(autoSpear)

					return
				end

				v754 = v487() >= 1

				if not v754 then
					return
				end

				v755 = v443
				v756 = v748
				point = v749.point or v437(v749, v748)
				v758, v759 = v755(v756, point)

				if not v758 then
					return
				end

				if t32.killAura then
					if t32.auraSilent then
						v492(v758, v759)
					else
						v760 = nil

						if t32.auraTurnSpeed < 100 then
							v760 = math.rad(t32.auraTurnSpeed * 1.2)
						end

						if not v488(v758, v759, v760) then
							return
						end
					end
				end

				if v753 then
					t31.swapBack = inv.selected
					v510(v753)
				end

				v496("attack", true)
				t31.pressed = true
				t31.hits += 1

				if t32.wTap then
					t31.wtapTick = t34.Controller.tickCount + 1
				end

				if t32.switchTargets then
					t31.lastTarget = v749.model
					t31.switchAt = p289 + 0.6
				end

				return
			end

			if autoWeapon and inv.selected ~= autoWeapon and (v773 or not t32.maceSmash or not v752 or not v747 or v747.kind ~= "mace") then
				v510(autoWeapon)

				return
			end

			v761 = v574(v749.model, v748)

			if t32.shieldBreak and v761 then
				local v776 = v521("axe")

				if v776 and v776 ~= inv.selected then
					v753 = v776
				end
			end

			if not v753 and t32.maceSwap and v752 then
				local v777 = v521("mace")

				if v777 and v777 ~= inv.selected then
					v753 = v777
				end
			end

			if not v753 and t32.swapHit then
				if t32.swapWeapon == "Mace" then
					v762 = v521("mace")
				elseif t32.swapWeapon == "Axe" then
					v762 = v521("axe")
				else
					v762 = v534(inv.selected)
				end

				local ok2 = not (not not v762 and v762 ~= inv.selected)
				local v779, v780

				if not ok2 then
					v779 = v509()
					v780 = v508(v504()[v762])
					ok2 = not v780
				end

				if not ok2 then
					if v779 then
						if (v779.damage or 0) < (v780.damage or 0) or v780.kind == "mace" then
							v753 = v762
						end
					else
						v753 = v762
					end
				end
			end
		end

		if v761 and t32.waitShields then
			local v781 = v753 and v508(v504()[v753])
			local v782 = v509()

			if (not v781 or not v781.disablesShield) and (not v782 or not v782.disablesShield) then
				return
			end
		end

		v754 = t32.auraSpam or v487() >= t32.auraCharge

		if t32.maceSmash and v752 and v747 and v747.kind == "mace" then
			v754 = true
		end

		if not t32.criticals or not v754 or v752 then
			if not v754 then
				return
			end

			v755 = v443
			v756 = v748
			point = v749.point or v437(v749, v748)
			v758, v759 = v755(v756, point)

			if not v758 then
				return
			end

			if t32.killAura then
				if t32.auraSilent then
					v492(v758, v759)
				else
					v760 = nil

					if t32.auraTurnSpeed < 100 then
						v760 = math.rad(t32.auraTurnSpeed * 1.2)
					end

					if not v488(v758, v759, v760) then
						return
					end
				end
			end

			if v753 then
				t31.swapBack = inv.selected
				v510(v753)
			end

			v496("attack", true)
			t31.pressed = true
			t31.hits += 1

			if t32.wTap then
				t31.wtapTick = t34.Controller.tickCount + 1
			end

			if t32.switchTargets then
				t31.lastTarget = v749.model
				t31.switchAt = p289 + 0.6
			end

			return
		end

		if p288.onGround and not p288.inWater then
			t43.want.jump = true

			return
		end

		if p288.inWater then
			if not v754 then
				return
			end

			v755 = v443
			v756 = v748
			point = v749.point or v437(v749, v748)
			v758, v759 = v755(v756, point)

			if not v758 then
				return
			end

			if t32.killAura then
				if t32.auraSilent then
					v492(v758, v759)
				else
					v760 = nil

					if t32.auraTurnSpeed < 100 then
						v760 = math.rad(t32.auraTurnSpeed * 1.2)
					end

					if not v488(v758, v759, v760) then
						return
					end
				end
			end

			if v753 then
				t31.swapBack = inv.selected
				v510(v753)
			end

			v496("attack", true)
			t31.pressed = true
			t31.hits += 1

			if t32.wTap then
				t31.wtapTick = t34.Controller.tickCount + 1
			end

			if t32.switchTargets then
				t31.lastTarget = v749.model
				t31.switchAt = p289 + 0.6
			end

			return
		end

		if (p288.vel and p288.vel.Y or 0) > -0.05 then
			return
		end

		if not v754 then
			return
		end

		v758, v759 = v443(v748, v749.point or v437(v749, v748))

		if not v758 then
			return
		end

		if t32.killAura then
			if t32.auraSilent then
				v492(v758, v759)
			else
				v760 = nil

				if t32.auraTurnSpeed < 100 then
					v760 = math.rad(t32.auraTurnSpeed * 1.2)
				end

				if not v488(v758, v759, v760) then
					return
				end
			end
		end

		if v753 then
			t31.swapBack = inv.selected
			v510(v753)
		end

		v496("attack", true)
		t31.pressed = true
		t31.hits += 1

		if t32.wTap then
			t31.wtapTick = t34.Controller.tickCount + 1
		end

		if t32.switchTargets then
			t31.lastTarget = v749.model
			t31.switchAt = p289 + 0.6
		end
	end
	local function v783(p290, p291, p292)
		local tickCount = t34.Controller.tickCount

		if t32.autoSprint or t32.autoChase then
			v595("toggleSprint", false)
		else
			v597("toggleSprint")
		end

		if t32.autoSprint then
			t43.want.sprint = true
		end

		if t32.autoElytra and v552() and not p290.gliding and not p290.onGround and not p290.inWater then
			local Y = p290.vel and p290.vel.Y or 0

			if v556(p290) > 2.5 and Y < -0.25 and not v497("jump") and (not t31.jumpTapTick or tickCount - t31.jumpTapTick > 3) then
				t31.jumpTapTick = tickCount
				t43.want.jump = true
			end
		end

		local tinfo = t31.tinfo
		local v787 = v503()
		local v788 = false

		if t32.autoChase and p292 then
			if not (p292.dist <= math.max(v787, t32.autoSpear and v521("spear") and math.min(t32.spearRange, 4.4) or v787) + 0.3) then
				v788 = true

				local v789 = t34.Controller.eye()
				local center = p292.center

				if p290.gliding then
					center += Vector3.new(0, math.clamp(p292.dist * 0.08, 1, 6), 0)
				end

				local v791, v792 = v443(v789, center)

				if v791 and not t31.job then
					v488(v791, p290.gliding and v792 or t34.Controller.pitch, math.rad(25))
				end

				t43.want.forward = true
				t43.want.sprint = true

				if t32.chaseElytra and v552() and not p290.gliding then
					if p290.onGround and p292.dist > 25 then
						t43.want.jump = true
					elseif not p290.onGround then
						if (p290.vel and p290.vel.Y or 0) < -0.05 and (not t31.jumpTapTick or tickCount - t31.jumpTapTick > 3) then
							t31.jumpTapTick = tickCount
							t43.want.jump = true
						end
					end
				end

				if p290.onGround and (p290.hCollide or t32.autoJumpChase and p292.dist > 6) then
					t43.want.jump = true
				end
			end
		end

		if not v788 and tinfo and tinfo.model and tinfo.model.Parent then
			if t32.hitAndRun then
				if v487() < 0.6 and tinfo.dist < v787 + 0.6 then
					t43.want.back = true
					t43.block.forward = true
				elseif tinfo.dist > 1.6 then
					t43.want.forward = true
				end
			end

			local v793 = t34.Controller.eye()

			if t32.autoDodge and v487() < 0.85 and v578(tinfo, v793) then
				if t31.dodgeFlipAt < p291 or p290.hCollide then
					t31.dodgeDir = -t31.dodgeDir
					t31.dodgeFlipAt = p291 + 0.35 + math.random() * 0.25
				end

				t43.want[t31.dodgeDir > 0 and "right" or "left"] = true
			elseif t32.targetStrafe and t32.killAura then
				if p290.hCollide and t31.strafeFlipAt < p291 then
					t31.strafeDir = -t31.strafeDir
					t31.strafeFlipAt = p291 + 0.3
				end

				t43.want[t31.strafeDir > 0 and "right" or "left"] = true
			end
		end

		if t31.wtapTick and t31.wtapTick <= tickCount then
			if tickCount == t31.wtapTick and v497("forward") then
				t43.block.forward = true
			end

			if t31.wtapTick < tickCount then
				t31.wtapTick = nil
			end
		end

		if t32.autoJump and p290.onGround and not p290.inWater and (v497("forward") or t43.want.forward) and v554(p290) > 0.08 then
			t43.want.jump = true
		end
	end

	v614 = function()
		if not t31.alive then
			return
		end

		if t31.pressed then
			v496("attack", false)
			t31.pressed = false
		end

		if not v422() then
			t31.target = nil
			t31.tinfo = nil
			t31.chasing = nil

			if t31.job then
				v602()
			end

			v586()

			return
		end

		local state = t34.Controller.state

		if not state then
			return
		end

		local now = os.clock()

		v731(state)
		v741(state)

		local v796

		if t32.autoChase or t32.autoPearl or t32.maceCombo or t32.spearLunge then
			v796 = v474(t32.chaseRange, false)
		end

		t31.chasing = v796 and v796.model or nil

		local autoRockets = v604()

		if not autoRockets then
			autoRockets = v664(state, now) or v671(now) or v673(state, now) or v681(state, now) or t32.autoRockets and v688(state, now, t32.rocketSpeed) or t32.autoChase and t32.chaseElytra and v796 and v688(state, now, t32.rocketSpeed + 0.3) or v695(state, now) or v718(state, now, v796) or v704(state, now)

			if autoRockets then
				v604()
			end
		end

		if not autoRockets and not t31.job then
			v743(state, now)
		end

		v783(state, now, v796)
		v586()
	end
end

local function v798()
	if t31.savedYaw then
		local Controller = t34.Controller
		local savedPitch = t31.savedPitch

		t34.Controller.yaw = t31.savedYaw
		Controller.pitch = savedPitch
		t31.savedYaw = nil
		t31.savedPitch = nil
	end
end
local function v801()
	t31.invVersion += 1
end

local t50 = {
	installed = false
}
local v803

do
	v803 = function()
		if not t50.installed then
			if t34.found then
				local beforeTick = t34.Controller.beforeTick

				if type(beforeTick) ~= "table" then
					return
				end

				table.insert(beforeTick, 1, v614)
				table.insert(beforeTick, v798)
				t50.installed = true
				t37.reach = t34.Config.REACH
				t37.width = t34.World.width
				t37.emit = t34.Net.emit

				if type(t34.Hands.onChanged) == "table" then
					table.insert(t34.Hands.onChanged, v801)
				end

				t34.World.width = function(p293)
					local v805 = t37.width(p293)

					if t32.hitbox and p293 ~= LocalPlayer.Character and v428(p293) then
						return v805 + t32.hitboxValue * 2
					end

					return v805
				end
				t34.Net.emit = function(p294, p295)
					if t32.keepSprint and p294 == "attackerSlow" then
						return
					end

					if not t32.antiKb or type(p295) ~= "table" or p294 ~= "kb" and p294 ~= "kbSet" then
						return t37.emit(p294, p295)
					end

					local v806 = t32.kbPercent / 100

					if v806 <= 0 then
						return
					end

					local v807 = table.clone(p295)

					if p294 == "kb" then
						if v807.s then
							v807.s *= v806
						end

						if v807.x then
							v807.x *= v806
						end

						if v807.z then
							v807.z *= v806
						end

						if v807.lift then
							v807.lift *= v806
						end
					elseif typeof(v807.v) == "Vector3" then
						v807.v *= v806
					end

					return t37.emit(p294, v807)
				end

				if t34.Physics and type(t34.Physics.tick) == "function" then
					t37.physTick = t34.Physics.tick
					t34.Physics.tick = function(p296, p297, p298)
						local v808, v809, v810 = t37.physTick(p296, p297, p298)

						if t32.noFall and t34.Controller and p296 == t34.Controller.state and p296.landed then
							p296.landed = 0
						end

						return v808, v809, v810
					end
				end

				return
			end
		end
	end
end

v379(1, function()
	if not t50.installed and v385() then
		v803()
	end

	if not t34.found then
		return
	end

	local reachValue = t32.reach and t32.reachValue or t37.reach

	if reachValue and t34.Config.REACH ~= reachValue then
		t34.Config.REACH = reachValue
	end

	if t37.useMult == nil then
		t37.useMult = t34.Config.USE_MULT
	end

	local useMult = t32.noSlow and 1 or t37.useMult

	if useMult and t34.Config.USE_MULT ~= useMult then
		t34.Config.USE_MULT = useMult
	end
end)

do
	v379(0.15, function()
		if not t34.found then
			return
		end

		v612()

		if t31.job then
			return
		end

		v611()
	end)
end

do
	local function v813(p299, p300)
		if t32.aimPart == "Head" then
			return p299.feet + Vector3.new(0, (p299.height or 1.8) * 0.88, 0)
		end

		if t32.aimPart == "Body" then
			return v441(p299)
		end

		return v437(p299, p300)
	end

	v377(RunService.RenderStepped:Connect(function(dt)
		if not v422() then
			return
		end

		local Controller = t34.Controller
		local v815 = Controller.eye()

		if not v815 then
			return
		end

		local using = t34.Hands.using

		if t32.bowAim and using and (using.kind == "bow" or using.kind == "trident") then
			local v817 = v474(80, true)

			if v817 then
				local n12 = 2.5

				if using.kind == "bow" and t34.Combat then
					n12 = 3 * math.max(0.2, v378(t34.Combat.bowPower, Controller.tickCount - (using.start or Controller.tickCount)) or 1)
				end

				local v819, v820 = v560(v815, v817, n12, 0.05, 0.96)

				if v819 then
					local v821 = 1 - 0.5 ^ (dt * 30)

					Controller.yaw += v447(v819 - Controller.yaw) * v821
					Controller.pitch = math.clamp(Controller.pitch + (v820 - Controller.pitch) * v821, -n4, n4)
				end
			end

			return
		end

		if t31.job or t32.killAura then
			return
		end

		if not t32.aimAssist and not t32.aimLock then
			return
		end

		local v822 = v462(math.max(v503() + 3, 6), t32.aimFov / 2)

		if not v822 then
			return
		end

		local v823, v824 = v443(v815, v813(v822, v815))

		if not v823 then
			return
		end

		if t32.aimLock then
			local pitch = math.clamp(v824, -n4, n4)

			Controller.yaw = v823
			Controller.pitch = pitch

			return
		end

		local v826 = 1 - (1 - math.clamp(t32.aimStrength / 100, 0.01, 1)) ^ (dt * 30)

		Controller.yaw += v447(v823 - Controller.yaw) * v826 * 0.35
		Controller.pitch = math.clamp(Controller.pitch + (v824 - Controller.pitch) * v826 * 0.35, -n4, n4)
	end))
end

do
	v377(LocalPlayer.Idled:Connect(function()
		if not t31.antiAfk then
			return
		end

		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)
	end))
end

v379(0.5, function()
	if t34.found then
		if t34.Settings then
			if t32.fovOn then
				v595("fov", t32.fovValue)
			else
				v597("fov")
			end

			if t32.fovLock then
				v595("fovEffects", 0)
			else
				v597("fovEffects")
			end

			if t32.noHurtTilt then
				v595("damageTilt", 0)
			else
				v597("damageTilt")
			end

			if t32.noBobbing then
				v595("viewBobbing", false)
			else
				v597("viewBobbing")
			end

			if t32.showHitboxes then
				v595("showHitboxes", true)
			else
				v597("showHitboxes")
			end

			return
		end
	end
end)

do
	local t51 = {
		Frostbite = "frost",
		Inferno = "inferno",
		Voidreaver = "void",
		Celestial = "celestial",
		Indoze = "indoze"
	}
	local t52 = {
		"sword",
		"axe",
		"spear",
		"mace",
		"armor",
		"elytra"
	}

	local function v829()
		local skin = t38.skin

		t38.skin = nil

		if skin and skin.char and skin.char.Parent then
			pcall(function()
				skin.char:SetAttribute("WSkins", skin.v)
			end)
		end
	end

	v379(1, function()
		local Character = LocalPlayer.Character
		local skinSet = t32.skinOn and t32.skinSet

		skinSet = skinSet and t51[t32.skinSet]

		if not Character or not skinSet then
			v829()

			return
		end

		if t38.skin and t38.skin.char ~= Character then
			t38.skin = nil
		end

		local t53 = {}

		for _, v in ipairs(t52) do
			t53[v] = skinSet
		end

		local json = HttpService:JSONEncode(t53)
		local attribute = Character:GetAttribute("WSkins")

		if attribute ~= json then
			if not t38.skin then
				t38.skin = {
					char = Character,
					v = attribute
				}
			end

			Character:SetAttribute("WSkins", json)
		end
	end)

	local t54 = {
		items = {}
	}

	local function v839()
		local v840 = type(gethui) == "function"

		return v840 and v378(gethui) or game:GetService("CoreGui")
	end
	local function v841(p301)
		for _, v in ipairs({
			"hl",
			"bb",
			"box"
		}) do
			if p301[v] then
				pcall(function()
					p301[v]:Destroy()
				end)
			end
		end

		if p301.line then
			pcall(function()
				p301.line:Remove()
			end)
		end
	end
	local function v844(p302)
		for k, item in pairs(t54.items) do
			if not p302 or not p302[k] then
				v841(item)
				t54.items[k] = nil
			end
		end
	end
	local function v847(p303)
		local v848 = t54.items[p303]

		if v848 then
			return v848
		end

		local BillboardGui = Instance.new("BillboardGui")

		BillboardGui.Size = UDim2.fromOffset(260, 40)
		BillboardGui.StudsOffset = Vector3.new(0, 4.4, 0)
		BillboardGui.AlwaysOnTop = true
		BillboardGui.MaxDistance = 5000
		BillboardGui.ResetOnSpawn = false

		local TextLabel = Instance.new("TextLabel")

		TextLabel.BackgroundTransparency = 1
		TextLabel.Size = UDim2.fromScale(1, 1)
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.TextSize = 13
		TextLabel.TextStrokeTransparency = 0.3
		TextLabel.TextWrapped = true
		TextLabel.Parent = BillboardGui
		BillboardGui.Parent = v839()

		local t55 = {
			bb = BillboardGui,
			label = TextLabel
		}

		t54.items[p303] = t55

		return t55
	end
	local function v852(p304)
		local PrimaryPart = p304.PrimaryPart

		if PrimaryPart and PrimaryPart.Parent then
			return PrimaryPart
		end

		return p304:FindFirstChild("HumanoidRootPart") or p304:FindFirstChild("Torso") or p304:FindFirstChildWhichIsA("BasePart", true)
	end
	local function v854()
		local t56 = {}

		for _, child in ipairs(Workspace:GetChildren()) do
			if child:IsA("Model") and child:GetAttribute("EntityId") and child ~= LocalPlayer.Character then
				t56[#t56 + 1] = child
			end
		end

		if t34.found then
			local ipairs_ = ipairs
			local v859 = v378(t34.World.models) or {}

			for _, v in ipairs_(v859) do
				if v ~= LocalPlayer.Character and not table.find(t56, v) then
					t56[#t56 + 1] = v
				end
			end
		end

		for _, player in ipairs(Players:GetPlayers()) do
			local Character = player.Character

			if player ~= LocalPlayer and Character and not table.find(t56, Character) and v852(Character) then
				t56[#t56 + 1] = Character
			end
		end

		return t56
	end
	local function v865(p305)
		local attribute = p305:GetAttribute("Held")

		if type(attribute) ~= "string" or attribute == "" then
			return nil
		end

		local ok, result = pcall(function()
			return HttpService:JSONDecode(attribute)
		end)
		local id = ok and type(result) == "table" and result.id or nil

		if type(id) ~= "string" then
			return nil
		end

		if t34.Items then
			local v870 = v378(t34.Items.displayName, result)

			if type(v870) == "string" and v870 ~= "" then
				return v870
			end
		end

		return id
	end

	v379(0.15, function()
		if not t32.espPlayers then
			if next(t54.items) then
				v844()
			end

			return
		end

		local CurrentCamera = Workspace.CurrentCamera
		local Position = CurrentCamera.CFrame.Position
		local BLOCK = t34.Config and t34.Config.BLOCK or 3
		local t57 = {}

		for _, v in ipairs(v854()) do
			if v:GetAttribute("Alive") ~= false and (t32.auraMobs or v428(v)) then
				local v877 = v852(v)

				if v877 then
					t57[#t57 + 1] = {
						model = v,
						part = v877,
						dist = (v877.Position - Position).Magnitude
					}
				end
			end
		end

		table.sort(t57, function(p306, p307)
			return p306.dist < p307.dist
		end)

		local t58 = {}

		for i, v in ipairs(t57) do
			local model = v.model
			local part = v.part

			t58[model] = true

			local v883 = v847(model)
			local v884 = v448(model)
			local t59 = { v435(model) }

			if t32.espDistance then
				t59[#t59 + 1] = "[" .. math.floor(v.dist / BLOCK) .. "m]"
			end

			if t32.espHealth and v884 then
				t59[#t59 + 1] = string.format("%.1f HP", v884)
			end

			local t60 = {}
			local attribute = model:GetAttribute("Using")

			if attribute == "shield" then
				t60[#t60 + 1] = "SHIELD"
			elseif attribute == "eat" or attribute == "drink" then
				t60[#t60 + 1] = "EATING"
			end

			if model:GetAttribute("Gliding") then
				t60[#t60 + 1] = "GLIDING"
			end

			if model:GetAttribute("Invisible") then
				t60[#t60 + 1] = "INVISIBLE"
			end

			if t32.ignoreFriends and v429(model) then
				t60[#t60 + 1] = "FRIEND"
			end

			local text = table.concat(t59, "  ")

			if #t60 > 0 then
				text ..= "  " .. table.concat(t60, " ")
			end

			if t32.espHeld then
				local v889 = v865(model)

				if v889 then
					text ..= "\n" .. v889
				end
			end

			local color3

			if model == t31.target then
				color3 = Color3.fromRGB(255, 60, 60)
			elseif t32.ignoreFriends and v429(model) then
				color3 = Color3.fromRGB(90, 230, 120)
			elseif v884 and v884 <= 8 then
				color3 = Color3.fromRGB(255, 180, 60)
			else
				color3 = Color3.fromRGB(150, 140, 255)
			end

			v883.bb.Adornee = part
			v883.label.Text = text
			v883.label.TextColor3 = color3

			if i <= 25 then
				if not v883.hl then
					local Highlight = Instance.new("Highlight")

					Highlight.FillTransparency = 0.8
					Highlight.OutlineTransparency = 0
					Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					Highlight.Parent = v839()
					v883.hl = Highlight
				end

				v883.hl.Adornee = model
				v883.hl.OutlineColor = color3
				v883.hl.FillColor = color3
			elseif v883.hl then
				pcall(function()
					v883.hl:Destroy()
				end)
				v883.hl = nil
			end

			if t32.espBoxes then
				if not v883.box then
					local BoxHandleAdornment = Instance.new("BoxHandleAdornment")

					BoxHandleAdornment.AlwaysOnTop = true
					BoxHandleAdornment.ZIndex = 5
					BoxHandleAdornment.Transparency = 0.75
					BoxHandleAdornment.Parent = v839()
					v883.box = BoxHandleAdornment
				end

				local ok, result, size = pcall(function()
					return model:GetBoundingBox()
				end)

				if ok then
					v883.box.Adornee = part
					v883.box.CFrame = part.CFrame:ToObjectSpace(result)
					v883.box.Size = size
					v883.box.Color3 = color3
				end
			elseif v883.box then
				pcall(function()
					v883.box:Destroy()
				end)
				v883.box = nil
			end

			if t32.espTracers and type(Drawing) == "table" then
				if Drawing.new then
					if not v883.line then
						local ok, line = pcall(Drawing.new, "Line")

						if ok then
							line.Thickness = 1.5
							line.Transparency = 1
							v883.line = line
						end
					end

					if not v883.line then
						continue
					end

					local v898, v899 = CurrentCamera:WorldToViewportPoint(part.Position)
					local ViewportSize = CurrentCamera.ViewportSize

					v883.line.From = Vector2.new(ViewportSize.X / 2, ViewportSize.Y)
					v883.line.To = Vector2.new(v898.X, v898.Y)
					v883.line.Color = color3
					v883.line.Visible = v899

					continue
				end
			end

			if v883.line then
				pcall(function()
					v883.line:Remove()
				end)
				v883.line = nil
			end
		end

		v844(t58)
	end)

	local t61 = {}

	local function v902()
		if t61.gui then
			return
		end

		local ScreenGui = Instance.new("ScreenGui")

		ScreenGui.Name = "NeoxTargetHud"
		ScreenGui.ResetOnSpawn = false
		ScreenGui.IgnoreGuiInset = true

		local Frame = Instance.new("Frame")

		Frame.AnchorPoint = Vector2.new(0.5, 0)
		Frame.Position = UDim2.new(0.5, 0, 0.62, 0)
		Frame.Size = UDim2.fromOffset(240, 62)
		Frame.BackgroundColor3 = Color3.fromRGB(18, 14, 30)
		Frame.BackgroundTransparency = 0.15
		Frame.BorderSizePixel = 0
		Frame.Parent = ScreenGui

		local UICorner = Instance.new("UICorner")

		UICorner.CornerRadius = UDim.new(0, 8)
		UICorner.Parent = Frame

		local UIStroke = Instance.new("UIStroke")

		UIStroke.Color = Color3.fromRGB(140, 110, 255)
		UIStroke.Thickness = 1
		UIStroke.Parent = Frame

		local TextLabel = Instance.new("TextLabel")

		TextLabel.BackgroundTransparency = 1
		TextLabel.Position = UDim2.fromOffset(12, 6)
		TextLabel.Size = UDim2.new(1, -24, 0, 18)
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.TextSize = 14
		TextLabel.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel.TextColor3 = Color3.fromRGB(235, 230, 255)
		TextLabel.Parent = Frame

		local Frame2 = Instance.new("Frame")

		Frame2.Position = UDim2.fromOffset(12, 28)
		Frame2.Size = UDim2.new(1, -24, 0, 8)
		Frame2.BackgroundColor3 = Color3.fromRGB(45, 38, 70)
		Frame2.BorderSizePixel = 0
		Frame2.Parent = Frame

		local Frame3 = Instance.new("Frame")

		Frame3.Size = UDim2.fromScale(1, 1)
		Frame3.BackgroundColor3 = Color3.fromRGB(100, 230, 160)
		Frame3.BorderSizePixel = 0
		Frame3.Parent = Frame2

		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Position = UDim2.fromOffset(12, 40)
		TextLabel2.Size = UDim2.new(1, -24, 0, 16)
		TextLabel2.Font = Enum.Font.Gotham
		TextLabel2.TextSize = 12
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel2.TextColor3 = Color3.fromRGB(190, 180, 225)
		TextLabel2.Parent = Frame
		ScreenGui.Parent = v839()
		t61.gui = ScreenGui
		t61.frame = Frame
		t61.name = TextLabel
		t61.bar = Frame3
		t61.info = TextLabel2
	end
	local function v911()
		if t61.gui then
			pcall(function()
				t61.gui:Destroy()
			end)
		end

		table.clear(t61)
	end

	v379(0.1, function()
		if not t32.targetHud then
			if t61.gui then
				v911()
			end

			return
		end

		local target = t31.target or t31.chasing

		if not target or not target.Parent or not t34.found or not v422() then
			if t61.frame then
				t61.frame.Visible = false
			end

			return
		end

		v902()
		t61.frame.Visible = true

		local v913 = v448(target) or 0
		local n13 = 20
		local v915 = v424(target)

		if v915 then
			n13 = tonumber(v915:GetAttribute("MaxHealth")) or 20
		end

		local v916 = math.clamp(v913 / n13, 0, 1)

		t61.name.Text = v435(target)
		t61.bar.Size = UDim2.fromScale(v916, 1)
		t61.bar.BackgroundColor3 = Color3.fromRGB(255, 80, 80):Lerp(Color3.fromRGB(100, 230, 160), v916)

		local v917 = t34.Controller.eye()
		local v918 = v378(t34.World.feet, target)
		local v919 = v917 and v918 and string.format("%.1fm", (v918 - v917).Magnitude) or "?"
		local v920 = v865(target)

		t61.info.Text = string.format("%.1f HP   %s", v913, v919) .. (v920 and "   " .. v920 or "")
	end)

	local t62 = {
		saved = nil
	}

	local function v922(p308)
		if p308 then
			if not t62.saved then
				t62.saved = {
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
			Lighting.Ambient = Color3.fromRGB(180, 180, 180)
			Lighting.OutdoorAmbient = Color3.fromRGB(180, 180, 180)
		elseif t62.saved then
			for k, v in pairs(t62.saved) do
				pcall(function()
					Lighting[k] = v
				end)
			end

			t62.saved = nil
		end
	end

	v379(1, function()
		if t32.fullBright then
			v922(true)
		end
	end)

	local function v925()
		return tonumber(LocalPlayer:GetAttribute("Kills")) or tonumber(LocalPlayer:GetAttribute("TotalKills"))
	end

	v379(2, function()
		if t31.startKills == nil and v925() then
			t31.startKills = v925()
		end
	end)

	local function v926()
		local function v927()
			if t34.found then
				return v381("Engine", t50.installed and "Hooked" or "Waiting", t50.installed and "good" or "warn")
			end

			return v381("Engine", "Hooking game modules...", "warn")
		end
		local function v928()
			if t34.found then
				return v381("Inventory Access", t34.invSend and "Ready" or "Hotbar only", t34.invSend and "good" or "warn")
			end

			return nil
		end
		local function v929()
			if t34.found then
				return v381("State", v422() and "In match" or "Menu / Dead", v422() and "good" or "muted")
			end

			return nil
		end
		local function v930()
			local target = t31.target

			if not target or not target.Parent then
				return v381("Target", "None", "muted")
			end

			local v932 = v448(target)

			return v381("Target", v435(target) .. (v932 and "  " .. math.ceil(v932) .. " HP" or ""), "bad")
		end
		local function v933()
			local chasing = t31.chasing

			if chasing and chasing.Parent and chasing ~= t31.target then
				return v381("Nearest Enemy", v435(chasing), "warn")
			end

			return nil
		end
		local function v935()
			local name = t31.job and t31.job.name or nil

			if not name and t31.lastJob then
				if os.clock() - t31.lastJobAt < 3 then
					name = t31.lastJob
				end
			end

			if name then
				return v381("Action", name, "info")
			end

			return nil
		end
		local function v937()
			if not t34.found or not v422() then
				return nil
			end

			local state = t34.Controller.state

			if state then
				return v381("Movement", (state.gliding and "Gliding" or state.onGround and "Ground" or "Air") .. string.format("  %.2f b/t", v554(state)), state.gliding and "info" or "muted")
			end

			return nil
		end
		local function v939()
			if t34.found and v422() then
				return v381("Health / Food", string.format("%.1f HP  /  %d", v541(), v542()), v541() <= 8 and "bad" or "good")
			end

			return nil
		end
		local function v940()
			if t34.found and v422() then
				return v381("Attack Charge", math.floor(v487() * 100) .. "%", v487() >= 0.9 and "good" or "warn")
			end

			return nil
		end
		local function v941()
			if t34.found then
				return v381("Reach", string.format("%.2f blocks", t34.Config.REACH or 3), t32.reach and "info" or "muted")
			end

			return nil
		end
		local function v942()
			local v943 = v925()

			if not v943 then
				return nil
			end

			local v944 = t31.startKills and v943 - t31.startKills or 0

			return v381("Kills", tostring(v943) .. "  (+" .. v944 .. " this session)", "money")
		end
		local function v945()
			return v381("Aura Swings", tostring(t31.hits))
		end

		return v382({
			v927,
			v928,
			v929,
			v930,
			v933,
			v935,
			v937,
			v939,
			v940,
			v941,
			v942,
			v945,
			function()
				return v381("Time", v383(os.clock() - t31.startAt), "muted")
			end
		})
	end
	local function v946()
		local Window = NX.Window

		return Window ~= nil and Window.Closed ~= true
	end
	local function v948(p309, p310)
		local t63 = {
			busy = false,
			at = 0,
			shown = nil,
			run = 0
		}

		local function v950()
			if t63.busy then
				if os.clock() - t63.at < 4 then
					return
				end
			end

			local now = os.clock()

			t63.busy = true
			t63.at = now
			t63.run += 1

			local run = t63.run

			task.spawn(function()
				local v953 = v378(p310)

				if run ~= t63.run then
					return
				end

				t63.busy = false

				if type(v953) == "string" and v953 ~= t63.shown then
					t63.shown = v953
					pcall(function()
						p309:SetText(v953)
					end)
				end
			end)
		end

		task.spawn(function()
			task.wait(0.2)
			v950()

			while t31.alive do
				task.wait(1)

				if v946() or not t63.shown then
					v950()
				end
			end
		end)
	end
	local function v954()
		t31.alive = false

		if t50.installed then
			local beforeTick = t34.Controller.beforeTick

			for i = #beforeTick, 1, -1 do
				if beforeTick[i] == v614 or beforeTick[i] == v798 then
					table.remove(beforeTick, i)
				end
			end

			if type(t34.Hands.onChanged) == "table" then
				local v957 = table.find(t34.Hands.onChanged, v801)

				if v957 then
					table.remove(t34.Hands.onChanged, v957)
				end
			end

			if t37.width then
				t34.World.width = t37.width
			end

			if t37.emit then
				t34.Net.emit = t37.emit
			end

			if t37.physTick then
				t34.Physics.tick = t37.physTick
			end

			if t37.reach then
				t34.Config.REACH = t37.reach
			end

			if t37.useMult then
				t34.Config.USE_MULT = t37.useMult
			end

			if t31.job then
				v602()
			end

			if t31.pressed then
				v496("attack", false)
			end

			if t31.savedYaw then
				v798()
			end

			v592()
		end

		for k in pairs(t38.options) do
			v597(k)
		end

		v829()
		pcall(v922, false)
		v844()
		v911()

		for _, v in ipairs(t33) do
			pcall(function()
				v:Disconnect()
			end)
		end

		table.clear(t33)
	end

	local v961 = v380("Updating...", "muted")

	local function v962(p311, p312, p313)
		local v963 = NX.card(p311, p312)
		local ok, result = pcall(p313, v963)

		if not ok then
			warn("[NEOX HUB] " .. p311 .. "/" .. p312 .. ": " .. tostring(result))
			pcall(function()
				v963:AddParagraph({
					Title = "This section hit an error",
					Content = tostring(result)
				})
			end)
		end
	end
	local function v966(p314)
		local function v967(p315)
			t32[p314] = p315
		end

		return v967
	end
	local function v968(p316)
		local function v969(p317)
			local v970 = p316

			t32[v970] = type(p317) == "table" and p317 or {}
		end

		return v969
	end
	local function v971()
		v962("Kill Aura", "Status", function(p318)
			v948(p318:AddParagraph({
				Title = "Live",
				Content = v961
			}), v926)
		end)
		v962("Kill Aura", "Kill Aura", function(p319)
			p319:AddToggle("KillAura", {
				Text = "Kill Aura",
				Callback = v966("killAura")
			})
			p319:AddSlider("AuraRange", {
				Text = "Aura Range (blocks)",
				Min = 2,
				Max = 3.7,
				Default = 3,
				Rounding = 2,
				Callback = v966("auraRange")
			})
			p319:AddSlider("AuraFov", {
				Text = "Aura Angle (degrees)",
				Min = 30,
				Max = 360,
				Default = 360,
				Callback = v966("auraFov")
			})
			p319:AddSlider("AuraTurn", {
				Text = "Turn Speed (100 = instant)",
				Min = 10,
				Max = 100,
				Default = 100,
				Callback = v966("auraTurnSpeed")
			})
			p319:AddToggle("AuraSilent", {
				Text = "Silent Aim",
				Callback = v966("auraSilent")
			})
			p319:AddToggle("AuraSpam", {
				Text = "Spam Hits (Ignore Charge)",
				Callback = v966("auraSpam")
			})
			p319:AddSlider("AuraCharge", {
				Text = "Hit At Charge (%)",
				Min = 50,
				Max = 100,
				Default = 92,
				Callback = function(p320)
					t32.auraCharge = (tonumber(p320) or 92) / 100
				end
			})
		end)
		v962("Kill Aura", "Targets", function(p321)
			p321:AddDropdown("AuraPriority", {
				Text = "Target Priority",
				Values = {
					"Nearest",
					"Lowest Health",
					"Crosshair"
				},
				Callback = function(p322)
					t32.auraPriority = p322 or "Nearest"
				end
			})
			p321:AddToggle("SwitchTargets", {
				Text = "Switch Between Targets",
				Callback = v966("switchTargets")
			})
			p321:AddToggle("AuraMobs", {
				Text = "Also Hit Mobs And Dummies",
				Callback = v966("auraMobs")
			})
			p321:AddToggle("IgnoreFriends", {
				Text = "Ignore Roblox Friends",
				Callback = v966("ignoreFriends")
			})
		end)
		v962("Aim", "Aim", function(p323)
			p323:AddToggle("TriggerBot", {
				Text = "Trigger Bot",
				Callback = v966("triggerBot")
			})
			p323:AddToggle("AimAssist", {
				Text = "Aim Assist",
				Callback = v966("aimAssist")
			})
			p323:AddToggle("AimLock", {
				Text = "Aimbot (Hard Lock)",
				Callback = v966("aimLock")
			})

			local function v972(p324)
				t32.aimPart = p324 or "Closest"
			end

			p323:AddDropdown("AimPart", {
				Text = "Aim At",
				Values = {
					"Closest",
					"Head",
					"Body"
				},
				Callback = v972
			})
			p323:AddSlider("AimStrength", {
				Text = "Aim Strength",
				Min = 5,
				Max = 100,
				Default = 35,
				Callback = v966("aimStrength")
			})
			p323:AddSlider("AimFov", {
				Text = "Aim FOV (degrees)",
				Min = 10,
				Max = 360,
				Default = 60,
				Callback = v966("aimFov")
			})
		end)
		v962("Reach", "Reach & Hitbox", function(p325)
			p325:AddToggle("Reach", {
				Text = "Reach",
				Callback = v966("reach")
			})
			p325:AddSlider("ReachValue", {
				Text = "Reach (blocks)",
				Min = 3,
				Max = 3.7,
				Default = 3.5,
				Rounding = 2,
				Callback = v966("reachValue")
			})
			p325:AddToggle("Hitbox", {
				Text = "Hitbox Expander",
				Callback = v966("hitbox")
			})
			p325:AddSlider("HitboxValue", {
				Text = "Extra Width (blocks)",
				Min = 0.1,
				Max = 0.6,
				Default = 0.3,
				Rounding = 2,
				Callback = v966("hitboxValue")
			})
		end)
		v962("Weapons", "Weapon Swap", function(p326)
			p326:AddToggle("AutoWeapon", {
				Text = "Auto Switch To Best Weapon",
				Callback = v966("autoWeapon")
			})
			p326:AddToggle("SwapHit", {
				Text = "Swap Hit (Hit Harder With Sword Charge)",
				Callback = v966("swapHit")
			})
			p326:AddDropdown("SwapWeapon", {
				Text = "Swap Hit Weapon",
				Values = {
					"Best Damage",
					"Mace",
					"Axe"
				},
				Callback = function(p327)
					t32.swapWeapon = p327 or "Best Damage"
				end
			})
		end)
		v962("Weapons", "Shields", function(p328)
			p328:AddToggle("ShieldBreak", {
				Text = "Auto Axe Shield Breaker",
				Callback = v966("shieldBreak")
			})
			p328:AddToggle("WaitShields", {
				Text = "Don't Waste Hits On Shields",
				Callback = v966("waitShields")
			})
		end)
		v962("Mace", "Mace", function(p329)
			p329:AddToggle("MaceSmash", {
				Text = "Smash Hits While Falling",
				Callback = v966("maceSmash")
			})
			p329:AddToggle("MaceSwap", {
				Text = "Auto Swap To Mace When Falling",
				Callback = v966("maceSwap")
			})
			p329:AddToggle("MaceCombo", {
				Text = "Wind Charge Mace Combo",
				Callback = v966("maceCombo")
			})
		end)
		v962("Spear", "Spear", function(p330)
			p330:AddToggle("AutoSpear", {
				Text = "Auto Spear Jab (Long Reach)",
				Callback = v966("autoSpear")
			})
			p330:AddSlider("SpearRange", {
				Text = "Spear Range (blocks)",
				Min = 3,
				Max = 4.45,
				Default = 4.4,
				Rounding = 2,
				Callback = v966("spearRange")
			})
			p330:AddToggle("SpearLunge", {
				Text = "Auto Spear Charge When Rushing",
				Callback = v966("spearLunge")
			})
		end)
		v962("Ranged", "Bow", function(p331)
			p331:AddToggle("BowAim", {
				Text = "Bow And Trident Aimbot",
				Callback = v966("bowAim")
			})
			p331:AddToggle("AutoBow", {
				Text = "Auto Bow",
				Callback = v966("autoBow")
			})
			p331:AddToggle("AutoCrossbow", {
				Text = "Auto Crossbow (Load And Fire)",
				Callback = v966("autoCrossbow")
			})
			p331:AddSlider("BowRange", {
				Text = "Max Shot Range (blocks)",
				Min = 10,
				Max = 80,
				Default = 40,
				Callback = v966("bowRange")
			})
		end)
		v962("Combo", "Combo", function(p332)
			p332:AddToggle("Criticals", {
				Text = "Critical Jump Hits",
				Callback = v966("criticals")
			})
			p332:AddToggle("WTap", {
				Text = "W-Tap (Extra Knockback)",
				Callback = v966("wTap")
			})
			p332:AddToggle("HitAndRun", {
				Text = "Auto Back And Forth",
				Callback = v966("hitAndRun")
			})
			p332:AddToggle("AutoDodge", {
				Text = "Auto Dodge",
				Callback = v966("autoDodge")
			})
			p332:AddToggle("TargetStrafe", {
				Text = "Target Strafe",
				Callback = v966("targetStrafe")
			})
		end)
		v962("Traps", "Cobwebs", function(p333)
			p333:AddToggle("AutoWeb", {
				Text = "Auto Web Enemies",
				Callback = v966("autoWeb")
			})
			p333:AddSlider("WebRange", {
				Text = "Web Range (blocks)",
				Min = 2,
				Max = 4.5,
				Default = 4,
				Rounding = 1,
				Callback = v966("webRange")
			})
		end)
		v962("Knockback", "Knockback", function(p334)
			p334:AddToggle("AntiKb", {
				Text = "Anti Knockback",
				Callback = v966("antiKb")
			})
			p334:AddSlider("KbPercent", {
				Text = "Knockback Taken (%)",
				Min = 0,
				Max = 100,
				Default = 0,
				Callback = v966("kbPercent")
			})
			p334:AddToggle("KeepSprint", {
				Text = "Keep Sprint On Hit",
				Callback = v966("keepSprint")
			})
		end)
		v962("Player", "Movement", function(p335)
			p335:AddToggle("AutoSprint", {
				Text = "Auto Sprint",
				Callback = v966("autoSprint")
			})
			p335:AddToggle("AutoJump", {
				Text = "Auto Jump",
				Callback = v966("autoJump")
			})
			p335:AddToggle("NoFall", {
				Text = "No Fall Damage",
				Callback = v966("noFall")
			})
			p335:AddToggle("NoSlow", {
				Text = "No Slowdown While Eating",
				Callback = v966("noSlow")
			})
		end)
		v962("Elytra", "Elytra", function(p336)
			p336:AddToggle("AutoElytra", {
				Text = "Auto Open Elytra When Falling",
				Callback = v966("autoElytra")
			})
			p336:AddToggle("AutoRockets", {
				Text = "Auto Rockets While Gliding",
				Callback = v966("autoRockets")
			})
			p336:AddSlider("RocketSpeed", {
				Text = "Boost Below Speed",
				Min = 0.4,
				Max = 2.5,
				Default = 1.2,
				Rounding = 1,
				Callback = v966("rocketSpeed")
			})
		end)
		v962("Auto Chase", "Auto Chase", function(p337)
			p337:AddToggle("AutoChase", {
				Text = "Auto Chase Nearest Enemy",
				Callback = v966("autoChase")
			})
			p337:AddSlider("ChaseRange", {
				Text = "Chase Range (blocks)",
				Min = 8,
				Max = 120,
				Default = 40,
				Callback = v966("chaseRange")
			})
			p337:AddToggle("AutoJumpChase", {
				Text = "Sprint Jump While Chasing",
				Callback = v966("autoJumpChase")
			})
			p337:AddToggle("ChaseElytra", {
				Text = "Fly With Elytra For Long Chases",
				Callback = v966("chaseElytra")
			})
			p337:AddToggle("AutoPearl", {
				Text = "Auto Pearl Toward Enemy",
				Callback = v966("autoPearl")
			})
			p337:AddSlider("PearlMin", {
				Text = "Pearl When Farther Than (blocks)",
				Min = 10,
				Max = 60,
				Default = 20,
				Callback = v966("pearlMin")
			})
		end)
		v962("Clutch", "Water Clutch", function(p338)
			p338:AddToggle("WaterClutch", {
				Text = "Auto Water Bucket Clutch",
				Callback = v966("waterClutch")
			})
			p338:AddSlider("ClutchMin", {
				Text = "Clutch Falls Higher Than (blocks)",
				Min = 4,
				Max = 30,
				Default = 5,
				Callback = v966("clutchMin")
			})
			p338:AddToggle("PickupWater", {
				Text = "Pick The Water Back Up",
				Callback = v966("pickupWater")
			})
		end)
		v962("Clutch", "Escape", function(p339)
			p339:AddToggle("AutoEscape", {
				Text = "Pearl Away When Low",
				Callback = v966("autoEscape")
			})
			p339:AddSlider("EscapeHealth", {
				Text = "Escape Below Health",
				Min = 2,
				Max = 14,
				Default = 6,
				Callback = v966("escapeHealth")
			})
		end)
		v962("Healing", "Healing", function(p340)
			p340:AddToggle("AutoGapple", {
				Text = "Auto Eat Golden Apple",
				Callback = v966("autoGapple")
			})
			p340:AddSlider("GappleHealth", {
				Text = "Eat Golden Apple Below Health",
				Min = 2,
				Max = 18,
				Default = 10,
				Callback = v966("gappleHealth")
			})
			p340:AddToggle("AutoHealPotion", {
				Text = "Auto Healing Potion",
				Callback = v966("autoHealPotion")
			})
			p340:AddSlider("PotionHealth", {
				Text = "Use Potion Below Health",
				Min = 2,
				Max = 18,
				Default = 8,
				Callback = v966("potionHealth")
			})
			p340:AddToggle("AutoEat", {
				Text = "Auto Eat Food",
				Callback = v966("autoEat")
			})
			p340:AddSlider("EatAt", {
				Text = "Eat At Hunger",
				Min = 4,
				Max = 19,
				Default = 14,
				Callback = v966("eatAt")
			})
		end)
		v962("Buffs", "Potion Buffs", function(p341)
			p341:AddDropdown("Buffs", {
				Text = "Keep These Effects Up",
				Values = t45,
				Multi = true,
				Callback = v968("buffs")
			})
			p341:AddToggle("BuffsCombat", {
				Text = "Only When Enemies Are Near",
				Callback = v966("buffsCombat")
			})
		end)
		v962("Inventory", "Inventory", function(p342)
			p342:AddToggle("AutoTotem", {
				Text = "Auto Totem",
				Callback = v966("autoTotem")
			})
			p342:AddToggle("AutoArmor", {
				Text = "Auto Armor",
				Callback = v966("autoArmor")
			})
			p342:AddToggle("AutoRefill", {
				Text = "Auto Refill Hotbar",
				Callback = v966("autoRefill")
			})
			p342:AddDropdown("Stock", {
				Text = "Auto Hotbar (Keep In Hotbar)",
				Values = t44,
				Multi = true,
				Callback = v968("stock")
			})
		end)
		v962("ESP", "ESP", function(p343)
			p343:AddToggle("EspPlayers", {
				Text = "Player ESP",
				Callback = v966("espPlayers")
			})
			p343:AddToggle("EspDistance", {
				Text = "Show Distance",
				Callback = v966("espDistance")
			})
			p343:AddToggle("EspHealth", {
				Text = "Show Health",
				Callback = v966("espHealth")
			})
			p343:AddToggle("EspHeld", {
				Text = "Show Held Item",
				Callback = v966("espHeld")
			})
			p343:AddToggle("EspBoxes", {
				Text = "Boxes",
				Callback = v966("espBoxes")
			})
			p343:AddToggle("EspTracers", {
				Text = "Tracers",
				Callback = v966("espTracers")
			})
		end)
		v962("ESP", "Target HUD", function(p344)
			p344:AddToggle("TargetHud", {
				Text = "Target HUD",
				Callback = v966("targetHud")
			})
		end)
		v962("Camera", "Camera", function(p345)
			p345:AddToggle("FovOn", {
				Text = "FOV Override",
				Callback = v966("fovOn")
			})
			p345:AddSlider("FovValue", {
				Text = "Field Of View",
				Min = 30,
				Max = 120,
				Default = 90,
				Callback = v966("fovValue")
			})
			p345:AddToggle("FovLock", {
				Text = "FOV Lock (No Sprint Zoom)",
				Callback = v966("fovLock")
			})
			p345:AddToggle("NoHurtTilt", {
				Text = "No Hurt Camera Shake",
				Callback = v966("noHurtTilt")
			})
			p345:AddToggle("NoBobbing", {
				Text = "No View Bobbing",
				Callback = v966("noBobbing")
			})
			p345:AddToggle("ShowHitboxes", {
				Text = "Show Hitboxes",
				Callback = v966("showHitboxes")
			})
		end)
		v962("Skins", "Weapon Skins", function(p346)
			p346:AddToggle("SkinOn", {
				Text = "Weapon Skin (Only You See It)",
				Callback = v966("skinOn")
			})
			p346:AddDropdown("SkinSet", {
				Text = "Skin",
				Values = {
					"Frostbite",
					"Inferno",
					"Voidreaver",
					"Celestial",
					"Indoze"
				},
				Callback = function(p347)
					t32.skinSet = p347
				end
			})
		end)
		v962("World", "World", function(p348)
			p348:AddToggle("FullBright", {
				Text = "Full Bright",
				Callback = function(p349)
					t32.fullBright = p349
					v922(p349)
				end
			})
		end)
		v962("Misc", "Utility", function(p350)
			p350:AddToggle("AntiAfk", {
				Text = "Anti AFK",
				Callback = function(p351)
					t31.antiAfk = p351
				end
			})
			p350:AddButton({
				Text = "Re-Hook Game",
				Func = function()
					t34.found = false
					t34.triedAt = 0

					local v973 = v385()

					if v973 then
						v803()
					end

					NX.notify("Engine", v973 and "Game modules hooked." or "Could not find the game modules yet.", 3)
				end
			})
		end)
	end

	table.insert(NX.unloadHooks, v954)
	v362:CreateWindow({
		OnUnlocked = v971
	})
end