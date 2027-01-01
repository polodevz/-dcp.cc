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

if game.PlaceId == 77900175935766 then
	task.spawn(function()
		for i = 1, 20 do
			if not pcall(function()
				game:GetService("StarterGui"):SetCore("SendNotification", {
					Title = "NEOX HUB",
					Text = "You're in the lobby. Join a match and run the script there.",
					Duration = 10
				})
			end) then
				task.wait(0.5)

				continue
			end

			break
		end
	end)

	return
end

local function v5()
	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local UserInputService = game:GetService("UserInputService")
	local HttpService = game:GetService("HttpService")
	local LocalPlayer = Players.LocalPlayer
	local ok, result = pcall(function()
		return getgenv()
	end)
	local _G_ = ok and type(result) == "table" and result or _G

	if type(_G_.NEOX_SYI_Unload) == "function" then
		pcall(_G_.NEOX_SYI_Unload)
	end

	local t1 = {
		TITLE = "NEOX HUB - Survive Your Ideas",
		LOGO = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
		DIR = "NEOX HUB/Survive Your Ideas",
		Registry = {},
		Toggles = {},
		pickers = {},
		connections = {},
		unloadHooks = {},
		alerts = true,
		alive = true
	}
	local v15 = typeof(readfile) == "function" and typeof(writefile) == "function" and typeof(isfile) == "function" and typeof(isfolder) == "function" and typeof(makefolder) == "function"

	local function v16(p1)
		if not v15 then
			return
		end

		pcall(function()
			if not isfolder("NeoxHub") then
				makefolder("NeoxHub")
			end

			writefile("NeoxHub/WindUI.lua", p1)
		end)
	end
	local function v17(p2)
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

	if v15 then
		pcall(function()
			if isfile("NeoxHub/WindUI.lua") then
				lua = readfile("NeoxHub/WindUI.lua")
			end
		end)
	end

	local v22 = v17(lua)

	if v22 then
		task.spawn(function()
			task.wait(15)

			local ok2, result2 = pcall(function()
				return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
			end)

			if ok2 and type(result2) == "string" and #result2 > 10000 then
				if result2 ~= lua then
					v16(result2)
				end
			end
		end)
	else
		local v25

		for i = 1, 4 do
			local ok2, result2 = pcall(function()
				return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
			end)
			local v29 = ok2 and v17(result2) or nil

			if v29 then
				v22 = v29
				v16(result2)

				break
			end

			v25 = ok2 and "bad source" or result2

			if i < 4 then
				task.wait(2)
			end
		end

		if not v22 then
			error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v25), 0)
		end
	end

	t1.WindUI = v22
	pcall(function()
		v22:AddTheme({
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
			"Survival",
			"shield-check",
			"Main"
		},
		{
			"Money",
			"badge-dollar-sign",
			"Main"
		},
		{
			"Writer",
			"pencil-line",
			"Main"
		},
		{
			"Combat",
			"swords",
			"Main"
		},
		{
			"Player",
			"person-standing",
			"Character"
		},
		{
			"Visuals",
			"eye",
			"Character"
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
		Fly = true,
		Noclip = true,
		SkyPlatform = true,
		AimLock = true,
		AutoAttack = true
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
		Survival = {
			{
				"Status",
				"activity",
				true
			},
			{
				"Dodging",
				"cloud-lightning",
				true
			},
			{
				"Protection",
				"shield",
				true
			},
			{
				"Auto Items",
				"heart-pulse",
				true
			}
		},
		Money = {
			{
				"Cash",
				"banknote",
				true
			},
			{
				"Item Spins",
				"dices",
				true
			},
			{
				"Diary Rewards",
				"notebook-pen",
				true
			}
		},
		Writer = {
			{
				"Writer Info",
				"info",
				true
			},
			{
				"Auto Write",
				"pen-tool",
				true
			},
			{
				"Word Finder",
				"book-open",
				true
			}
		},
		Combat = { {
			"Fighting",
			"crosshair",
			true
		} },
		Player = {
			{
				"Movement",
				"move",
				true
			},
			{
				"Flight",
				"plane",
				true
			}
		},
		Visuals = { {
			"ESP",
			"scan-eye",
			true
		} },
		Misc = {
			{
				"AFK & Server",
				"server",
				true
			},
			{
				"Performance",
				"gauge",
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

	local function v42(p4)
		if p4.obj then
			return p4.obj
		end

		local Misc = t1.tabs[p4.tabName] or t1.tabs.Misc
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
				return Misc:Section({
					Title = p4.header,
					Icon = p5,
					Box = true,
					BoxBorder = true,
					Opened = v44.opened,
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

		local icon = v44.icon and v45(v44.icon) or v45(nil)

		if icon then
			pcall(function()
				icon.ElementFrame.LayoutOrder = v44.order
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
			local v51 = v42(p6)
			local v52 = v51[v](v51, p7)

			if v == "Button" then
				pcall(function()
					local ButtonIcon = v52.UIElements and v52.UIElements.ButtonIcon

					if ButtonIcon then
						ButtonIcon.Visible = false
					end
				end)
			end

			return v52
		end
	end

	t1.section = function(p8, p9)
		if not t1.tabs[p8] then
			p8 = "Misc"
		end

		local v54 = p8 .. "/" .. p9
		local obj = t1.boxes[v54]

		if not obj then
			obj = setmetatable({
				tabName = p8,
				header = p9
			}, t7)
			t1.boxes[v54] = obj
		end

		return obj
	end

	local u56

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

		local v59 = tostring(p11 or "")

		if v59 == "" or not t1.alerts and not p13 then
			return
		end

		pcall(function()
			v22:Notify({
				Title = tostring(p10 or "NEOX HUB"),
				Content = v59,
				Duration = tonumber(p12) or 4,
				Icon = "bell"
			})
		end)
	end

	t1.notify = notify
	t8.Notify = function(p14, p15, p16, p17)
		notify("NEOX HUB", p16, p17)
	end
	t8.T = function(p18, p19)
		return p19
	end

	local function v60(p20)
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
	local function v64(p21, p22)
		local t10 = {}
		local v66 = p22 or {}

		for _, v in ipairs(v66) do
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
	local function v71(p23, p24)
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
	local function v74(p25, p26)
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
			local v81 = p28 == true

			if not v74(p27, v81) then
				v81 = false
			end

			p27.building = true
			pcall(function()
				p27.element:Set(v81)
			end)
			p27.building = false

			if p27.Value ~= v81 or not p27.Initialized then
				p27.Initialized = true
				v71(p27, v81)
			end
		elseif Type == "Slider" then
			local v82 = math.clamp(tonumber(p28) or p27.Default, p27.Min, p27.Max)

			p27.building = true
			pcall(function()
				p27.element:Set(v82)
			end)
			p27.building = false
			v71(p27, v82)
		elseif Type == "Dropdown" then
			if p27.Multi then
				local v83 = v60(p28)

				p27.building = true

				local function v84()
					p27.element:Select(v64(v83, p27.Values))
				end

				pcall(v84)
				p27.building = false
				v71(p27, v83)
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
				v71(p27, p28)
			end
		else
			local v85 = tostring(p28 or "")

			p27.building = true
			pcall(function()
				p27.element:Set(v85)
			end)
			p27.building = false
			v71(p27, v85)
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
				local element = p29.element
				local v87 = element
				local Select = element.Select

				Select(v87, v64(p29.Value or {}, p29.Values))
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
	t11.Refresh = t11.SetValues

	local function addGuard(p31, p32)
		table.insert(p31.Guards, p32)

		return p31
	end

	t11.AddGuard = addGuard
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

		p36.picker = {
			text = p36.title .. " Key",
			default = type(p38) == "table" and p38.Default or nil,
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
			v71(p39, false)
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

			if box.count <= 0 then
				if box.obj and box.obj ~= t1.tabs[box.tabName] then
					pcall(function()
						box.obj:Destroy()
					end)
				end
			end
		end

		if t1.Registry[p39.Idx] then
			t1.Registry[p39.Idx] = nil

			local v92 = table.find(t1.order, p39.Idx)

			if v92 then
				table.remove(t1.order, v92)
			end
		end

		if p39.picker then
			local v93 = table.find(t1.pickers, p39.picker)

			if v93 then
				table.remove(t1.pickers, v93)
			end

			p39.picker = nil
		end
	end

	local function v94(p40, p41, p42, p43, p44)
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
		local v98 = p47 or {}
		local obj = setmetatable({
			Value = false,
			Callback = v98.Callback,
			building = true,
			title = title(v98.Text),
			Initialized = true
		}, t11)

		v94(obj, "Toggle", p46, false, v98.NoSave)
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
					if not v74(obj, true) then
						obj.building = true
						pcall(function()
							obj.element:Set(false)
						end)
						obj.building = false
						obj.Value = false

						return
					end
				end

				v71(obj, value)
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
		local v101 = p51 or {}
		local v102 = tonumber(v101.Min) or 0
		local v103 = tonumber(v101.Max) or 100
		local v104 = math.clamp(tonumber(v101.Default) or v102, v102, v103)
		local v105 = tonumber(v101.Rounding) or 0
		local v106 = v105 > 0 and 10 ^ (-v105) or 1
		local obj = setmetatable({
			Value = v104,
			Min = v102,
			Max = v103,
			Callback = v101.Callback,
			building = true,
			title = title(v101.Text)
		}, t11)

		v94(obj, "Slider", p50, v104, v101.NoSave)
		obj.element = p49.tab:Slider({
			Title = obj.title,
			Step = v106,
			Value = {
				Min = v102,
				Max = v103,
				Default = v104
			},
			Callback = function(p52)
				local v108 = tonumber(p52) or v104
				local v109

				if v105 > 0 then
					local v110 = 10 ^ v105

					v109 = math.floor(v108 * v110 + 0.5) / v110
				else
					v109 = math.floor(v108 + 0.5)
				end

				v71(obj, v109)
			end
		})
		obj.building = false
		obj.box = p49.tab
		p49.tab.count = (p49.tab.count or 0) + 1

		return obj
	end
	t12.AddDropdown = function(p53, p54, p55)
		local v111 = p55
		local v112 = v111 or {}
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
		}, t11)

		v94(obj, "Dropdown", p54, v114 and v64(v115, Values) or v115, v112.NoSave)

		local tab = p53.tab
		local v118 = tab
		local Dropdown = tab.Dropdown
		local t13 = {
			Title = obj.title,
			Values = Values,
			Value = v114 and v64(v115, Values) or v115,
			Multi = v114,
			AllowNone = v114 or nil
		}
		local searchBarEnabled = v112.Searchable == true or #Values > 10

		t13.SearchBarEnabled = searchBarEnabled or nil
		t13.Callback = function(p56)
			if v114 then
				v71(obj, v60(p56))
			else
				if type(p56) == "table" then
					p56 = p56.Title or p56[1]
				end

				v71(obj, p56)
			end
		end
		obj.element = Dropdown(v118, t13)
		obj.building = false
		obj.box = p53.tab
		p53.tab.count = (p53.tab.count or 0) + 1

		return obj
	end
	t12.AddInput = function(p57, p58, p59)
		local v122 = p59 or {}
		local v123 = tostring(v122.Default or "")
		local obj = setmetatable({
			Value = v123,
			Callback = v122.Callback,
			building = true,
			title = title(v122.Text)
		}, t11)

		v94(obj, "Input", p58, v123, v122.NoSave)
		obj.element = p57.tab:Input({
			Title = obj.title,
			Value = v123,
			Placeholder = v122.Placeholder or v122.Numeric and "Number" or "",
			Callback = function(p60)
				local v125 = p60
				local v126 = tostring(v125 or "")

				if v122.Numeric and v126 ~= "" and not tonumber(v126) then
					return
				end

				v71(obj, v126)
			end
		})
		obj.building = false
		obj.box = p57.tab
		p57.tab.count = (p57.tab.count or 0) + 1

		return obj
	end

	local function v127(p61, p62)
		local v128 = p62 or {}

		p61.tab.count = (p61.tab.count or 0) + 1

		local v129 = title(v128.Text)
		local Func = v128.Func or v128.Callback

		pcall(function()
			p61.tab:Button({
				Title = v129,
				Callback = function()
					if type(Func) ~= "function" then
						return
					end

					local ok2, result2 = pcall(Func)

					if not ok2 then
						warn("[NEOX HUB] " .. v129 .. ": " .. tostring(result2))
					end
				end
			})
		end)

		return setmetatable({}, {
			__index = {
				AddButton = function(p63, p64)
					return v127(p61, p64)
				end
			}
		})
	end

	t12.AddButton = function(p65, p66)
		return v127(p65, p66)
	end
	t12.AddParagraph = function(p67, p68)
		local v133 = p68 or {}
		local u134
		local desc = tostring(v133.Content or v133.Desc or "")

		p67.tab.count = (p67.tab.count or 0) + 1
		pcall(function()
			local tab = p67.tab
			local v137 = tab
			local Paragraph = tab.Paragraph
			local t14 = {
				Title = tostring(v133.Title or ""),
				Desc = desc
			}

			u134 = Paragraph(v137, t14)
		end)

		local function v140(p69)
			local v141 = tostring(p69)

			if u134 then
				if v141 ~= desc then
					desc = v141
					pcall(function()
						u134:SetDesc(v141)
					end)

					return
				end
			end
		end

		return {
			SetText = function(p70, p71)
				v140(p71)
			end,
			SetDesc = function(p72, p73)
				v140(p73)
			end,
			SetTitle = function(p74, p75)
				if u134 then
					pcall(function()
						u134:SetTitle(tostring(p75))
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

	local function v142(p78)
		local v143 = t3[tostring(p78)]

		if v143 then
			return v143[1], v143[2]
		end

		return "Misc", title(p78)
	end

	t1.card = function(p79, p80)
		return setmetatable({
			tab = t1.section(p79, p80)
		}, t12)
	end

	local t15 = {}

	t15.__index = t15
	t15.AddLeftGroupbox = function(p81, p82)
		local v145, v146 = v142(p82)

		return t1.card(v145, v146)
	end
	t15.AddRightGroupbox = t15.AddLeftGroupbox

	local t16 = {}

	t16.__index = t16

	local function addTabSection()
	end

	t16.AddTabSection = addTabSection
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

			local v153 = Api.HookMetamethod(proxy, "__index", function()
				return "hooked"
			end)
			local v154 = type(v153) == "function" and proxy.probe == "hooked" and v153(proxy, "probe") == "plain"

			return v154
		end,
		Connections = function()
			if not compat.Api.GetConnections then
				return false
			end

			local BindableEvent = Instance.new("BindableEvent")
			local n2 = 0

			local function v157()
				n2 += 1
			end

			local connection = BindableEvent.Event:Connect(v157)
			local v159, v160, v161 = ipairs(compat.Api.GetConnections(BindableEvent.Event))
			local v162 = geniter(v159, v160, v161)

			while true do
				local v163 = table.pack(v162())

				if not v163[1] then
					break
				end

				local v164 = v163[3]

				if v164.Function == v157 then
					local exitTo

					repeat
						pcall(v164.Fire, v164)
						exitTo = nil

						while true do
							local v166 = table.pack(v162())

							if v166[1] then
								v164 = v166[3]

								if v164.Function == v157 then
									exitTo = 1

									break
								end
							else
								break
							end
						end
					until exitTo ~= 1

					connection:Disconnect()
					BindableEvent:Destroy()

					return n2 == 1
				end
			end

			connection:Disconnect()
			BindableEvent:Destroy()

			return n2 == 1
		end
	}

	compat.Caps = setmetatable({}, {
		__index = function(p83, p84)
			local v167 = t17[p84]

			if not v167 then
				return nil
			end

			local thread = coroutine.create(v167)
			local v169, v170 = coroutine.resume(thread)
			local v171 = v169 and coroutine.status(thread) == "dead" and v170 == true

			if coroutine.status(thread) == "suspended" then
				pcall(coroutine.close, thread)
			end

			rawset(p83, p84, v171)

			return v171
		end
	})
	compat.Has = function(p85)
		local v172 = type(p85) == "table" and p85 or { p85 }

		for _, v in ipairs(v172) do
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

		local u175 = p88

		pcall(function()
			local v176 = compat.Api.NewCClosure(p88)

			if type(v176) == "function" then
				u175 = v176
			end
		end)

		local ok2, result2 = pcall(compat.Api.HookMetamethod, p86, p87, u175)

		if not ok2 or type(result2) ~= "function" then
			return nil
		end

		local function v179()
			compat.Api.HookMetamethod(p86, p87, result2)
		end

		table.insert(compat.Restores, v179)

		local function v180()
			local v181 = table.find(compat.Restores, v179)

			if not v181 then
				return
			end

			table.remove(compat.Restores, v181)
			pcall(v179)
		end

		return result2, v180
	end

	local function restoreAll()
		for i = #compat.Restores, 1, -1 do
			pcall(compat.Restores[i])
		end

		table.clear(compat.Restores)
	end

	compat.RestoreAll = restoreAll

	local function v184(p89)
		if type(p89) == "string" then
			return t8.Options[p89]
		end

		return p89
	end

	compat.NeedCap = function(p90, p91)
		local v185 = v184(p90)

		if type(v185) == "table" then
			if v185.Hide then
				if not compat.Has(p91) then
					v185:Hide()
				end
			end
		end
	end
	compat.Block = function(p92)
		local v186 = v184(p92)

		if type(v186) == "table" then
			if v186.Hide then
				v186:Hide()
			end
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
		u56 = v22:CreateWindow({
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
		t1.Window = u56
		pcall(function()
			u56:SetToggleKey(Enum.KeyCode.Q)
		end)
		pcall(function()
			v22:SetNotificationLower(true)
		end)

		local t18 = {}

		for _, v in ipairs(t2) do
			local v192 = v[3]
			local v193 = u56

			if v192 then
				if t18[v192] == nil then
					local ok2, result2 = pcall(function()
						return u56:Section({
							Title = v192,
							Opened = true
						})
					end)

					t18[v192] = ok2 and type(result2) == "table" and type(result2.Tab) == "function" and result2 or false
				end

				v193 = t18[v192] or u56
			end

			local ok2, result2 = pcall(function()
				return v193:Tab({
					Title = v[1],
					Icon = v[2]
				})
			end)

			if not ok2 or type(result2) ~= "table" then
				ok2, result2 = pcall(function()
					return v193:Tab({
						Title = v[1]
					})
				end)
			end

			if not ok2 or type(result2) ~= "table" then
				result2 = u56:Tab({
					Title = v[1]
				})
			end

			t1.tabs[v[1]] = result2
		end

		pcall(function()
			u56:OnDestroy(function()
				t1.windowGone = true

				if t1.unload then
					t1.unload()
				end
			end)
		end)
		t8.Window = setmetatable({}, t16)

		if type(p101) == "table" and type(p101.OnUnlocked) == "function" then
			local u198 = false

			task.spawn(function()
				local ok2, result2 = pcall(p101.OnUnlocked)

				if not ok2 then
					warn("[NEOX HUB] " .. tostring(result2))
				end

				u198 = true
			end)

			local v201 = os.clock() + 3

			while not u198 and os.clock() < v201 do
				task.wait()
			end
		end

		t8:Finish()

		return t8.Window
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

	t8.Finish = function()
		local function v203(p102, p103)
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
				local v207 = ok2 and result2 or nil

				return v207
			end,
			dur = function(p105)
				local v208 = math.max(0, math.floor(p105))

				if v208 < 60 then
					return v208 .. "s"
				end

				if v208 < 3600 then
					return string.format("%dm %ds", v208 // 60, v208 % 60)
				end

				if v208 < 86400 then
					return string.format("%dh %dm", v208 // 3600, v208 % 3600 // 60)
				end

				return string.format("%dd %dh", v208 // 86400, v208 % 86400 // 3600)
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
			end
		}
		t20.timeLeft = function()
			if t20.genv("NEOX_KEY_IS_LIFETIME") then
				return "Never"
			end

			local neoxKeyExpiry = t20.genv("NEOX_KEY_EXPIRY")

			if type(neoxKeyExpiry) ~= "number" then
				return "Unknown"
			end

			local v212 = math.floor(neoxKeyExpiry - os.time())

			if v212 <= 0 then
				return "Expired"
			end

			return t20.dur(v212)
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
				v203("Copied", p110)
			else
				v203("NEOX HUB", p111 or p109)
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
				local v215, v216 = identifyexecutor()

				if type(v215) == "string" and v215 ~= "" then
					t20.executor = type(v216) == "string" and v216 ~= "" and v215 .. " " .. v216 or v215
				end
			end
		end)

		local Home = t1.section("Home", "Membership")

		if t20.isPremium() then
			Home:Paragraph({
				Title = "NEOX HUB | PREMIUM ACTIVE",
				Desc = "Thank you for supporting NEOX HUB!\nNo ads, no key resets. Enjoy the match.",
				Image = t1.LOGO,
				ImageSize = 60
			})
		else
			Home:Paragraph({
				Title = "NEOX HUB | GO PREMIUM",
				Desc = "You are on the free 10 hour key.\n\n" .. "With Premium you get:\n" .. "  - No ads, no new key every 10 hours\n" .. "  - Play all night without your key running out\n" .. "  - Monthly or Lifetime (never expires)\n" .. "  - You support new features and fixes\n\n" .. "Get it at: " .. t20.PREMIUM_URL,
				Image = t1.LOGO,
				ImageSize = 60
			})
			Home:Button({
				Title = "Copy Premium Link",
				Callback = function()
					t20.copy("https://" .. t20.PREMIUM_URL, "Premium link copied! Paste it in your browser.", "Go to " .. t20.PREMIUM_URL)
				end
			})
		end

		local Home2 = t1.section("Home", "Account")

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
			local v225 = tostring(game.JobId)

			if #v225 > 18 then
				v225 = string.sub(v225, 1, 18) .. "..."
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
			local Game = field("Game", "Survive Your Ideas [" .. tostring(game.PlaceId) .. "]", color32)
			local Server = field("Server", v225, color33)
			local Players2 = field("Players", #Players:GetPlayers() .. "/" .. tostring(Players.MaxPlayers), color33)
			local sessionTime = field("Session time", t20.dur(os.clock() - t20.start), color34)
			local keyType = field("Key Type", t20.keyType(), color32)
			local timeLeft = field("Time Left", t20.timeLeft(), color34)
			local expiresOn = field("Expires On", t20.expiresOn(), color33)
			local Usage = field("Usage", type(neoxKeyUsageCount) == "number" and tostring(neoxKeyUsageCount) or "-", color33)
			local Discord = field("Discord", type(neoxKeyDiscord) == "string" and neoxKeyDiscord ~= "" and neoxKeyDiscord or "Not Linked", color32)
			local v243 = field
			local s3 = "HWID"
			local v245 = type(neoxActiveHwid) == "string" and #neoxActiveHwid >= 4 and "****" .. string.sub(neoxActiveHwid, -4) or "Unknown"

			return User .. "\n" .. Executor .. "\n" .. Game .. "\n" .. Server .. "\n" .. Players2 .. "\n" .. sessionTime .. "\n" .. keyType .. "\n" .. timeLeft .. "\n" .. expiresOn .. "\n" .. Usage .. "\n" .. Discord .. "\n" .. v243(s3, v245, color33) .. "\n" .. field("Ping", s1, color3) .. "\n" .. field("FPS", tostring(t20.fps), color3) .. "\n" .. field("Account Age", s2, color33)
		end
		t20.session = Home2:Paragraph({
			Title = "Session",
			Desc = t20.sessionDesc()
		})
		t1.section("Home", "Community"):Button({
			Title = "Copy Discord Invite",
			Callback = function()
				t20.copy(t20.DISCORD, "Discord invite has been copied to your clipboard.", "neoxsoftworks.eu/discord")
			end
		})
		task.spawn(function()
			while t1.alive do
				task.wait(1)

				if not t1.alive then
					break
				end

				if not u56 or not u56.Closed then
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

			local function v248(p115, p116, p117)
				if t21[p115] then
					return
				end

				t21[p115] = true
				v203(p116, p117 .. "\nCopy the link in Home > Copy Premium Link.")
			end

			while t1.alive do
				local neoxKeyExpiry = t20.genv("NEOX_KEY_EXPIRY")
				local v250 = type(neoxKeyExpiry) == "number" and math.floor(neoxKeyExpiry - os.time()) or nil

				if v250 and v250 > 0 then
					if v250 <= 900 then
						v248("15m", "Key Expiring Soon", "Your free key ends in about " .. math.max(1, math.floor(v250 / 60)) .. " minutes. Premium never stops your session.")
					elseif v250 <= 3600 then
						v248("60m", "Key Ends In 1 Hour", "Your free key has about 1 hour left. With Premium you never need a new key.")
					end
				end

				if os.clock() - now >= 1800 then
					v248("play", "Nice Session!", "You've been playing for 30+ minutes. Premium keeps it going all night with no key resets.")
				end

				task.wait(30)
			end
		end)

		local Settings = t1.card("Settings", "Appearance")
		local t22 = {}

		pcall(function()
			local t23 = {}

			for k, v in pairs(v22:GetThemes()) do
				local Name = type(k) == "string" and k or type(v) == "string" and v or type(v) == "table" and v.Name or nil

				if type(Name) == "string" and not t23[Name] then
					t23[Name] = true
					table.insert(t22, Name)
				end
			end
		end)
		table.sort(t22)

		local v257 = table.find(t22, "NEOX")

		if v257 then
			table.remove(t22, v257)
		end

		table.insert(t22, 1, "NEOX")
		Settings:AddDropdown("NX_Theme", {
			Text = "Theme",
			Values = t22,
			Default = 1,
			Callback = function(p118)
				pcall(function()
					v22:SetTheme(p118)
				end)
			end
		})
		Settings:AddToggle("NX_SeeThrough", {
			Text = "See-Through Window",
			Default = false,
			Callback = function(p119)
				pcall(function()
					u56:ToggleTransparency(p119)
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
					u56:SetUIScale(p120)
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
				local v259 = Enum.KeyCode[tostring(p121)]

				if v259 then
					pcall(function()
						u56:SetToggleKey(v259)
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
				local v263 = table.clone(t19)
				local default = type(picker.default) == "string" and picker.default ~= "" and picker.default or "None"

				if not table.find(v263, default) then
					table.insert(v263, 2, default)
				end

				picker.bound = default ~= "None" and default or nil
				Settings3:AddDropdown(picker.key, {
					Text = picker.text,
					Values = v263,
					Default = default,
					Callback = function(p123)
						local v265 = p123 and p123 ~= "None"

						picker.bound = v265 and p123 or nil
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
			PROFILES = t1.DIR .. "/profiles",
			AUTOLOAD = t1.DIR .. "/autoload.txt"
		}

		t24.canFiles = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
		t24.ensureFolders = function()
			if type(makefolder) ~= "function" then
				return false
			end

			for _, v in ipairs({
				"NEOX HUB",
				t1.DIR,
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
				local v278 = string.match(tostring(v), "([^/\\]+)%.json$")

				if v278 then
					table.insert(t25, v278)
				end
			end

			table.sort(t25)

			return t25
		end

		local function v279(p128)
			local Value = p128.obj.Value

			if p128.kind == "Color" then
				local ok2, result2 = pcall(function()
					return Value:ToHex()
				end)
				local v283 = ok2 and result2 or nil

				return v283
			end

			if p128.kind ~= "Dropdown" or not p128.obj.Multi then
				local kind = type(Value)

				if kind ~= "boolean" and kind ~= "number" and kind ~= "string" then
					return nil
				end

				return Value
			end

			local t26 = {}
			local v286 = type(Value) == "table" and Value or {}

			for k, v in pairs(v286) do
				if v then
					t26[#t26 + 1] = tostring(k)
				end
			end

			table.sort(t26)

			return t26
		end

		t24.payload = function()
			local t27 = {}

			for _, v in ipairs(t1.order) do
				local v292 = t1.Registry[v]
				local v293 = not v292.nosave and v279(v292) or nil

				if v293 ~= nil then
					t27[v] = {
						kind = v292.kind,
						value = v293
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
				local v298 = t1.Registry[k]

				if v298 and not v298.nosave and type(v) == "table" then
					if v.value ~= nil then
						table.insert(t29, {
							entry = v298,
							value = v.value
						})
					end
				end
			end

			table.sort(t29, function(p130, p131)
				local v299 = t28[p130.entry.kind] or 6
				local v300 = t28[p131.entry.kind] or 6

				if v299 == v300 then
					return p130.entry.order < p131.entry.order
				end

				return v299 < v300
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
			local v306 = ok2 and result2 or nil

			return v306
		end
		t24.decode = function(p133)
			local ok2, result2 = pcall(function()
				return HttpService:JSONDecode(p133)
			end)
			local v309 = ok2 and result2 or nil

			return v309
		end
		t24.ago = function(p134)
			if not p134 then
				return "never"
			end

			local v310 = math.max(0, math.floor(os.clock() - p134))

			if v310 < 60 then
				return v310 .. "s ago"
			end

			if v310 < 3600 then
				return math.floor(v310 / 60) .. "m ago"
			end

			return math.floor(v310 / 3600) .. "h ago"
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
			local v315 = ok3 and t24.clean(result3) or ""

			return v315 ~= "" and v315 or nil
		end
		t24.status = function()
			if not t24.statusRef then
				return
			end

			local v317 = "Current: " .. (t24.current or "none loaded")
			local v318 = "Last saved: " .. t24.ago(t24.savedAt)
			local autoLoad = t24.autoName() or "off"
			local t30 = {
				v317,
				v318,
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

			local v320 = t24.list()

			pcall(function()
				t24.drop:Refresh(v320)
			end)

			if p135 and table.find(v320, p135) then
				t24.selected = p135
				pcall(function()
					t24.drop:Select(p135)
				end)
			end
		end
		t24.save = function(p136, p137)
			local v321 = t24.clean(p136)

			if v321 == "" then
				v203("Config", "Type a config name first.")

				return false
			end

			local v322 = t24.encode(t24.payload())

			if t24.canFiles and v322 and t24.ensureFolders() then
				if pcall(writefile, t24.path(v321), v322) then
					local now = os.clock()

					t24.current = v321
					t24.savedAt = now
					t24.savedText = v322

					if not p137 then
						v203("Config Saved", "Saved as \"" .. v321 .. "\".")
					end

					t24.refresh(v321)
					t24.status()

					return true
				end
			end

			v203("Save Failed", t24.canFiles and "Could not write the config file." or "Your executor does not support saving files.")

			return false
		end
		t24.load = function(p138, p139)
			local v324 = t24.clean(p138)
			local ok2, result2 = pcall(readfile, t24.path(v324))
			local v327 = ok2 and t24.decode(result2) or nil

			if type(v327) ~= "table" then
				if not p139 then
					v203("Load Failed", "Could not read \"" .. v324 .. "\".")
				end

				return false
			end

			local v328 = t24.apply(v327)

			t24.current = v324
			t24.savedText = t24.encode(t24.payload())

			if not p139 then
				v203("Config Loaded", "\"" .. v324 .. "\": applied " .. v328 .. " settings.")
			end

			t24.status()

			return true, v328
		end

		local function v329()
			if t24.selected then
				return true
			end

			v203("Config", "Pick a config in Select Config first.")

			return false
		end

		t24.statusRef = t1.section("Config", "Status"):Paragraph({
			Title = "Profile Status",
			Desc = ""
		})

		local Config = t1.section("Config", "My Configs")

		t24.drop = Config:Dropdown({
			Title = "Select Config",
			Values = t24.list(),
			Value = nil,
			Callback = function(p140)
				local v331 = type(p140) == "table" and p140[1]
				local v332 = v331 or p140

				t24.selected = v332 and t24.clean(v332) or nil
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
				if v329() then
					t24.load(t24.selected)
				end
			end
		})
		Config:Button({
			Title = "Overwrite Selected",
			Callback = function()
				if v329() then
					t24.save(t24.selected)
				end
			end
		})
		Config:Button({
			Title = "Rename Selected",
			Callback = function()
				if not v329() then
					return
				end

				local selected = t24.selected
				local v335 = t24.clean(t24.typed)

				if v335 == "" or v335 == selected then
					v203("Config", "Type the new name in Config Name first.")

					return
				end

				local ok2, result2 = pcall(readfile, t24.path(selected))

				if ok2 and type(result2) == "string" then
					if pcall(writefile, t24.path(v335), result2) then
						if type(delfile) == "function" then
							pcall(delfile, t24.path(selected))
						end

						if t24.autoName() == selected then
							pcall(writefile, t24.AUTOLOAD, v335)
						end

						if t24.current == selected then
							t24.current = v335
						end

						v203("Config", "Renamed to \"" .. v335 .. "\".")
						t24.refresh(v335)
						t24.status()

						return
					end
				end

				v203("Rename Failed", "Could not rename that config.")
			end
		})
		Config:Button({
			Title = "Delete Selected",
			Callback = function()
				if not v329() then
					return
				end

				local selected = t24.selected
				local ok2, result2 = pcall(isfile, t24.path(selected))

				if t24.canFiles then
					if type(delfile) == "function" and ok2 and result2 then
						pcall(delfile, t24.path(selected))

						if t24.autoName() == selected then
							pcall(delfile, t24.AUTOLOAD)
						end

						if t24.current == selected then
							t24.current = nil
						end

						v203("Config", "Deleted \"" .. selected .. "\".")
						t24.selected = nil
						t24.refresh()
						t24.status()

						return
					end
				end

				v203("Delete Failed", "Could not delete that config.")
			end
		})

		local Config2 = t1.section("Config", "Automatic")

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
						v203("Config", "Pick or save a config first, then turn this on.")

						return
					end

					t24.ensureFolders()
					pcall(writefile, t24.AUTOLOAD, selected)
					v203("Config", "\"" .. selected .. "\" will load when the script starts.")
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
					v203("Config", "Load or save a config first; auto save keeps that one up to date.")
				end
			end
		})

		local Config3 = t1.section("Config", "Clipboard")

		Config3:Button({
			Title = "Export Settings To Clipboard",
			Callback = function()
				local v344 = t24.encode(t24.payload())
				local setclipboard_ = setclipboard or toclipboard

				if v344 then
					if type(setclipboard_) == "function" and pcall(setclipboard_, v344) then
						v203("Exported", "Settings copied to clipboard.")

						return
					end
				end

				v203("Export Failed", "Your executor does not support the clipboard.")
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
				local v346 = string.match(tostring(t24.importText or ""), "^%s*(.-)%s*$")

				if v346 == "" then
					v203("Import Failed", "Paste exported settings into the box first.")

					return
				end

				local v347 = t24.decode(v346)

				if type(v347) ~= "table" then
					v203("Import Failed", "That is not valid exported settings.")

					return
				end

				local v348 = t24.apply(v347)

				if v348 == 0 then
					v203("Import Failed", "Nothing in there matched this script.")

					return
				end

				v203("Imported", "Applied " .. v348 .. " settings. Save them as a config to keep them.")
			end
		})
		t1.section("Config", "Reset"):Button({
			Title = "Reset All Settings To Default",
			Callback = function()
				if os.clock() - t24.resetArmed > 4 then
					t24.resetArmed = os.clock()
					v203("Reset", "Tap again within 4 seconds to reset every setting to default.")

					return
				end

				t24.resetArmed = 0

				local t31 = {}

				for _, v in ipairs(t1.order) do
					local v352 = t1.Registry[v]

					if v352.default ~= nil and not v352.nosave then
						local default = v352.default

						if v352.kind == "Color" then
							local ok2, result2 = pcall(function()
								return default:ToHex()
							end)

							default = ok2 and result2 or nil
						end

						if default ~= nil then
							t31[v] = {
								kind = v352.kind,
								value = default
							}
						end
					end
				end

				local v356 = t24.apply(t31)

				t24.current = nil
				t24.status()
				v203("Reset", "Reset " .. v356 .. " settings to default.")
			end
		})
		t24.building = false
		t24.status()
		task.spawn(function()
			while t1.alive do
				task.wait(60)

				if not t1.alive then
					break
				end

				if t24.autoSave and t24.current and t24.canFiles then
					local v357 = t24.encode(t24.payload())

					if v357 and v357 ~= t24.savedText then
						t24.save(t24.current, true)
					end
				end

				t24.status()
			end
		end)
		pcall(function()
			u56:SelectTab(1)
		end)
		v203(t1.TITLE, "Loaded Successfully! Press Q to hide or show the menu.")
		task.delay(1, function()
			if not t1.alive then
				return
			end

			local v358 = t24.autoName()

			if not v358 then
				return
			end

			local v359, v360 = t24.load(v358, true)

			if v359 then
				t24.refresh(v358)
				v203("Config Auto-Loaded", "\"" .. v358 .. "\": applied " .. tostring(v360) .. " settings.")
			end
		end)
	end
	t1.unload = function()
		if not t1.alive then
			return
		end

		for _, v in ipairs(t1.order) do
			local v363 = t1.Registry[v]

			if v363.kind == "Toggle" and v363.obj.Value == true and v363.default ~= true then
				pcall(function()
					v363.obj:SetValue(false)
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
				u56:Destroy()
			end)
		end

		if _G_.NEOX_SYI_Unload == t1.unload then
			_G_.NEOX_SYI_Unload = nil
		end
	end
	_G_.NEOX_SYI_Unload = t1.unload

	return t8
end

local v368 = v5()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")
local Workspace = game:GetService("Workspace")
local NX = v368.NX
local LocalPlayer = Players.LocalPlayer
local t32 = {
	alive = true,
	antiAfk = true,
	hopping = false,
	words = "",
	lastWord = nil,
	lastWriter = nil,
	turn = 0,
	choices = nil,
	diedAt = nil,
	reviveAt = 0,
	reviveTries = 0,
	spinState = nil,
	spinStateAt = 0,
	spinPauseUntil = 0,
	lastSpin = nil,
	diaryTotal = 0,
	collected = 0,
	wordSets = {},
	recent = {},
	written = 0,
	autoLast = nil,
	search = "",
	browse = nil,
	duelSets = {},
	diaryNext = 0,
	holdUntil = 0,
	bunkered = false,
	skyUntil = 0,
	umbrellaUntil = 0,
	threat = nil,
	wetSince = nil,
	dodgeAt = 0
}
local t33 = {
	antiRagdoll = false,
	breakFree = false,
	stayInside = false,
	noFall = false,
	autoHeal = false,
	healAt = 40,
	autoEat = false,
	autoTemp = false,
	autoRevive = false,
	skyPad = false,
	padHeight = 80,
	collect = false,
	autoSpin = false,
	autoDiary = false,
	autoWrite = false,
	writeDelay = 2,
	speed = false,
	speedValue = 32,
	jump = false,
	jumpValue = 80,
	infJump = false,
	noclip = false,
	fly = false,
	flySpeed = 60,
	espPlayers = false,
	espCreatures = false,
	espMoney = false,
	autoBunker = false,
	aimLock = false,
	silentAim = false,
	autoAttack = false,
	aimFov = 30,
	aimMonsters = false,
	blockEffects = false,
	waterEscape = false,
	smartDodge = false,
	dodgeMonsters = false
}
local t34 = {}

local function v383(p145)
	t34[#t34 + 1] = p145

	return p145
end
local function v384(p146, ...)
	local ok, result = pcall(p146, ...)

	if ok then
		return result
	end

	return nil
end
local function v387(p147, p148)
	local function v388()
		while t32.alive do
			pcall(p148)
			task.wait(p147)
		end
	end

	task.spawn(v388)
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
local function v391(p150, p151)
	return string.format("<font color=\"%s\">%s</font>", t35[p151] or p151, v390(p150))
end
local function v392(p152, p153, p154)
	return v391(p152, "label") .. "   " .. (p154 and v391(p153, p154) or v390(p153))
end
local function v393(p155)
	local t36 = {}

	for _, v in ipairs(p155) do
		local ok, result = pcall(v)

		if ok and type(result) == "string" and result ~= "" then
			t36[#t36 + 1] = result
		end
	end

	return #t36 > 0 and table.concat(t36, "\n") or v391("Waiting for game data...", "muted")
end
local function v399(p156)
	local v400 = math.max(0, math.floor(p156))

	if v400 < 60 then
		return v400 .. "s"
	end

	if v400 < 3600 then
		return string.format("%dm %ds", v400 // 60, v400 % 60)
	end

	return string.format("%dh %dm", v400 // 3600, v400 % 3600 // 60)
end
local function v401(p157)
	local v402 = math.floor(tonumber(p157) or 0)
	local v403 = tostring(math.abs(v402))
	local v404 = string.gsub(string.reverse(v403), "(%d%d%d)", "%1,")
	local v405 = string.reverse(v404)

	if string.sub(v405, 1, 1) == "," then
		v405 = string.sub(v405, 2)
	end

	return (v402 < 0 and "-" or "") .. v405
end
local function v406(p158, ...)
	for _, v in ipairs({ ... }) do
		if not p158 then
			return nil
		end

		p158 = p158:FindFirstChild(v)
	end

	return p158
end
local function v409(...)
	return v406(ReplicatedStorage, ...)
end

local t37 = {}

local function v411(p159, ...)
	if t37[p159] then
		return t37[p159]
	end

	local v412 = v409(...)

	if not v412 or not v412:IsA("ModuleScript") then
		return nil
	end

	local ok, result = pcall(require, v412)

	if ok then
		if type(result) == "table" then
			t37[p159] = result

			return result
		end
	end

	return nil
end
local function v415()
	return v411("items", "Items", "ItemLibrary")
end
local function v416()
	return v411("diary", "Diary", "DiaryConfig")
end
local function v417()
	local Character = LocalPlayer.Character

	if not Character then
		return nil
	end

	local Humanoid = Character:FindFirstChildOfClass("Humanoid")
	local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

	if Humanoid and HumanoidRootPart then
		return Character, Humanoid, HumanoidRootPart
	end

	return nil
end
local function v421()
	local v422, v423, v424 = v417()

	if v422 and v423.Health > 0 then
		return v422, v423, v424
	end

	return nil
end
local function v425()
	local Character = LocalPlayer.Character

	return Character ~= nil and Character:GetAttribute("SpectateAlive") == true
end
local function v427()
	local leaderstats = LocalPlayer:FindFirstChild("leaderstats")
	local Cash = leaderstats and leaderstats:FindFirstChild("Cash")

	if Cash and Cash:IsA("ValueBase") then
		return tonumber(Cash.Value) or 0
	end

	return 0
end
local function v430()
	local ok, result = pcall(function()
		return Workspace:GetServerTimeNow()
	end)
	local now = ok and result or os.time()

	return now
end

local t38 = {
	part = nil,
	key = nil
}

local function v435()
	return os.clock() < t32.holdUntil
end
local function v436()
	return t33.skyPad or t33.smartDodge and os.clock() < t32.skyUntil
end

local v437, v438, v439, v440, t39, t40, v443, v444

do
	local function v445()
		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude

		local filterDescendantsInstances = {}

		for _, player in ipairs(Players:GetPlayers()) do
			if player.Character then
				filterDescendantsInstances[#filterDescendantsInstances + 1] = player.Character
			end
		end

		if t38.part then
			filterDescendantsInstances[#filterDescendantsInstances + 1] = t38.part
		end

		raycastParams.FilterDescendantsInstances = filterDescendantsInstances
		raycastParams.IgnoreWater = true
		raycastParams.RespectCanCollide = true

		return raycastParams
	end

	v437 = function(p160, p161, p162)
		local function v450()
			return Workspace:Raycast(Vector3.new(p160, p162, p161), Vector3.new(0, -900, 0), v445())
		end

		local ok, result = pcall(v450)

		if not ok or not result then
			return nil
		end

		local attribute = Workspace:GetAttribute("SeaTop")

		if type(attribute) == "number" and result.Position.Y < attribute + 1 then
			return nil
		end

		return result.Position.Y
	end
	v438 = function()
		local attribute = Workspace:GetAttribute("EdgeBoxMin")
		local attribute2 = Workspace:GetAttribute("EdgeBoxMax")

		if typeof(attribute) == "Vector2" then
			if typeof(attribute2) == "Vector2" and not (attribute2.X <= attribute.X) and not (attribute2.Y <= attribute.Y) then
				local attribute3 = Workspace:GetAttribute("EdgeFloorY")

				return {
					min = attribute,
					max = attribute2,
					floor = type(attribute3) == "number" and attribute3 == attribute3 and attribute3 or nil,
					center = (attribute + attribute2) / 2
				}
			end
		end

		return nil
	end
	v439 = function(p163)
		local _, _, v459 = v421()

		if not v459 then
			return false
		end

		v459.AssemblyLinearVelocity = Vector3.zero
		v459.AssemblyAngularVelocity = Vector3.zero
		v459.CFrame = CFrame.new(p163) * (v459.CFrame - v459.CFrame.Position)

		return true
	end
	v440 = function(p164)
		local v460 = v438()
		local Y = p164.Y
		local v462 = math.max(Y, v460 and v460.floor or p164.Y) + 250

		if not v460 then
			local v463 = v437(p164.X, p164.Z, v462)

			return v463 and Vector3.new(p164.X, v463 + 4, p164.Z) or nil
		end

		local v464 = math.clamp(p164.X, v460.min.X + 14, v460.max.X - 14)
		local v465 = math.clamp(p164.Z, v460.min.Y + 14, v460.max.Y - 14)

		for _, v in ipairs({
			0,
			0.2,
			0.4,
			0.6,
			0.8,
			1
		}) do
			local v468 = v464 + (v460.center.X - v464) * v
			local v469 = v465 + (v460.center.Y - v465) * v
			local v470 = v437(v468, v469, v462)

			if v470 then
				return Vector3.new(v468, v470 + 4, v469)
			end
		end

		return Vector3.new(v460.center.X, (v460.floor or p164.Y) + 6, v460.center.Y)
	end
	t39 = {
		disabled = {}
	}

	local function v471(p165, p166)
		local getconnections_ = getconnections or get_signal_cons

		if not (type(getconnections_) == "function" and p165) then
			return false
		end

		local ok, result = pcall(getconnections_, p165)

		if not ok or type(result) ~= "table" then
			return false
		end

		for _, v in ipairs(result) do
			if p166 then
				if pcall(function()
					v:Disable()
				end) then
					t39.disabled[v] = true
				end
			elseif t39.disabled[v] then
				pcall(function()
					v:Enable()
				end)
				t39.disabled[v] = nil
			end
		end

		return true
	end
	local function v477()
		local t41 = {}
		local RagdollRemotes = v409("RagdollRemotes", "RagdollState")

		if RagdollRemotes and RagdollRemotes:IsA("RemoteEvent") then
			t41[#t41 + 1] = RagdollRemotes.OnClientEvent
		end

		local LaunchRemote = v409("LaunchRemote")

		if LaunchRemote and LaunchRemote:IsA("RemoteEvent") then
			t41[#t41 + 1] = LaunchRemote.OnClientEvent
		end

		return t41
	end

	local t42 = {
		[Enum.HumanoidStateType.Physics] = true,
		[Enum.HumanoidStateType.Ragdoll] = true,
		[Enum.HumanoidStateType.FallingDown] = true
	}

	t40 = {
		velocity = nil,
		gyro = nil
	}

	local function v482(p167, p168)
		pcall(function()
			p168:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true)

			if not t33.fly then
				p168.PlatformStand = false
			end

			p168:ChangeState(Enum.HumanoidStateType.GettingUp)
		end)

		for _, descendant in ipairs(p167:GetDescendants()) do
			if descendant:IsA("Motor6D") and not descendant.Enabled then
				pcall(function()
					descendant.Enabled = true
				end)
			end
		end

		local CurrentCamera = Workspace.CurrentCamera

		if CurrentCamera and CurrentCamera.CameraSubject ~= p168 then
			pcall(function()
				CurrentCamera.CameraSubject = p168
			end)
		end
	end

	v443 = function(p169)
		t33.antiRagdoll = p169

		for _, v in ipairs(v477()) do
			v471(v, p169)
		end

		local v488, v489 = v417()

		if v488 then
			pcall(function()
				v489:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, not p169)
				v489:SetStateEnabled(Enum.HumanoidStateType.FallingDown, not p169)
			end)

			if p169 and (v488:GetAttribute("Ragdolled") or t42[v489:GetState()]) then
				v482(v488, v489)
			end
		end
	end
	v444 = function(p170)
		local Humanoid = p170:WaitForChild("Humanoid", 10)

		if not Humanoid or not Humanoid:IsA("Humanoid") then
			return
		end

		if t33.antiRagdoll then
			for _, v in ipairs(v477()) do
				v471(v, true)
			end

			pcall(function()
				Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
				Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
			end)
		end

		v383(Humanoid.StateChanged:Connect(function(old, new)
			if t33.antiRagdoll then
				if t42[new] and Humanoid.Health > 0 then
					task.defer(v482, p170, Humanoid)
				end
			end
		end))
		v383(Humanoid.Died:Connect(function()
			t32.diedAt = os.clock()
			t32.reviveTries = 0
		end))
	end
	v387(0.25, function()
		if not t33.antiRagdoll then
			return
		end

		local v493, v494 = v421()

		if v493 and (v493:GetAttribute("Ragdolled") or t42[v494:GetState()]) then
			v482(v493, v494)
		end
	end)
	v387(0.07, function()
		if not t33.breakFree then
			return
		end

		local Character = LocalPlayer.Character

		if Character then
			if Character:GetAttribute("Grabbed") == true then
				local GrabRemotes = v409("GrabRemotes", "Struggle")

				if GrabRemotes then
					GrabRemotes:FireServer()
				end

				return
			end
		end
	end)

	local t43 = {
		at = 0
	}

	v387(0.2, function()
		if not t33.stayInside or v435() then
			return
		end

		local _, _, v500 = v421()

		if not v500 or os.clock() - t43.at < 1.5 then
			return
		end

		local attribute = LocalPlayer:GetAttribute("EdgeWarn")
		local v502 = v438()
		local Position = v500.Position
		local v504 = false

		if v502 then
			v504 = Position.X < v502.min.X - 8 or Position.X > v502.max.X + 8 or Position.Z < v502.min.Y - 8 or Position.Z > v502.max.Y + 8

			if v502.floor and v502.floor + 160 < Position.Y then
				v504 = true
			end
		end

		if not (attribute ~= nil or v504) then
			return
		end

		if v436() and t38.part and attribute ~= "sky" then
			t43.at = os.clock()
			v439(t38.part.Position + Vector3.new(0, 4, 0))

			return
		end

		local v505 = v440(Position)

		if v505 then
			t43.at = os.clock()
			v439(v505)
		end
	end)
	v383(RunService.Heartbeat:Connect(function()
		if not t33.noFall or t33.fly then
			return
		end

		local v506, v507, v508 = v421()

		if not v506 then
			return
		end

		local AssemblyLinearVelocity = v508.AssemblyLinearVelocity

		if AssemblyLinearVelocity.Y > -55 then
			return
		end

		local state = v507:GetState()

		if state ~= Enum.HumanoidStateType.Freefall and state ~= Enum.HumanoidStateType.FallingDown then
			return
		end

		if Workspace:Raycast(v508.Position, Vector3.new(0, -16, 0), v445()) then
			v508.AssemblyLinearVelocity = Vector3.new(AssemblyLinearVelocity.X, -6, AssemblyLinearVelocity.Z)
		end
	end))
end

local v511, v512, v513

do
	local t44 = {
		cooldown = {}
	}
	local t45 = {
		cooldown = 6,
		notHungry = 15,
		fullHealth = 8,
		locked = 5,
		blocked = 10,
		notAlive = 5,
		busy = 2
	}

	local function v516()
		local t46 = {}
		local v518, v519, v520 = ipairs({
			LocalPlayer:FindFirstChildOfClass("Backpack"),
			LocalPlayer.Character
		})
		local v521 = geniter(v518, v519, v520)
		local v522 = table.pack(v521())

		if v522[1] then
			local v523 = v522[3]

			while not v523 do
				local v524 = table.pack(v521())

				if v524[1] then
					v523 = v524[3]

					continue
				end

				return t46
			end

			while true do
				local v525, v526, v527 = ipairs(v523:GetChildren())
				local v528 = geniter(v525, v526, v527)
				local v529 = table.pack(v528())

				if v529[1] then
					local v530 = v529[3]

					while true do
						if v530:IsA("Tool") then
							t46[#t46 + 1] = v530
						end

						local v531 = table.pack(v528())

						if not v531[1] then
							break
						end

						v530 = v531[3]
					end

					while true do
						local v532 = table.pack(v521())

						if v532[1] then
							v523 = v532[3]

							if v523 then
								break
							end
						else
							return t46
						end
					end
				else
					while true do
						local v533 = table.pack(v521())

						if v533[1] then
							v523 = v533[3]

							if v523 then
								break
							end
						else
							return t46
						end
					end
				end
			end
		end

		return t46
	end
	local function v534(p171)
		for _, v in ipairs(v516()) do
			if v:GetAttribute("ItemId") == p171 then
				return v
			end
		end

		return nil
	end
	local function v537(p172)
		local v538 = t44.cooldown[p172] or 0

		if os.clock() < v538 then
			return false
		end

		if not v534(p172) then
			return false
		end

		local Items = v409("Items", "Remotes", "Request")

		if not Items then
			return false
		end

		t44.cooldown[p172] = os.clock() + 2.5

		local ok, result = pcall(function()
			return Items:InvokeServer("use", p172)
		end)

		if ok and type(result) == "table" then
			if result.ok then
				return true
			end

			local v542 = t45[tostring(result.error)]

			if v542 then
				t44.cooldown[p172] = os.clock() + v542
			end
		end

		return false
	end
	local function v543()
		local _, v545 = v421()

		if not v545 then
			return false
		end

		for _, v in ipairs(v516()) do
			if v:GetAttribute("IsFood") == true and v:GetAttribute("ItemId") == nil then
				local v548 = "food:" .. v:GetFullName()

				if not ((t44.cooldown[v548] or 0) <= os.clock()) then
					continue
				end

				t44.cooldown[v548] = os.clock() + 4

				local Tool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")

				pcall(function()
					v545:EquipTool(v)
				end)
				task.wait(0.15)
				pcall(function()
					v:Activate()
				end)
				task.wait(0.35)

				if Tool and Tool ~= v and Tool.Parent then
					pcall(function()
						v545:EquipTool(Tool)
					end)
				elseif not Tool then
					pcall(function()
						v545:UnequipTools()
					end)
				end

				return true
			end
		end

		return false
	end

	v387(0.4, function()
		if not t33.autoHeal and not t33.autoEat and not t33.autoTemp then
			return
		end

		local _, v551 = v421()

		if not v551 or not v425() then
			return
		end

		if t33.autoHeal and v551.MaxHealth > 0 then
			local v552 = v551.Health / v551.MaxHealth * 100

			if v552 <= t33.healAt then
				local v553 = false

				for _, v in ipairs({
					"medkit",
					"bandage",
					"pizza",
					"bloxy_cola"
				}) do
					if v537(v) then
						v553 = true

						break
					end
				end

				if not v553 and v552 <= t33.healAt * 0.6 then
					v537("force_field")
				end
			end
		end

		if t33.autoEat and Workspace:GetAttribute("HungerOn") == true then
			local attribute = LocalPlayer:GetAttribute("Hunger")

			if type(attribute) == "number" then
				if attribute <= 35 and not v537("pizza") then
					v543()
				end
			end
		end

		if t33.autoTemp then
			local attribute = LocalPlayer:GetAttribute("BodyTemp")

			if type(attribute) == "number" then
				if attribute <= -45 then
					v537("hot_cocoa")
				elseif attribute >= 45 then
					v537("popsicle")
				end
			end
		end
	end)
	v387(1, function()
		if not t33.autoRevive or not t32.diedAt then
			return
		end

		if os.clock() - t32.diedAt > 90 then
			t32.diedAt = nil

			return
		end

		if not (os.clock() - t32.diedAt < 2 or os.clock() < t32.reviveAt) then
			if not (t32.reviveTries >= 5) then
				if LocalPlayer:GetAttribute("FreeReviveOffer") ~= true then
					return
				end

				local _, v559 = v417()

				if v559 and v559.Health > 0 and v425() then
					t32.diedAt = nil

					return
				end

				local FreeReviveRemote = v409("FreeReviveRemote")

				if not FreeReviveRemote or not FreeReviveRemote:IsA("RemoteEvent") then
					return
				end

				t32.reviveTries += 1
				t32.reviveAt = os.clock() + 3
				FreeReviveRemote:FireServer()

				if t32.reviveTries == 1 then
					NX.notify("Auto Revive", "Used your free revive.", 3)
				end

				return
			end
		end
	end)

	local function v561()
		local _, _, v564 = v421()

		if not v564 then
			return nil
		end

		local v565 = v438()
		local Position = v564.Position
		local X = Position.X
		local Z = Position.Z
		local floor

		if v565 then
			X = math.clamp(X, v565.min.X + 30, v565.max.X - 30)
			Z = math.clamp(Z, v565.min.Y + 30, v565.max.Y - 30)
			floor = v565.floor
		end

		return Vector3.new(X, (floor or v437(X, Z, Position.Y + 200) or Position.Y) + t33.padHeight, Z), v565
	end

	v511 = function()
		if t38.part then
			pcall(function()
				t38.part:Destroy()
			end)
		end

		t38.part = nil
		t38.key = nil
	end
	v512 = function()
		local v570, v571 = v561()

		if not v570 then
			return
		end

		v511()

		local Part = Instance.new("Part")

		Part.Name = "NEOX_SafePad"
		Part.Size = Vector3.new(18, 1, 18)
		Part.Anchored = true
		Part.CanCollide = true
		Part.CanTouch = false
		Part.CanQuery = false
		Part.Material = Enum.Material.ForceField
		Part.Color = Color3.fromHex("#7c3aed")
		Part.Transparency = 0.4
		Part.CFrame = CFrame.new(v570)
		Part.Parent = Workspace
		t38.part = Part
		t38.key = v571 and tostring(v571.min) .. tostring(v571.max) or "none"
		v439(v570 + Vector3.new(0, 4, 0))
	end
	v387(0.5, function()
		if not v436() then
			if t38.part and not t33.skyPad then
				local _, _, v575 = v421()
				local v576 = v575 and v440(v575.Position)

				v511()

				if v576 and not v435() then
					v439(v576)
				end

				t32.threat = nil
			end

			return
		end

		if not v425() or v435() then
			return
		end

		local _, _, v579 = v421()

		if not v579 then
			return
		end

		local v580 = v438()
		local v581 = v580 and tostring(v580.min) .. tostring(v580.max) or "none"

		if not t38.part or not t38.part.Parent or t38.key ~= v581 then
			v512()

			return
		end

		local Position = t38.part.Position
		local Magnitude = Vector3.new(v579.Position.X - Position.X, 0, v579.Position.Z - Position.Z).Magnitude

		if t33.fly then
			return
		end

		if v579.Position.Y < Position.Y - 20 or Magnitude > 60 then
			v439(Position + Vector3.new(0, 4, 0))
		end
	end)

	local t47 = {}

	for _, v in ipairs({
		"tsunami",
		"lava",
		"flood",
		"earthquake",
		"volcano",
		"boulder",
		"quicksand",
		"landmine",
		"saw",
		"spikes",
		"pendulum",
		"conveyor",
		"dominoes",
		"bowling",
		"train",
		"enxurrada",
		"flashflood",
		"rumbling",
		"titanic",
		"epidemia",
		"epidemic",
		"zombie",
		"clown",
		"monster",
		"dinosaur",
		"shark",
		"giant",
		"spider",
		"snake",
		"nextbot",
		"skinwalker",
		"slenderman",
		"sirenhead",
		"scp",
		"concretestatue",
		"animatronic",
		"herobrine",
		"seek",
		"noob",
		"mahoraga",
		"destruction",
		"werewolf",
		"wolf",
		"lion",
		"bear",
		"crocodile",
		"rat",
		"ant",
		"cockroach",
		"mummy",
		"skeleton",
		"vampire",
		"ogre",
		"gnome",
		"locust",
		"worm",
		"kingkong",
		"octopus",
		"frog",
		"slime",
		"cow",
		"invisible",
		"robot",
		"fire",
		"mud",
		"oil",
		"glue",
		"pirate",
		"tank",
		"horror",
		"ghost",
		"jail",
		"bees",
		"mosquito"
	}) do
		t47[v] = true
	end

	local t48 = {}

	for _, v in ipairs({
		"meteor",
		"acid",
		"hail",
		"airstrike",
		"lightning",
		"anvil",
		"piano",
		"satellite",
		"poo",
		"fallingblocks",
		"oof",
		"nokia",
		"error",
		"die",
		"skyletter",
		"storm",
		"fish",
		"tacos"
	}) do
		t48[v] = true
	end

	local function v590(p173)
		local v591 = string.gsub(tostring(p173 or ""), "[%s_%-]", "")

		return string.lower(v591)
	end

	v513 = function(p174)
		if t33.smartDodge then
			if v425() then
				local v592 = v590(p174)

				if t47[v592] then
					t32.skyUntil = os.clock() + 75
					t32.threat = p174
					NX.notify("Dodge", string.upper(p174) .. " incoming, going up.", 3)
				elseif t48[v592] then
					t32.umbrellaUntil = os.clock() + 60
					t32.threat = p174

					if v534("umbrella") then
						NX.notify("Dodge", string.upper(p174) .. " incoming, umbrella out.", 3)
					end
				end

				return
			end
		end
	end
	v387(0.5, function()
		if not t33.smartDodge or not (os.clock() < t32.umbrellaUntil) then
			return
		end

		local v593, v594 = v421()

		if not v593 or v593:FindFirstChildOfClass("Tool") then
			return
		end

		local v595 = v534("umbrella")

		if v595 and v595.Parent ~= v593 then
			pcall(function()
				v594:EquipTool(v595)
			end)
		end
	end)
end

do
	local t49 = {
		"capybara",
		"fairy",
		"sheep",
		"chicken",
		"duck",
		"penguin",
		"unicorn",
		"verity",
		"leprechaun",
		"pig",
		"rabbit",
		"moodeng",
		"elephant",
		"whale",
		"cat",
		"dog"
	}

	local function v597(p175)
		local v598 = string.lower(p175)

		for _, v in ipairs(t49) do
			if string.find(v598, v, 1, true) then
				return true
			end
		end

		return false
	end

	v387(0.15, function()
		if not t33.dodgeMonsters or v435() or os.clock() < t32.dodgeAt then
			return
		end

		if v436() and t38.part then
			return
		end

		local _, _, v603 = v421()

		if not v603 or not v425() then
			return
		end

		local v604
		local n4 = 18

		for _, v in ipairs(CollectionService:GetTagged("Creature")) do
			if v:IsDescendantOf(Workspace) and not v597(v.Name) then
				local isBasePart = v:IsA("BasePart") and v or v:IsA("Model") and (v.PrimaryPart or v:FindFirstChildWhichIsA("BasePart", true))

				if isBasePart then
					local Magnitude = (isBasePart.Position - v603.Position).Magnitude

					if Magnitude < n4 then
						v604 = isBasePart
						n4 = Magnitude
					end
				end
			end
		end

		if not v604 then
			return
		end

		local v610 = v603.Position - v604.Position
		local vector3 = Vector3.new(v610.X, 0, v610.Z)
		local v612 = v440(v603.Position + (vector3.Magnitude > 0.1 and vector3.Unit or Vector3.new(1, 0, 0)) * 45)

		if v612 then
			t32.dodgeAt = os.clock() + 0.9
			v439(v612)
		end
	end)
end

v387(0.5, function()
	if not t33.waterEscape or v435() then
		t32.wetSince = nil

		return
	end

	local _, _, v615 = v421()

	if not v615 or LocalPlayer:GetAttribute("InWater") ~= true then
		t32.wetSince = nil

		return
	end

	t32.wetSince = t32.wetSince or os.clock()

	if os.clock() - t32.wetSince < 1.5 then
		return
	end

	if v436() and t38.part then
		v439(t38.part.Position + Vector3.new(0, 4, 0))
		t32.wetSince = nil

		return
	end

	local v616 = v440(v615.Position)

	if v616 then
		v439(v616)
		t32.wetSince = nil
	end
end)

local t50 = {
	disabled = {},
	checked = setmetatable({}, {
		__mode = "k"
	})
}
local t51 = {
	PullFieldClient = true,
	WindClient = true,
	MetaLagClient = true,
	SlipperyClient = true,
	TimeStopClient = true,
	TrollClient = true,
	BodyWordsClient = true,
	DizzyClient = true,
	UpsideClient = true
}
local t52 = {
	"TrollReverseControls",
	"BodyWordsAuto",
	"BodyWordsCrazy",
	"DizzyCamera",
	"ScreenFlipApply",
	"ScreenFlipUndo"
}

local function v620(p176)
	local ok, result = pcall(debug.info, p176, "s")

	if ok and type(result) == "string" and result ~= "" then
		return string.match(result, "([%w_]+)$")
	end

	local ok2, result2 = pcall(getfenv, p176)

	if ok2 and type(result2) == "table" and typeof(rawget(result2, "script")) == "Instance" then
		return result2.script.Name
	end

	return nil
end
local function v625()
	local getconnections_ = getconnections or get_signal_cons

	if type(getconnections_) == "function" then
		for _, v in ipairs({
			RunService.RenderStepped,
			RunService.Heartbeat,
			RunService.Stepped
		}) do
			local ok, result = pcall(getconnections_, v)

			if ok then
				if type(result) == "table" then
					for _, v2 in ipairs(result) do
						local v633 = v384(function()
							return v2.Function
						end)

						if type(v633) == "function" and not t50.disabled[v2] and not t50.checked[v633] then
							local v634 = v620(v633)

							if v634 and t51[v634] then
								if pcall(function()
									v2:Disable()
								end) then
									t50.disabled[v2] = true
								end
							else
								t50.checked[v633] = true
							end
						end
					end
				end
			end
		end
	end

	for _, v in ipairs(t52) do
		pcall(function()
			RunService:UnbindFromRenderStep(v)
		end)
	end

	local v637, _, v639 = v417()

	if v637 then
		if v637:GetAttribute("Protected") ~= true then
			v637:SetAttribute("Protected", true)
		end

		for _, v in ipairs({
			"Status_blind",
			"Status_dizzy"
		}) do
			if v637:GetAttribute(v) ~= nil then
				v637:SetAttribute(v, nil)
			end
		end

		local SlipperyVelocity = v639:FindFirstChild("SlipperyVelocity")

		if SlipperyVelocity and SlipperyVelocity:IsA("LinearVelocity") and SlipperyVelocity.Enabled then
			SlipperyVelocity.Enabled = false
		end
	end
end
local function v643(p177)
	t33.blockEffects = p177

	if p177 then
		v625()

		return
	end

	for k in pairs(t50.disabled) do
		pcall(function()
			k:Enable()
		end)
	end

	table.clear(t50.disabled)

	local Character = LocalPlayer.Character

	if Character and Character:GetAttribute("Protected") == true then
		Character:SetAttribute("Protected", nil)
	end
end

v387(0.3, function()
	if t33.blockEffects then
		v625()
	end
end)

local function v646(p178)
	t33.padHeight = p178

	if v436() and t38.part then
		v512()
	end
end

do
	local function v647()
		local NukeRemotes = v409("NukeRemotes", "Nuke")

		if not NukeRemotes then
			return nil
		end

		local attribute = NukeRemotes:GetAttribute("NukeDoor")
		local attribute2 = NukeRemotes:GetAttribute("NukeBunkerCF")
		local attribute3 = NukeRemotes:GetAttribute("NukeInteriorCenter")
		local attribute4 = NukeRemotes:GetAttribute("NukeInteriorHalf")

		if typeof(attribute2) == "CFrame" and typeof(attribute3) == "Vector3" and typeof(attribute4) == "Vector3" then
			return {
				door = attribute,
				frame = attribute2,
				center = attribute3,
				half = attribute4
			}
		end

		return nil
	end
	local function v653(p179, p180)
		local v654 = p179.frame:PointToObjectSpace(p180) - p179.center

		return math.abs(v654.X) <= p179.half.X - 0.5 and math.abs(v654.Z) <= p179.half.Z - 0.5 and math.abs(v654.Y) <= p179.half.Y + 1
	end
	local function v655()
		local NukeRemotes = v409("NukeRemotes", "Nuke")

		if not NukeRemotes then
			return false
		end

		local v657 = v430()
		local attribute = NukeRemotes:GetAttribute("NukeZero")
		local attribute2 = NukeRemotes:GetAttribute("NukeAshUntil")
		local attribute3 = NukeRemotes:GetAttribute("NukeTime")

		if type(attribute) == "number" and v657 < attribute + 4 and attribute - 120 < v657 then
			return true
		end

		if type(attribute3) == "number" and v657 < attribute3 + 8 then
			return true
		end

		if type(attribute2) == "number" and v657 < attribute2 then
			return true
		end

		local attribute4 = NukeRemotes:GetAttribute("NukeAcidUntil")

		if type(attribute4) == "number" and v657 < attribute4 then
			return true
		end

		return false
	end

	v387(0.2, function()
		if not t33.autoBunker and not t33.skyPad and not t33.smartDodge then
			t32.bunkered = false

			return
		end

		if not v655() then
			t32.bunkered = false

			return
		end

		local _, _, v664 = v421()
		local v665 = v647()

		if not v664 or not v665 then
			return
		end

		t32.holdUntil = os.clock() + 1

		if v653(v665, v664.Position) then
			return
		end

		v439(v665.frame:PointToWorldSpace(v665.center - Vector3.new(0, math.max(0, v665.half.Y - 3), 0)))

		if not t32.bunkered then
			t32.bunkered = true
			NX.notify("Nuke", "Nuke incoming, moved you into the bunker.", 4)
		end
	end)
end

local t53 = {
	tries = {}
}

local function v667()
	local t54 = {}
	local t55 = {}

	local function v670(p181)
		if t55[p181] or not p181:IsA("BasePart") or not p181:IsDescendantOf(Workspace) then
			return
		end

		t55[p181] = true

		if not (p181:GetAttribute("ExcludeUserId") == LocalPlayer.UserId and type(p181:GetAttribute("ExcludeUntil")) == "number" and v430() < p181:GetAttribute("ExcludeUntil")) then
			t54[#t54 + 1] = p181
		end
	end

	for _, v in ipairs(CollectionService:GetTagged("Coin")) do
		v670(v)
	end

	local MatchContent = Workspace:FindFirstChild("MatchContent")

	if MatchContent then
		for _, child in ipairs(MatchContent:GetChildren()) do
			if child.Name == "CashBill" then
				v670(child)
			end
		end
	end

	return t54
end

v387(0.6, function()
	if not t33.collect or v435() then
		return
	end

	if t33.smartDodge then
		if os.clock() < t32.skyUntil then
			return
		end
	end

	local _, _, v678 = v421()

	if v678 then
		if v425() then
			local t56 = {}
			local now = os.clock()

			for _, v in ipairs(v667()) do
				local v683 = t53.tries[v]

				if not v683 or v683.retry <= now then
					t56[#t56 + 1] = v
				end
			end

			if #t56 == 0 then
				return
			end

			local CFrame_ = v678.CFrame

			table.sort(t56, function(p182, p183)
				return (p182.Position - CFrame_.Position).Magnitude < (p183.Position - CFrame_.Position).Magnitude
			end)

			local v685 = false

			for i = 1, math.min(#t56, 12) do
				if not t33.collect or v435() or not v421() then
					break
				end

				local v687 = t56[i]

				if v687.Parent then
					local v688 = t53.tries[v687] or {
						count = 0,
						retry = 0
					}

					v688.count += 1
					v688.retry = os.clock() + (v688.count >= 3 and 15 or 1.5)
					t53.tries[v687] = v688
					v439(v687.Position + Vector3.new(0, 2.5, 0))
					v685 = true
					task.wait(0.22)

					if not v687.Parent then
						t32.collected += 1
					end
				end
			end

			if v685 and v421() then
				if v436() and t38.part then
					v439(t38.part.Position + Vector3.new(0, 4, 0))
				else
					v439(CFrame_.Position)
				end
			end

			for k in pairs(t53.tries) do
				if not k.Parent then
					t53.tries[k] = nil
				end
			end

			return
		end
	end
end)

local v690, v691, v692

do
	local t57 = {
		"force_field",
		"pocket_watch",
		"medkit",
		"eraser",
		"jetpack",
		"magic_carpet",
		"grapple_hook",
		"veto_stamp",
		"golden_pencil",
		"smoke_bomb",
		"inflatable_decoy",
		"portable_ladder",
		"red_balloon",
		"gravity_coil",
		"rocket_launcher",
		"umbrella",
		"ice_wand",
		"bandage",
		"swim_ring",
		"speed_coil",
		"trampoline",
		"hyperlaser",
		"sword",
		"bloxy_cola",
		"fire_extinguisher",
		"pizza",
		"hot_cocoa",
		"popsicle",
		"garlic",
		"bug_spray",
		"boombox",
		"meat_bone",
		"coin_magnet",
		"trowel",
		"water_balloon",
		"snowball",
		"bb_gun",
		"tripmine",
		"pillow",
		"banana_peel"
	}

	local function v694(p184)
		local v695 = v415()
		local get = v695 and v695.get and v384(v695.get, p184)

		if type(get) == "table" then
			return tostring(get.name), tostring(get.tier)
		end

		return tostring(p184), "?"
	end
	local function v697()
		return v409("Items", "Remotes", "Request")
	end

	v690 = function(p185)
		if not p185 and t32.spinState and os.clock() - t32.spinStateAt < 15 then
			return t32.spinState
		end

		local v698 = v697()

		if not v698 then
			return nil
		end

		local ok, spinState = pcall(function()
			return v698:InvokeServer("state")
		end)

		if not ok or type(spinState) ~= "table" or spinState.error then
			return t32.spinState
		end

		local now = os.clock()

		t32.spinState = spinState
		t32.spinStateAt = now

		return spinState
	end

	local function v702()
		local v703 = v415()
		local v704 = v703 and tonumber(v703.SPIN_PRICE)

		return v704 or 10000
	end

	v387(2.5, function()
		if t33.autoSpin then
			if not (os.clock() < t32.spinPauseUntil) then
				local v705 = v690(false)

				if (v705 and tonumber(v705.freeSpins) or 0) <= 0 and v427() < v702() then
					return
				end

				local v706 = v697()

				if not v706 then
					return
				end

				local ok, result = pcall(function()
					return v706:InvokeServer("spin")
				end)

				if not ok or type(result) ~= "table" then
					t32.spinPauseUntil = os.clock() + 10

					return
				end

				if result.prompted then
					t32.spinPauseUntil = os.clock() + 120

					return
				end

				if result.error then
					t32.spinPauseUntil = os.clock() + 15

					return
				end

				if type(result.state) == "table" then
					local state = result.state
					local now = os.clock()

					t32.spinState = state
					t32.spinStateAt = now
				end

				local result2 = result.result
				local id = type(result2) == "table" and (result2.id or result2.itemId or result2.item) or result2

				if type(id) == "table" then
					id = id.id
				end

				if id then
					local v713, v714 = v694(id)

					t32.lastSpin = v713 .. " (" .. v714 .. ")"
					NX.notify("Auto Spin", "You got " .. t32.lastSpin .. "!", 4)
				end

				t32.spinPauseUntil = os.clock() + 3.2

				return
			end
		end
	end)
	v691 = function()
		local v715 = v690(true)

		if not v715 or type(v715.owned) ~= "table" then
			return NX.notify("Items", "Could not read your items. Try again in the lobby.", 4)
		end

		local t58 = {}
		local v717, v718, v719 = pairs(v715.owned)

		for k, v in v717, v718, v719 do
			if type(k) == "number" and type(v) == "string" then
				t58[v] = true
			end

			if type(k) == "string" and v then
				t58[k] = true
			end
		end

		local t59 = {}
		local v723, v724, v725 = ipairs(t57)

		for _, v in v723, v724, v725 do
			if t58[v] and #t59 < 5 then
				t59[#t59 + 1] = v
			end
		end

		local v728, v729, v730 = pairs(t58)
		local v731 = geniter(v728, v729, v730)

		while true do
			local v732 = table.pack(v731())

			if v732[1] then
				local v733 = v732[2]

				if #t59 >= 5 then
					break
				end

				if not table.find(t59, v733) then
					t59[#t59 + 1] = v733
				end

				continue
			end

			break
		end

		if #t59 == 0 then
			return NX.notify("Items", "You don't own any items yet. Spin first.", 4)
		end

		local t60 = {}

		for i = 1, 5 do
			t60[i] = t59[i] or ""
		end

		if not pcall(function()
			v697():InvokeServer("loadout", t60)
		end) then
			return NX.notify("Items", "Could not change your loadout.", 4)
		end

		local t61 = {}
		local v737, v738, v739 = ipairs(t59)

		for _, v in v737, v738, v739 do
			t61[#t61 + 1] = v694(v)
		end

		t32.spinStateAt = 0

		return NX.notify("Items", "Loadout: " .. table.concat(t61, ", "), 5)
	end
	v692 = function()
		local function v742()
			return v392("Cash", "$" .. v401(v427()), "money")
		end
		local function v743()
			return v392("Spin Price", "$" .. v401(v702()), "info")
		end
		local function v744()
			local spinState = t32.spinState

			if spinState then
				return v392("Free Spins", v401(tonumber(spinState.freeSpins) or 0), "good")
			end

			return nil
		end
		local function v746()
			local spinState = t32.spinState

			if not spinState or type(spinState.owned) ~= "table" then
				return nil
			end

			local n5 = 0

			for _ in pairs(spinState.owned) do
				n5 += 1
			end

			return v392("Items Owned", tostring(n5), "info")
		end

		return v393({
			v742,
			v743,
			v744,
			v746,
			function()
				if t32.lastSpin then
					return v392("Last Spin", t32.lastSpin, "good")
				end

				return nil
			end
		})
	end
end

do
	v387(2, function()
		if t33.autoDiary then
			if not (os.clock() < t32.diaryNext) then
				t32.diaryNext = os.clock() + 45

				local Diary = v409("Diary", "Remotes", "Request")
				local v751 = v416()

				if not Diary or not v751 or type(v751.CATEGORIES) ~= "table" then
					return
				end

				local n6 = 0

				for _, category in ipairs(v751.CATEGORIES) do
					if not t33.autoDiary then
						break
					end

					for i = 1, 10 do
						local ok, result = pcall(function()
							return Diary:InvokeServer("claim", category.id)
						end)

						if not ok or type(result) ~= "table" or type(result.amount) ~= "number" then
							break
						end

						n6 += result.amount
						task.wait(0.3)
					end

					task.wait(0.2)
				end

				if n6 > 0 then
					t32.diaryTotal += n6
					NX.notify("Diary", "Claimed $" .. v401(n6) .. " in diary rewards!", 4)
				end

				return
			end
		end
	end)
end

local t62, t63, v760, v761

do
	local function v762(p186, p187)
		local v763 = string.gsub(string.gsub(tostring(p186 or ""), "%s+", ""), "^/+", "")

		if p187 and p187 > 0 and p187 < #v763 then
			v763 = string.sub(v763, 1, p187)
		end

		return v763
	end
	local function v764(p188)
		local t64 = {}

		for match in string.gmatch(t32.words, "[^,;%s]+") do
			local v767 = v762(match, p188)

			if v767 ~= "" then
				t64[#t64 + 1] = v767
			end
		end

		return t64
	end

	local t65 = {
		Good = {
			"safehouse",
			"medkit",
			"shield",
			"star",
			"peace",
			"love",
			"capybara",
			"fairy",
			"oasis",
			"bathtub",
			"sorry",
			"helicopter",
			"exit",
			"afk",
			"gojo",
			"tower",
			"igloo",
			"house",
			"firefighter",
			"food",
			"chillguy",
			"normal",
			"clear",
			"day",
			"rizz",
			"arise",
			"revive",
			"jesus",
			"dry"
		},
		Money = {
			"money",
			"chest",
			"treasure",
			"king",
			"diamond",
			"gift",
			"pinata",
			"please",
			"luckyblock|lucky_block|lucky"
		},
		Bad = {
			"troll",
			"dizzy",
			"swap",
			"teleport",
			"slow",
			"speed",
			"jump",
			"gravity",
			"ice",
			"oil",
			"glue",
			"fart",
			"sneeze",
			"dance",
			"sleep",
			"walk",
			"spin",
			"upside",
			"crazy",
			"bruh",
			"banana",
			"fall",
			"push",
			"mom",
			"bonk",
			"what",
			"baby",
			"pillows"
		},
		Brutal = {
			"tsunami",
			"lava",
			"meteor",
			"tornado",
			"earthquake",
			"volcano",
			"flood",
			"acid",
			"zone",
			"boulder",
			"quicksand",
			"airstrike",
			"landmine",
			"saw",
			"spikes",
			"pendulum",
			"lightning",
			"fire",
			"heat",
			"snow",
			"hail",
			"satellite",
			"sandstorm",
			"geyser",
			"storm"
		},
		Insane = {
			"nuke",
			"apocalypse",
			"snap",
			"supernova",
			"rumbling",
			"hell",
			"delete",
			"titanic",
			"reaper",
			"blackhole|black_hole",
			"domain",
			"kill",
			"die",
			"ban",
			"epidemia",
			"shrink",
			"destruction",
			"godzilla",
			"chaos"
		},
		Monsters = {
			"zombie",
			"clown",
			"ghost",
			"monster",
			"dragon",
			"alien",
			"giant",
			"vampire",
			"devil",
			"werewolf",
			"skeleton",
			"mummy",
			"ninja",
			"nextbot",
			"herobrine",
			"slenderman",
			"sirenhead",
			"scp",
			"skinwalker",
			"animatronic",
			"invisible",
			"spider",
			"snake",
			"shark",
			"dinosaur",
			"kingkong",
			"bear",
			"lion",
			"wolf",
			"crocodile",
			"octopus",
			"worm",
			"angel",
			"pirate",
			"tank",
			"seek",
			"noob",
			"mahoraga",
			"godzilla",
			"boss",
			"doom"
		},
		Powers = {
			"goku",
			"superman",
			"ironman",
			"hulk",
			"homelander",
			"titan",
			"sonic",
			"sukuna",
			"god",
			"hero",
			"gojo",
			"saitama",
			"admin",
			"spiderman",
			"luffy",
			"naruto",
			"kaioken",
			"time_stop|timestop",
			"energy_blast|energyblast"
		},
		Weapons = {
			"gun",
			"melee",
			"kill",
			"rpg",
			"minigun",
			"flamethrower",
			"katana",
			"chainsaw",
			"ak47",
			"sniper",
			"laser",
			"obby",
			"fortnite"
		},
		Memes = {
			"skibidi",
			"sigma",
			"67",
			"tung",
			"tralalero",
			"chimpanzini",
			"ballerina",
			"siuuu",
			"neymar",
			"ohio",
			"nyan",
			"oof",
			"mrbeast",
			"pikachu",
			"sans",
			"naruto",
			"luffy",
			"saitama",
			"bankai",
			"kaioken",
			"aura",
			"nokia",
			"error",
			"minecraft",
			"backrooms",
			"fortnite",
			"roblox",
			"circus",
			"moon"
		}
	}

	t62 = {
		"My Words",
		"Good",
		"Bad",
		"Brutal",
		"Insane",
		"Powers",
		"Money",
		"Monsters",
		"Weapons",
		"Memes"
	}

	local function v769(p189, p190)
		local t66 = {}
		local t67 = {}

		local function v772(p191)
			local v773 = string.lower(p191)

			if t67[v773] then
				return
			end

			t67[v773] = true
			t66[#t66 + 1] = p191
		end

		local v774 = false

		for _, v in ipairs(t62) do
			if p190[v] then
				v774 = true

				if v == "My Words" then
					for _, v2 in ipairs(v764(p189)) do
						v772(v2)
					end
				else
					for _, v2 in ipairs(t65[v]) do
						v772(v2)
					end
				end
			end
		end

		if not v774 then
			for _, v in ipairs(v764(p189)) do
				v772(v)
			end
		end

		return t66
	end
	local function v783(p192)
		local t68 = {}

		if type(t32.choices) ~= "table" then
			return t68
		end

		for _, choice in ipairs(t32.choices) do
			local v787 = v762(type(choice) == "table" and (choice.word or choice.text or choice[1]) or choice, p192)

			if v787 ~= "" then
				t68[#t68 + 1] = v787
			end
		end

		return t68
	end
	local function v788(p193)
		local WriterRemotes = v409("WriterRemotes", "WordPreview")

		if not WriterRemotes or not WriterRemotes:IsA("RemoteFunction") then
			return true
		end

		local u790 = false
		local u791

		task.spawn(function()
			local ok, result = pcall(function()
				return WriterRemotes:InvokeServer(p193, true)
			end)

			u791 = ok and result or nil
			u790 = true
		end)

		local v794 = os.clock() + 1.5

		while not u790 and os.clock() < v794 do
			task.wait()
		end

		if not u790 or type(u791) ~= "table" or type(u791.parts) ~= "table" then
			return true
		end

		for _, part in ipairs(u791.parts) do
			if type(part) == "table" and part.kept then
				return true
			end
		end

		return false
	end
	local function v797(p194)
		table.insert(t32.recent, 1, string.lower(p194))

		while #t32.recent > 15 do
			table.remove(t32.recent)
		end
	end
	local function v798(p195, p196, p197, p198, p199)
		local v799 = v769(p196, p199)
		local v800, v801, v802 = ipairs(v783(p196))

		for _, v in v800, v801, v802 do
			if p195 > #v799 then
				v799[#v799 + 1] = v
			end
		end

		if #v799 == 0 then
			return nil
		end

		local t69 = {}
		local t70 = {}
		local v807, v808, v809 = ipairs(v799)

		for _, v in v807, v808, v809 do
			local v812 = string.lower(string.match(v, "^[^|]+") or v)

			if table.find(t32.recent, v812) then
				t70[#t70 + 1] = v
			else
				t69[#t69 + 1] = v
			end
		end

		local v813 = #t69
		local n7 = -1

		for i = v813, 2, -1 do
			local v816 = math.random(1, i)
			local v817 = t69[i]

			t69[i] = t69[v816]
			t69[v816] = v817
		end

		local v818 = #t70
		local n8 = -1

		for i = v818, 2, -1 do
			local v821 = math.random(1, i)
			local v822 = t70[i]

			t70[i] = t70[v821]
			t70[v821] = v822
		end

		local v823 = t69
		local v824, v825, v826 = ipairs(t70)

		for _, v in v824, v825, v826 do
			v823[#v823 + 1] = v
		end

		local t71 = {}
		local t72 = {}
		local n9 = 0
		local v832, v833, v834 = ipairs(v823)
		local v835 = geniter(v832, v833, v834)

		while true do
			local v836 = table.pack(v835())

			if not v836[1] then
				break
			end

			local v837 = v836[3]

			if not (p195 <= #t71) and t32.turn == p197 then
				for match in string.gmatch(v837, "[^|]+") do
					local v839 = v762(match, p196)

					if v839 == "" then
						continue
					end

					if table.find(t71, v839) then
						continue
					end

					if p195 > #t72 and not table.find(t72, v839) then
						t72[#t72 + 1] = v839
					end

					n9 += 1

					if not (n9 > 8) and not (p198 < os.clock()) then
						if v788(v839) then
							t71[#t71 + 1] = v839

							break
						end

						continue
					end

					break
				end

				if not (n9 > 8) and not (p198 < os.clock()) then
					continue
				end
			end

			break
		end

		local v840, v841, v842 = ipairs(t72)

		for _, v in v840, v841, v842 do
			if p195 <= #t71 then
				break
			end

			if not table.find(t71, v) then
				t71[#t71 + 1] = v
			end
		end

		while p195 > #t71 and #t71 > 0 do
			t71[#t71 + 1] = t71[1]
		end

		return #t71 > 0 and t71 or nil
	end
	local function v845(p200, p201, p202, p203)
		local v846 = tonumber(p200) or 0

		t32.turn += 1

		local turn = t32.turn

		if v846 <= 0 then
			return
		end

		t32.choices = nil

		if not t33.autoWrite then
			return
		end

		local now = os.clock()

		task.spawn(function()
			local v849 = math.clamp(t33.writeDelay, 0.5, math.max(0.5, v846 - 5))

			task.wait(v849)

			if not t33.autoWrite or t32.turn ~= turn then
				return
			end

			local v850 = now + math.max(1, v846 - 2.5)
			local v851 = p202 == 2 and 2 or 1
			local wordSets = t32.wordSets

			if p203 == "duel" and next(t32.duelSets) then
				wordSets = t32.duelSets
			end

			local v853 = v798(v851, tonumber(p201), turn, v850, wordSets)

			while not v853 and os.clock() < v850 and t32.turn == turn do
				task.wait(0.25)
				v853 = v798(v851, tonumber(p201), turn, v850, wordSets)
			end

			if not v853 or not t33.autoWrite or t32.turn ~= turn then
				return
			end

			local WriterRemotes = v409("WriterRemotes", "SubmitWord")

			if not WriterRemotes then
				return
			end

			WriterRemotes:FireServer(table.unpack(v853))

			for _, v in ipairs(v853) do
				v797(v)
			end

			t32.written += 1
			t32.autoLast = table.concat(v853, " ")
			NX.notify("Auto Write", "Wrote: " .. t32.autoLast, 4)
		end)
	end

	local t73 = {
		weapons = "Weapons",
		monsters = "Monsters",
		animals = "Animals",
		nature = "Nature",
		weather = "Weather",
		disasters = "Disasters",
		places = "Places",
		food = "Food",
		objects = "Objects",
		memes = "Memes & Powers"
	}

	t63 = {
		"All Words",
		"Weapons",
		"Monsters",
		"Animals",
		"Nature",
		"Weather",
		"Disasters",
		"Places",
		"Food",
		"Objects",
		"Memes & Powers"
	}

	local function v858()
		return v411("catalog", "Diary", "DiaryCatalog")
	end

	v760 = function()
		local v859 = v858()

		if not v859 or type(v859.all) ~= "function" then
			return v391("Word list is still loading...", "muted")
		end

		local v860 = string.lower(string.match(t32.search or "", "^%s*(.-)%s*$") or "")

		if v860 == "" and not t32.browse then
			return v391("Pick a category or search for a word or an effect (heal, money, fire, fly...).", "muted")
		end

		local t74 = {}
		local v862 = v384(v859.all) or {}

		for k, v in pairs(v862) do
			if type(v) == "table" and type(v.line) == "string" then
				local v865 = not t32.browse or t32.browse == "All Words" or t73[v.cat] == t32.browse
				local v866 = v384(v859.displayName, v) or string.gsub(tostring(k), "_", " ")
				local v867 = string.lower(tostring(v866) .. " " .. tostring(k) .. " " .. v.line)

				if v865 then
					if v860 == "" or string.find(v867, v860, 1, true) then
						t74[#t74 + 1] = {
							name = tostring(v866),
							line = v.line
						}
					end
				end
			end
		end

		table.sort(t74, function(p204, p205)
			return p204.name < p205.name
		end)

		if #t74 == 0 then
			return v391("No words found.", "muted")
		end

		local t75 = { v392("Found", #t74 .. " words", "info") }

		for i = 1, math.min(#t74, 40) do
			t75[#t75 + 1] = v391(t74[i].name, "money") .. "  " .. v391(t74[i].line, "muted")
		end

		if #t74 > 40 then
			t75[#t75 + 1] = v391("+" .. #t74 - 40 .. " more. Search to narrow it down.", "muted")
		end

		return table.concat(t75, "\n")
	end
	v761 = function()
		local WriterRemotes = ReplicatedStorage:WaitForChild("WriterRemotes", 30)

		if not WriterRemotes or not t32.alive then
			return
		end

		local WriterPrompt = WriterRemotes:WaitForChild("WriterPrompt", 10)
		local WriterSuggestions

		if WriterPrompt and WriterPrompt:IsA("RemoteEvent") then
			v383(WriterPrompt.OnClientEvent:Connect(v845))
			WriterSuggestions = WriterRemotes:WaitForChild("WriterSuggestions", 10)
		else
			WriterSuggestions = WriterRemotes:WaitForChild("WriterSuggestions", 10)
		end

		if WriterSuggestions and WriterSuggestions:IsA("RemoteEvent") then
			v383(WriterSuggestions.OnClientEvent:Connect(function(p206, p207)
				if p206 == "choices" and type(p207) == "table" then
					t32.choices = p207
				end
			end))
		end

		local WordAnnounced = WriterRemotes:WaitForChild("WordAnnounced", 10)

		if WordAnnounced and WordAnnounced:IsA("RemoteEvent") then
			v383(WordAnnounced.OnClientEvent:Connect(function(p208)
				if type(p208) ~= "string" then
					return
				end

				local v874 = string.match(p208, "^(.-) said <i>")
				local v875 = string.match(p208, "<i>(.-)</i>")

				t32.lastWriter = v874 and string.gsub(v874, "<[^>]+>", "") or nil
				t32.lastWord = v875 and string.gsub(v875, "<[^>]+>", "") or string.gsub(p208, "<[^>]+>", "")

				if v875 then
					task.spawn(v513, t32.lastWord)
				end
			end))
		end
	end
end

local function v876()
	local function v877()
		local attribute = LocalPlayer:GetAttribute("WriterChance")

		if type(attribute) == "number" then
			return v392("Writer Chance", string.format("%d%%", math.floor(attribute + 0.5)), "good")
		end

		return v392("Writer Chance", "Waiting for match", "muted")
	end
	local function v879()
		local attribute = LocalPlayer:GetAttribute("WriterQueuePos")

		if type(attribute) == "number" then
			return v392("Queue Position", "#" .. tostring(attribute), "info")
		end

		return nil
	end
	local function v881()
		local WriterRemotes = v409("WriterRemotes")
		local attribute = WriterRemotes and WriterRemotes:GetAttribute("NextWriterAt")

		if type(attribute) ~= "number" then
			return nil
		end

		local v884 = attribute - v430()

		if v884 <= 0 then
			return nil
		end

		return v392("Next Writer In", v399(v884), "info")
	end
	local function v885()
		if LocalPlayer:GetAttribute("WroteThisMatch") == true then
			return v392("This Match", "You already wrote", "warn")
		end

		return nil
	end
	local function v886()
		if t32.written <= 0 then
			return nil
		end

		return v392("Auto Written", t32.written .. "  (last: " .. tostring(t32.autoLast) .. ")", "good")
	end

	return v393({
		v877,
		v879,
		v881,
		v885,
		v886,
		function()
			if not t32.lastWord then
				return nil
			end

			local v887 = t32.lastWriter and " by " .. t32.lastWriter

			return v392("Last Word", t32.lastWord .. (v887 or ""), "money")
		end
	})
end
local function v888()
	local function v889()
		local MatchInfo = v409("MatchInfo")
		local attribute = MatchInfo and MatchInfo:GetAttribute("Phase")
		local attribute2 = MatchInfo and MatchInfo:GetAttribute("AliveCount")
		local v893 = type(attribute) == "string" and attribute or "Lobby"

		if type(attribute2) == "number" and attribute == "Running" then
			v893 ..= "  |  " .. attribute2 .. " alive"
		end

		return v392("Match", v893, attribute == "Running" and "good" or "muted")
	end
	local function v894()
		local _, v896 = v417()

		if not v896 then
			return v392("You", "Respawning", "muted")
		end

		if v896.Health <= 0 then
			return v392("You", "Dead", "bad")
		end

		if not v425() then
			return v392("You", "Not in match", "muted")
		end

		local v897 = v896.MaxHealth > 0 and math.floor(v896.Health / v896.MaxHealth * 100) or 0

		return v392("Health", v897 .. "%", v897 > 50 and "good" or v897 > 25 and "warn" or "bad")
	end
	local function v898()
		if Workspace:GetAttribute("HungerOn") ~= true then
			return nil
		end

		local attribute = LocalPlayer:GetAttribute("Hunger")

		if type(attribute) == "number" then
			return v392("Hunger", math.floor(attribute) .. "%", attribute > 35 and "good" or "bad")
		end

		return nil
	end
	local function v900()
		local attribute = LocalPlayer:GetAttribute("BodyTemp")

		if type(attribute) ~= "number" or math.abs(attribute) < 20 then
			return nil
		end

		return v392("Body Temp", (attribute < 0 and "Cold " or "Hot ") .. math.floor(math.abs(attribute)) .. "%", math.abs(attribute) >= 60 and "bad" or "warn")
	end
	local function v902()
		if t32.bunkered then
			return v392("Danger", "Nuke - you're in the bunker", "warn")
		end

		if t33.smartDodge and os.clock() < t32.skyUntil and t32.threat then
			return v392("Danger", tostring(t32.threat) .. " - waiting it out in the sky", "warn")
		end

		if t33.smartDodge and os.clock() < t32.umbrellaUntil and t32.threat then
			return v392("Danger", tostring(t32.threat) .. " falling from the sky", "warn")
		end

		return nil
	end
	local function v903()
		return v392("Cash", "$" .. v401(v427()), "money")
	end
	local function v904()
		local attribute = LocalPlayer:GetAttribute("MatchCash")

		if type(attribute) == "number" then
			return v392("Match Cash", "$" .. v401(attribute), "money")
		end

		return nil
	end

	return v393({
		v889,
		v894,
		v898,
		v900,
		v902,
		v903,
		v904,
		function()
			if t32.collected <= 0 then
				return nil
			end

			return v392("Bills Collected", v401(t32.collected), "money")
		end
	})
end

local t76 = {
	speedBase = nil,
	jumpBase = nil
}

v383(RunService.Heartbeat:Connect(function()
	if not t33.speed and not t33.jump then
		return
	end

	local _, v908 = v421()

	if not v908 then
		return
	end

	if t33.speed then
		t76.speedBase = t76.speedBase or v908.WalkSpeed

		if v908.WalkSpeed ~= t33.speedValue then
			v908.WalkSpeed = t33.speedValue
		end
	end

	if t33.jump then
		if v908.UseJumpPower then
			t76.jumpBase = t76.jumpBase or {
				power = true,
				value = v908.JumpPower
			}

			if v908.JumpPower ~= t33.jumpValue then
				v908.JumpPower = t33.jumpValue
			end
		else
			t76.jumpBase = t76.jumpBase or {
				power = false,
				value = v908.JumpHeight
			}

			local jumpHeight = t33.jumpValue * t33.jumpValue / (2 * Workspace.Gravity)

			if math.abs(v908.JumpHeight - jumpHeight) > 0.01 then
				v908.JumpHeight = jumpHeight
			end
		end
	end
end))

local function v910(p209)
	t33.speed = p209

	if not p209 then
		local _, v912 = v417()

		if v912 and t76.speedBase then
			v912.WalkSpeed = t76.speedBase
		end

		t76.speedBase = nil
	end
end
local function v913(p210)
	t33.jump = p210

	if not p210 then
		local _, v915 = v417()
		local jumpBase = t76.jumpBase

		if v915 and jumpBase then
			if jumpBase.power then
				v915.JumpPower = jumpBase.value
			else
				v915.JumpHeight = jumpBase.value
			end
		end

		t76.jumpBase = nil
	end
end

v383(UserInputService.JumpRequest:Connect(function()
	if not t33.infJump then
		return
	end

	local _, v918 = v421()

	if v918 then
		v918:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end))

local t77 = {
	saved = {}
}

do
	v383(RunService.Stepped:Connect(function()
		if not t33.noclip then
			return
		end

		local Character = LocalPlayer.Character

		if not Character then
			return
		end

		for _, descendant in ipairs(Character:GetDescendants()) do
			if descendant:IsA("BasePart") and descendant.CanCollide then
				if t77.saved[descendant] == nil then
					t77.saved[descendant] = true
				end

				descendant.CanCollide = false
			end
		end
	end))
end

local function v923(p211)
	t33.noclip = p211

	if not p211 then
		for k in pairs(t77.saved) do
			if k.Parent then
				pcall(function()
					k.CanCollide = true
				end)
			end
		end

		table.clear(t77.saved)
	end
end
local function v925()
	if t40.velocity then
		pcall(function()
			t40.velocity:Destroy()
		end)
	end

	if t40.gyro then
		pcall(function()
			t40.gyro:Destroy()
		end)
	end

	t40.velocity = nil
	t40.gyro = nil

	local _, v927 = v417()

	if v927 then
		pcall(function()
			v927.PlatformStand = false
			v927:ChangeState(Enum.HumanoidStateType.Freefall)
		end)
	end
end

local v928, v929

do
	local function v930()
		local _, v932, v933 = v421()

		if not v933 then
			return
		end

		if t40.velocity and t40.velocity.Parent == v933 then
			return
		end

		v925()

		local BodyVelocity = Instance.new("BodyVelocity")

		BodyVelocity.Name = "NEOX_FlyVelocity"
		BodyVelocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
		BodyVelocity.Velocity = Vector3.zero
		BodyVelocity.P = 10000
		BodyVelocity.Parent = v933

		local BodyGyro = Instance.new("BodyGyro")

		BodyGyro.Name = "NEOX_FlyGyro"
		BodyGyro.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
		BodyGyro.P = 30000
		BodyGyro.CFrame = v933.CFrame
		BodyGyro.Parent = v933
		t40.velocity = BodyVelocity
		t40.gyro = BodyGyro
		v932.PlatformStand = true
	end

	v383(RunService.RenderStepped:Connect(function()
		if not t33.fly then
			return
		end

		local _, v937, v938 = v421()

		if not v938 then
			return
		end

		if not t40.velocity or t40.velocity.Parent ~= v938 then
			v930()
		end

		if not t40.velocity then
			return
		end

		local CurrentCamera = Workspace.CurrentCamera

		if not CurrentCamera then
			return
		end

		local LookVector = CurrentCamera.CFrame.LookVector
		local vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)
		local Unit = vector3.Magnitude > 0.01 and vector3.Unit or Vector3.new(0, 0, -1)
		local vector32 = Vector3.new(-Unit.Z, 0, Unit.X)
		local MoveDirection = v937.MoveDirection
		local v945 = LookVector * MoveDirection:Dot(Unit) + CurrentCamera.CFrame.RightVector * MoveDirection:Dot(vector32)

		if not UserInputService:GetFocusedTextBox() then
			if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
				v945 += Vector3.new(0, 1, 0)
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
				v945 -= Vector3.new(0, 1, 0)
			end
		end

		local vector33 = v945.Magnitude > 0.01 and v945.Unit * t33.flySpeed or Vector3.zero
		local v947 = v438()

		if v947 and v947.floor and v947.floor + 150 < v938.Position.Y and vector33.Y > 0 then
			vector33 = Vector3.new(vector33.X, 0, vector33.Z)
		end

		t40.velocity.Velocity = vector33
		t40.gyro.CFrame = CFrame.new(v938.Position, v938.Position + Unit)
		v937.PlatformStand = true
	end))

	local t78 = {
		target = nil,
		part = nil,
		lastClick = 0,
		hooked = false
	}
	local VirtualInputManager

	pcall(function()
		VirtualInputManager = game:GetService("VirtualInputManager")
	end)

	local function v950()
		local t79 = {}
		local t80 = {}

		for _, v in ipairs({
			"Creature",
			"Shootable",
			"Soldier"
		}) do
			for _, v2 in ipairs(CollectionService:GetTagged(v)) do
				if not t80[v2] and (v2:IsA("Model") or v2:IsA("BasePart")) and v2:IsDescendantOf(Workspace) and v2:GetAttribute("ShotDead") ~= true then
					t80[v2] = true
					t79[#t79 + 1] = v2
				end
			end
		end

		return t79
	end
	local function v957()
		local t81 = {}

		if t33.aimMonsters then
			for _, v in ipairs(v950()) do
				t81[#t81 + 1] = v
			end
		end

		for _, player in ipairs(Players:GetPlayers()) do
			local Character = player.Character

			if player ~= LocalPlayer and Character and Character:GetAttribute("SpectateAlive") ~= false then
				t81[#t81 + 1] = Character
			end
		end

		local BotCharacters = Workspace:FindFirstChild("BotCharacters")

		if BotCharacters then
			for _, child in ipairs(BotCharacters:GetChildren()) do
				if child:IsA("Model") then
					t81[#t81 + 1] = child
				end
			end
		end

		return t81
	end
	local function v967()
		local Character = LocalPlayer.Character
		local Tool = Character and Character:FindFirstChildOfClass("Tool")

		if not Tool then
			return nil
		end

		if Tool:GetAttribute("WeaponId") then
			return Tool, "gun"
		end

		if Tool:GetAttribute("MeleeId") then
			return Tool, "melee"
		end

		return nil
	end
	local function v970(p212)
		if p212:IsA("BasePart") then
			return p212
		end

		local Head = p212:FindFirstChild("Head") or p212:FindFirstChild("UpperTorso") or p212:FindFirstChild("Torso") or p212:FindFirstChild("HumanoidRootPart")

		if Head and Head:IsA("BasePart") then
			return Head
		end

		return p212.PrimaryPart or p212:FindFirstChildWhichIsA("BasePart", true)
	end

	local raycastParams = RaycastParams.new()

	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.IgnoreWater = true

	local function v973(p213, p214, p215)
		local hit = Workspace:Raycast(p213, p214.Position - p213, raycastParams)

		return not hit or hit.Instance == p215 or hit.Instance:IsDescendantOf(p215)
	end
	local function v975(p216)
		local CurrentCamera = Workspace.CurrentCamera
		local _, _, v979 = v421()

		if not CurrentCamera or not v979 then
			return nil
		end

		local Position = CurrentCamera.CFrame.Position
		local LookVector = CurrentCamera.CFrame.LookVector
		local v982 = math.cos(math.rad(t33.aimFov))
		local filterDescendantsInstances = { CurrentCamera }

		if LocalPlayer.Character then
			filterDescendantsInstances[2] = LocalPlayer.Character
		end

		raycastParams.FilterDescendantsInstances = filterDescendantsInstances

		local t82 = {}

		for _, v in ipairs(v957()) do
			local Humanoid = v:FindFirstChildOfClass("Humanoid")
			local v988 = v970(v)
			local v989 = Players:GetPlayerFromCharacter(v) ~= nil
			local v990 = Humanoid and Humanoid.Health > 0 or not Humanoid and not v989 and v:GetAttribute("ShotDead") ~= true

			if v988 and v990 and not v:FindFirstChildOfClass("ForceField") then
				local v991 = v988.Position - Position
				local Magnitude = v991.Magnitude

				if Magnitude > 0.5 and Magnitude < 700 then
					local v993 = v991.Unit:Dot(LookVector)
					local Magnitude2 = (v988.Position - v979.Position).Magnitude

					if v993 >= v982 or p216 == "melee" and Magnitude2 <= 12 then
						t82[#t82 + 1] = {
							model = v,
							part = v988,
							score = p216 == "melee" and -Magnitude2 or v993
						}
					end
				end
			end
		end

		table.sort(t82, function(p217, p218)
			return p217.score > p218.score
		end)

		for i = 1, math.min(#t82, 6) do
			local v996 = t82[i]

			if v973(Position, v996.part, v996.model) then
				return v996.model, v996.part
			end
		end

		return nil
	end
	local function v997()
		local ViewportSize

		if type(mouse1click) == "function" then
			if pcall(mouse1click) then
				return
			end

			if not VirtualInputManager then
				return
			end

			local CurrentCamera = Workspace.CurrentCamera

			ViewportSize = CurrentCamera and CurrentCamera.ViewportSize
		else
			if not VirtualInputManager then
				return
			end

			local CurrentCamera = Workspace.CurrentCamera

			ViewportSize = CurrentCamera and CurrentCamera.ViewportSize
		end

		ViewportSize = ViewportSize or Vector2.new(800, 600)
		pcall(function()
			VirtualInputManager:SendMouseButtonEvent(ViewportSize.X / 2, ViewportSize.Y / 2, 0, true, game, 0)
			VirtualInputManager:SendMouseButtonEvent(ViewportSize.X / 2, ViewportSize.Y / 2, 0, false, game, 0)
		end)
	end
	local function v1001(p219)
		local _, v1003 = v421()
		local Backpack = LocalPlayer:FindFirstChildOfClass("Backpack")

		if not v1003 or not Backpack then
			return
		end

		local v1005
		local v1006

		for _, child in ipairs(Backpack:GetChildren()) do
			if child:IsA("Tool") then
				if child:GetAttribute("WeaponId") and not v1005 then
					v1005 = child
				end

				if child:GetAttribute("MeleeId") and not v1006 then
					v1006 = child
				end
			end
		end

		local v1009 = p219 <= 12 and v1006 or v1005 or v1006

		if v1009 then
			pcall(function()
				v1003:EquipTool(v1009)
			end)
		end
	end
	local function v1010()
		if not t32.alive then
			return
		end

		if not t33.aimLock then
			if not t33.silentAim and not t33.autoAttack then
				t78.target = nil
				t78.part = nil

				return
			end
		end

		local v1011, v1012 = v967()

		if not v1011 then
			t78.target = nil
			t78.part = nil

			if t33.autoAttack and os.clock() - t78.lastClick > 1 then
				local v1013, v1014 = v975("melee")
				local _, _, v1017 = v421()

				if v1013 and v1014 and v1017 then
					t78.lastClick = os.clock()
					v1001((v1014.Position - v1017.Position).Magnitude)
				end
			end

			return
		end

		local v1018, v1019 = v975(v1012)

		t78.target = v1018
		t78.part = v1019

		if not v1019 then
			return
		end

		local CurrentCamera = Workspace.CurrentCamera

		if t33.aimLock or t33.autoAttack and v1012 == "melee" then
			CurrentCamera.CFrame = CFrame.lookAt(CurrentCamera.CFrame.Position, v1019.Position)
		end

		if t33.autoAttack and os.clock() - t78.lastClick > 0.09 and not UserInputService:GetFocusedTextBox() then
			local _, _, v1023 = v421()

			if v1023 and (v1019.Position - v1023.Position).Magnitude <= (v1012 == "melee" and 12 or 600) then
				t78.lastClick = os.clock()
				v997()
			end
		end
	end

	if not pcall(function()
		RunService:BindToRenderStep("NEOX_Aim", Enum.RenderPriority.Camera.Value + 1, v1010)
	end) then
		v383(RunService.RenderStepped:Connect(v1010))
	end

	v928 = function()
		if t78.hooked then
			return true
		end

		local Compat = v368.Compat
		local WeaponSystem = v409("WeaponSystem", "Remotes", "Fire")

		if not Compat or not Compat.HookMeta or not WeaponSystem then
			return false
		end

		local GetNamecallMethod = Compat.Api and Compat.Api.GetNamecallMethod

		if type(GetNamecallMethod) ~= "function" then
			return false
		end

		local v1027

		v1027 = Compat.HookMeta(game, "__namecall", function(p220, ...)
			if p220 == WeaponSystem and t33.silentAim and t78.part and GetNamecallMethod() == "FireServer" then
				local v1028 = ...
				local value = select(2, ...)
				local part = t78.part

				if typeof(v1028) == "Vector3" and type(value) == "table" and part.Parent then
					local Unit = (part.Position - v1028).Unit

					for _, v in ipairs(value) do
						if type(v) == "table" then
							v[1] = Unit

							if #v >= 2 or v[2] ~= nil or v[3] ~= nil then
								v[2] = part
								v[3] = part.Position
							end
						end
					end

					return v1027(p220, v1028, value, select(3, ...))
				end
			end

			return v1027(p220, ...)
		end)
		t78.hooked = v1027 ~= nil

		return t78.hooked
	end
	v929 = function(p221)
		t33.fly = p221

		if p221 then
			v930()
		else
			v925()
		end
	end

	local t83 = {
		items = {},
		folder = nil
	}

	local function createFolder()
		if t83.folder and t83.folder.Parent then
			return t83.folder
		end

		local Folder = Instance.new("Folder")

		Folder.Name = "NEOX_ESP"

		local hui

		pcall(function()
			if type(gethui) == "function" then
				hui = gethui()
			end
		end)

		if not hui then
			pcall(function()
				hui = game:GetService("CoreGui")
			end)
		end

		if not pcall(function()
			Folder.Parent = hui
		end) or not Folder.Parent then
			Folder.Parent = LocalPlayer:WaitForChild("PlayerGui")
		end

		t83.folder = Folder

		return Folder
	end
	local function v1038(p222)
		local v1039 = t83.items[p222]

		if not v1039 then
			return
		end

		if v1039.highlight then
			pcall(function()
				v1039.highlight:Destroy()
			end)
		end

		if v1039.label then
			pcall(function()
				v1039.label:Destroy()
			end)
		end

		t83.items[p222] = nil
	end
	local function createBillboardGui(p223, p224)
		local BillboardGui = Instance.new("BillboardGui")

		BillboardGui.Name = "NEOX_Label"
		BillboardGui.AlwaysOnTop = true
		BillboardGui.Size = UDim2.fromOffset(p224 or 180, 34)
		BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
		BillboardGui.LightInfluence = 0
		BillboardGui.MaxDistance = 2000

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Name = "Text"
		TextLabel.BackgroundTransparency = 1
		TextLabel.Size = UDim2.fromScale(1, 1)
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.TextSize = 13
		TextLabel.TextColor3 = p223
		TextLabel.TextStrokeTransparency = 0.4
		TextLabel.TextWrapped = true
		TextLabel.Parent = BillboardGui

		return BillboardGui
	end
	local function v1043(p225, p226, p227, p228, p229, p230, p231)
		local v1044 = t83.items[p225]

		if not v1044 then
			v1044 = {}
			t83.items[p225] = v1044
		end

		v1044.seen = true

		local v1045 = createFolder()

		if p230 then
			if not v1044.highlight or not v1044.highlight.Parent then
				local Highlight = Instance.new("Highlight")

				Highlight.Name = "NEOX_Highlight"
				Highlight.FillTransparency = 0.75
				Highlight.OutlineTransparency = 0
				Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				Highlight.Parent = v1045
				v1044.highlight = Highlight
			end

			v1044.highlight.Adornee = p226
			v1044.highlight.FillColor = p229
			v1044.highlight.OutlineColor = p229
		elseif v1044.highlight then
			pcall(function()
				v1044.highlight:Destroy()
			end)
			v1044.highlight = nil
		end

		if not v1044.label or not v1044.label.Parent then
			v1044.label = createBillboardGui(p229, p231)
			v1044.label.Parent = v1045
		end

		v1044.label.Adornee = p227

		local Text = v1044.label:FindFirstChild("Text")

		if Text and Text.Text ~= p228 then
			Text.Text = p228
		end
	end
	local function v1048(p232)
		if p232:IsA("BasePart") then
			return p232
		end

		if p232:IsA("Model") then
			return p232.PrimaryPart or p232:FindFirstChild("HumanoidRootPart") or p232:FindFirstChild("Head") or p232:FindFirstChildWhichIsA("BasePart", true)
		end

		return nil
	end

	v387(0.3, function()
		local espPlayers = t33.espPlayers or t33.espCreatures or t33.espMoney

		for _, item in pairs(t83.items) do
			item.seen = false
		end

		if espPlayers then
			local _, _, v1054 = v417()
			local Position = v1054 and v1054.Position or Workspace.CurrentCamera and Workspace.CurrentCamera.CFrame.Position or Vector3.zero
			local n10 = 0

			if t33.espPlayers then
				for _, player in ipairs(Players:GetPlayers()) do
					if player ~= LocalPlayer and player.Character then
						local Character = player.Character
						local Humanoid = Character:FindFirstChildOfClass("Humanoid")
						local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart") or Character:FindFirstChild("Head")

						if Humanoid and HumanoidRootPart and Humanoid.Health > 0 then
							local v1062 = math.floor((HumanoidRootPart.Position - Position).Magnitude)
							local v1063 = Humanoid.MaxHealth > 0 and math.floor(Humanoid.Health / Humanoid.MaxHealth * 100) or 0

							n10 += 1
							v1043(Character, Character, HumanoidRootPart, player.DisplayName .. "  " .. v1063 .. "%  [" .. v1062 .. "]", Color3.fromHex("#c4b5fd"), n10 <= 20)
						end
					end
				end
			end

			if t33.espCreatures then
				for _, v in ipairs(v950()) do
					if v:IsDescendantOf(Workspace) then
						local v1066 = v1048(v)

						if v1066 then
							local v1067 = math.floor((v1066.Position - Position).Magnitude)

							n10 += 1
							v1043(v, v, v1066, string.gsub(v.Name, "_", " ") .. "  [" .. v1067 .. "]", Color3.fromHex("#ff5a5a"), n10 <= 30 and v1067 < 600)
						end
					end
				end
			end

			if t33.espMoney then
				for _, v in ipairs(v667()) do
					v1043(v, v, v, "$  [" .. math.floor((v.Position - Position).Magnitude) .. "]", Color3.fromHex("#8cff3c"), false, 90)
				end
			end
		end

		for k, item in pairs(t83.items) do
			if not item.seen then
				v1038(k)
			end
		end
	end)

	local function v1072()
		for k in pairs(t83.items) do
			v1038(k)
		end

		if t83.folder then
			pcall(function()
				t83.folder:Destroy()
			end)
		end

		t83.folder = nil
	end

	v383(LocalPlayer.CharacterAdded:Connect(function(character)
		t76.speedBase = nil
		t76.jumpBase = nil
		table.clear(t77.saved)
		t40.velocity = nil
		t40.gyro = nil
		task.spawn(v444, character)
	end))

	if LocalPlayer.Character then
		task.spawn(v444, LocalPlayer.Character)
	end

	v383(LocalPlayer.Idled:Connect(function()
		if not t32.alive or not t32.antiAfk then
			return
		end

		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)
	end))

	local function v1074()
		local t84 = {
			request,
			http_request,
			syn and syn.request,
			http and http.request,
			fluxus and fluxus.request
		}

		for _, v in ipairs(t84) do
			if type(v) == "function" then
				return v
			end
		end

		return nil
	end
	local function v1078(p233)
		local Body
		local v1080 = v1074()

		if v1080 then
			local ok, result = pcall(v1080, {
				Url = p233,
				Method = "GET"
			})

			if ok and type(result) == "table" and (result.StatusCode == nil or result.StatusCode == 200) then
				Body = result.Body
			end
		end

		if not Body then
			local ok, result = pcall(function()
				return game:HttpGet(p233)
			end)

			if ok then
				Body = result
			end
		end

		if type(Body) ~= "string" then
			return nil
		end

		local ok, result = pcall(function()
			return HttpService:JSONDecode(Body)
		end)
		local v1087 = ok and type(result) == "table" and result or nil

		return v1087
	end
	local function v1088()
		if t32.hopping then
			return
		end

		t32.hopping = true
		NX.notify("Server", "Looking for a new server...", 3)

		local t85 = {}
		local nextPageCursor

		for i = 1, 3 do
			local v1092 = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Desc&limit=100"

			if nextPageCursor then
				v1092 ..= "&cursor=" .. nextPageCursor
			end

			local v1093 = v1078(v1092)

			if v1093 and type(v1093.data) == "table" then
				for _, v in ipairs(v1093.data) do
					local v1096 = tonumber(v.playing)
					local v1097 = tonumber(v.maxPlayers)

					if v.id ~= game.JobId and v1096 and v1097 and v1096 < v1097 then
						t85[#t85 + 1] = v
					end
				end

				nextPageCursor = v1093.nextPageCursor

				if nextPageCursor and not (#t85 >= 40) then
					continue
				end
			end

			break
		end

		if #t85 == 0 then
			t32.hopping = false
			NX.notify("Server", "No other server found right now. Try again soon.", 4)

			return
		end

		local v1098 = t85[math.random(1, #t85)]

		NX.notify("Server", "Joining a server with " .. tostring(v1098.playing) .. " players...", 3)

		if not pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, v1098.id, LocalPlayer)
		end) then
			NX.notify("Server", "Teleport failed. Try again.", 3)
		end

		task.delay(10, function()
			t32.hopping = false
		end)
	end

	local t86 = {
		saved = nil
	}

	local function v1100(p234)
		local Lighting = game:GetService("Lighting")

		if not p234 then
			local saved = t86.saved

			if not saved then
				return
			end

			t86.saved = nil
			pcall(function()
				Lighting.GlobalShadows = saved.shadows
			end)

			for _, effect in ipairs(saved.effects) do
				if effect.Parent then
					pcall(function()
						effect.Enabled = true
					end)
				end
			end

			if saved.quality then
				pcall(function()
					settings().Rendering.QualityLevel = saved.quality
				end)
			end

			pcall(function()
				Workspace.Terrain.Decoration = true
			end)

			return
		end

		if t86.saved then
			return
		end

		t86.saved = {
			shadows = Lighting.GlobalShadows,
			effects = {}
		}
		pcall(function()
			t86.saved.quality = settings().Rendering.QualityLevel
		end)
		Lighting.GlobalShadows = false

		for _, child in ipairs(Lighting:GetChildren()) do
			if child:IsA("PostEffect") and child.Enabled then
				child.Enabled = false
				t86.saved.effects[#t86.saved.effects + 1] = child
			end
		end

		pcall(function()
			settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
		end)
		pcall(function()
			Workspace.Terrain.Decoration = false
		end)
	end
	local function v1107()
		local Window = NX.Window

		return Window ~= nil and Window.Closed ~= true
	end
	local function v1109(p235, p236)
		task.spawn(function()
			task.wait(0.1)

			local v1110 = true
			local v1111

			while t32.alive do
				if v1110 or v1107() then
					v1110 = false

					local v1112 = v384(p236)

					if type(v1112) == "string" and v1112 ~= v1111 then
						local exitTo

						repeat
							local v1114 = v1112

							pcall(function()
								p235:SetText(v1112)
							end)
							exitTo = nil

							while true do
								task.wait(1)

								if t32.alive then
									if v1107() then
										v1112 = v384(p236)

										if type(v1112) == "string" and v1112 ~= v1114 then
											exitTo = 1

											break
										end
									end
								else
									break
								end
							end
						until exitTo ~= 1

						return
					end

					task.wait(1)
				else
					task.wait(1)
				end
			end
		end)
	end
	local function v1115()
		t32.alive = false
		pcall(v1100, false)
		pcall(function()
			RunService:UnbindFromRenderStep("NEOX_Aim")
		end)

		for k in pairs(t39.disabled) do
			pcall(function()
				k:Enable()
			end)
		end

		table.clear(t39.disabled)

		for k in pairs(t50.disabled) do
			pcall(function()
				k:Enable()
			end)
		end

		table.clear(t50.disabled)
		v925()
		v511()
		v1072()

		for _, v in ipairs(t34) do
			pcall(function()
				v:Disconnect()
			end)
		end

		table.clear(t34)
	end

	local v1120 = v391("Updating...", "muted")

	local function v1121(p237, p238, p239)
		local v1122 = NX.card(p237, p238)
		local ok, result = pcall(p239, v1122)

		if not ok then
			warn("[NEOX HUB] " .. p237 .. "/" .. p238 .. ": " .. tostring(result))
			pcall(function()
				v1122:AddParagraph({
					Title = "This section hit an error",
					Content = tostring(result)
				})
			end)
		end
	end
	local function v1125(p240)
		local function v1126(p241)
			t33[p240] = p241
		end

		return v1126
	end
	local function v1127()
		v1121("Survival", "Status", function(p242)
			v1109(p242:AddParagraph({
				Title = "Survival",
				Content = v1120
			}), v888)
		end)
		v1121("Survival", "Dodging", function(p243)
			p243:AddToggle("SmartDodge", {
				Text = "Auto Dodge Disasters",
				Callback = function(p244)
					t33.smartDodge = p244

					if not p244 then
						t32.skyUntil = 0
						t32.umbrellaUntil = 0
					end
				end
			})
			p243:AddToggle("AutoBunker", {
				Text = "Auto Nuke Bunker",
				Callback = v1125("autoBunker")
			})
			p243:AddToggle("DodgeMonsters", {
				Text = "Auto Dodge Monsters",
				Callback = v1125("dodgeMonsters")
			})
			p243:AddToggle("SkyPlatform", {
				Text = "Sky Safe Platform",
				Callback = function(p245)
					t33.skyPad = p245

					if not p245 then
						return v511()
					end

					if v425() then
						v512()
					else
						NX.notify("Sky Platform", "It shows up as soon as you're in a match.", 4)
					end

					return nil
				end
			})
			p243:AddSlider("PadHeight", {
				Text = "Platform Height",
				Min = 40,
				Max = 140,
				Default = 80,
				Callback = v646
			})
		end)
		v1121("Survival", "Protection", function(p246)
			p246:AddToggle("AntiRagdoll", {
				Text = "Anti Ragdoll & Knockback",
				Callback = v443
			})
			p246:AddToggle("BlockEffects", {
				Text = "Block Pulls, Wind & Control Tricks",
				Callback = v643
			})
			p246:AddToggle("BreakFree", {
				Text = "Auto Break Free From Grabs",
				Callback = v1125("breakFree")
			})
			p246:AddToggle("StayInside", {
				Text = "Never Leave The Map",
				Callback = v1125("stayInside")
			})
			p246:AddToggle("WaterEscape", {
				Text = "Auto Get Out Of Water",
				Callback = v1125("waterEscape")
			})
			p246:AddToggle("NoFallDamage", {
				Text = "No Fall Damage",
				Callback = v1125("noFall")
			})
		end)
		v1121("Survival", "Auto Items", function(p247)
			p247:AddToggle("AutoHeal", {
				Text = "Auto Heal",
				Callback = v1125("autoHeal")
			})
			p247:AddSlider("HealAt", {
				Text = "Heal Below Health %",
				Min = 10,
				Max = 90,
				Default = 40,
				Callback = v1125("healAt")
			})
			p247:AddToggle("AutoEat", {
				Text = "Auto Eat When Hungry",
				Callback = v1125("autoEat")
			})
			p247:AddToggle("AutoTemp", {
				Text = "Auto Fix Body Temperature",
				Callback = v1125("autoTemp")
			})
			p247:AddToggle("AutoRevive", {
				Text = "Auto Use Free Revive",
				Callback = v1125("autoRevive")
			})
		end)
		v1121("Money", "Cash", function(p248)
			p248:AddToggle("CollectMoney", {
				Text = "Auto Collect Money",
				Callback = v1125("collect")
			})
		end)
		v1121("Money", "Item Spins", function(p249)
			v1109(p249:AddParagraph({
				Title = "Spins",
				Content = v1120
			}), v692)
			p249:AddToggle("AutoSpin", {
				Text = "Auto Spin With Cash",
				Callback = function(p250)
					t33.autoSpin = p250

					if p250 then
						t32.spinPauseUntil = 0
						task.spawn(v690, true)
					end
				end
			})
			p249:AddButton({
				Text = "Equip Best 5 Items",
				Func = function()
					task.spawn(v691)
				end
			})
		end)
		v1121("Money", "Diary Rewards", function(p251)
			p251:AddToggle("AutoDiary", {
				Text = "Auto Claim Diary Rewards",
				Callback = function(p252)
					t33.autoDiary = p252

					if p252 then
						t32.diaryNext = 0
					end
				end
			})
		end)
		v1121("Writer", "Writer Info", function(p253)
			v1109(p253:AddParagraph({
				Title = "Writer",
				Content = v1120
			}), v876)
		end)
		v1121("Writer", "Auto Write", function(p254)
			p254:AddToggle("AutoWrite", {
				Text = "Auto Write On My Turn",
				Callback = v1125("autoWrite")
			})
			p254:AddDropdown("WordSets", {
				Text = "Word Categories",
				Values = t62,
				Multi = true,
				Callback = function(p255)
					t32.wordSets = type(p255) == "table" and p255 or {}
				end
			})
			p254:AddInput("WriterWords", {
				Text = "My Words",
				Placeholder = "e.g. nuke, tsunami, zombies",
				Callback = function(p256)
					t32.words = tostring(p256 or "")
				end
			})
			p254:AddDropdown("DuelSets", {
				Text = "Final Duel Categories",
				Values = t62,
				Multi = true,
				Callback = function(p257)
					t32.duelSets = type(p257) == "table" and p257 or {}
				end
			})
			p254:AddSlider("WriteDelay", {
				Text = "Write After (seconds)",
				Min = 1,
				Max = 10,
				Default = 2,
				Callback = v1125("writeDelay")
			})
		end)
		v1121("Writer", "Word Finder", function(p258)
			local v1128 = p258:AddParagraph({
				Title = "Words",
				Content = v760()
			})

			local function v1129()
				local v1130 = v384(v760)

				if v1130 then
					pcall(function()
						v1128:SetText(v1130)
					end)
				end
			end

			p258:AddDropdown("WordBrowse", {
				Text = "Browse Category",
				Values = t63,
				Callback = function(p259)
					t32.browse = type(p259) == "string" and p259 or nil
					v1129()
				end
			})
			p258:AddInput("WordSearch", {
				Text = "Search Words",
				Placeholder = "e.g. heal, money, fire",
				Callback = function(p260)
					t32.search = tostring(p260 or "")
					v1129()
				end
			})
			v1109(v1128, v760)
		end)
		v1121("Player", "Movement", function(p261)
			p261:AddToggle("WalkSpeed", {
				Text = "Walk Speed",
				Callback = v910
			})
			p261:AddSlider("WalkSpeedValue", {
				Text = "Speed",
				Min = 16,
				Max = 120,
				Default = 32,
				Callback = v1125("speedValue")
			})
			p261:AddToggle("JumpBoost", {
				Text = "Jump Boost",
				Callback = v913
			})
			p261:AddSlider("JumpValue", {
				Text = "Jump Power",
				Min = 50,
				Max = 200,
				Default = 80,
				Callback = v1125("jumpValue")
			})
			p261:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Callback = v1125("infJump")
			})
			p261:AddToggle("Noclip", {
				Text = "Noclip",
				Callback = v923
			})
		end)
		v1121("Player", "Flight", function(p262)
			p262:AddToggle("Fly", {
				Text = "Fly",
				Callback = v929
			})
			p262:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Min = 20,
				Max = 200,
				Default = 60,
				Callback = v1125("flySpeed")
			})
		end)
		v1121("Combat", "Fighting", function(p263)
			p263:AddToggle("AimLock", {
				Text = "Aim Lock",
				Callback = v1125("aimLock")
			})

			local SilentAim = p263:AddToggle("SilentAim", {
				Text = "Silent Aim",
				Callback = function(p264)
					t33.silentAim = p264

					if p264 and not v928() then
						NX.notify("Silent Aim", "Your executor can't run this one. Use Aim Lock instead.", 4)
					end
				end
			})

			if v368.Compat then
				v368.Compat.NeedCap(SilentAim, "Namecall")
			end

			p263:AddToggle("AutoAttack", {
				Text = "Auto Attack",
				Callback = v1125("autoAttack")
			})
			p263:AddToggle("AimMonsters", {
				Text = "Also Target Monsters & Bosses",
				Callback = v1125("aimMonsters")
			})
			p263:AddSlider("AimFov", {
				Text = "Aim Range (degrees)",
				Min = 5,
				Max = 90,
				Default = 30,
				Callback = v1125("aimFov")
			})
		end)
		v1121("Visuals", "ESP", function(p265)
			p265:AddToggle("EspPlayers", {
				Text = "Player ESP",
				Callback = v1125("espPlayers")
			})
			p265:AddToggle("EspCreatures", {
				Text = "Monster ESP",
				Callback = v1125("espCreatures")
			})
			p265:AddToggle("EspMoney", {
				Text = "Money ESP",
				Callback = v1125("espMoney")
			})
		end)
		v1121("Misc", "AFK & Server", function(p266)
			p266:AddToggle("AllowIdleKick", {
				Text = "Allow Idle Kick",
				Callback = function(p267)
					t32.antiAfk = not p267
				end
			})
			p266:AddButton({
				Text = "Rejoin Server",
				Func = function()
					pcall(function()
						TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
					end)
				end
			})
			p266:AddButton({
				Text = "Server Hop",
				Func = function()
					task.spawn(v1088)
				end
			})
		end)
		v1121("Misc", "Performance", function(p268)
			p268:AddToggle("FpsBoost", {
				Text = "FPS Boost",
				Callback = v1100
			})
		end)
	end

	task.spawn(v761)
	table.insert(NX.unloadHooks, v1115)
	v368:CreateWindow({
		OnUnlocked = v1127
	})
end