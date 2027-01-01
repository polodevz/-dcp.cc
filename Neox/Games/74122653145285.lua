if not game:IsLoaded() then
	game.Loaded:Wait()
end

local function v1()
	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local UserInputService = game:GetService("UserInputService")
	local HttpService = game:GetService("HttpService")
	local LocalPlayer = Players.LocalPlayer
	local ok, result = pcall(function()
		return getgenv()
	end)
	local _G_ = ok and type(result) == "table" and result or _G

	if type(_G_.NEOX_SF_Unload) == "function" then
		pcall(_G_.NEOX_SF_Unload)
	end

	local t1 = {
		TITLE = "NEOX HUB - Steel Fighters",
		LOGO = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
		DIR = "NEOX HUB/Steel Fighters",
		Registry = {},
		Toggles = {},
		pickers = {},
		connections = {},
		unloadHooks = {},
		alerts = true,
		alive = true
	}
	local v11 = typeof(readfile) == "function" and typeof(writefile) == "function" and typeof(isfile) == "function" and typeof(isfolder) == "function" and typeof(makefolder) == "function"

	local function v12(p1)
		if not v11 then
			return
		end

		pcall(function()
			if not isfolder("NeoxHub") then
				makefolder("NeoxHub")
			end

			writefile("NeoxHub/WindUI.lua", p1)
		end)
	end
	local function v13(p2)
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

	if v11 then
		pcall(function()
			if isfile("NeoxHub/WindUI.lua") then
				lua = readfile("NeoxHub/WindUI.lua")
			end
		end)
	end

	local v18 = v13(lua)

	if v18 then
		task.spawn(function()
			task.wait(15)

			local ok2, result2 = pcall(function()
				return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
			end)

			if ok2 and type(result2) == "string" and #result2 > 10000 and result2 ~= lua then
				v12(result2)
			end
		end)
	else
		local v21

		for i = 1, 4 do
			local ok2, result2 = pcall(function()
				return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
			end)
			local v25 = ok2 and v13(result2) or nil

			if v25 then
				v18 = v25
				v12(result2)

				break
			end

			v21 = ok2 and "bad source" or result2

			if i < 4 then
				task.wait(2)
			end
		end

		if not v18 then
			error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v21), 0)
		end
	end

	t1.WindUI = v18
	pcall(function()
		v18:AddTheme({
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
			"Farm",
			"swords"
		},
		{
			"Junkyard",
			"package"
		},
		{
			"Parts & Builds",
			"bot"
		},
		{
			"Character",
			"user"
		},
		{
			"Config",
			"save"
		},
		{
			"Settings",
			"settings"
		}
	}
	local t3 = {}
	local t4 = {}
	local t5 = {
		AutoFight = true,
		AutoRoll = true,
		AutoJunk = true,
		Fly = true
	}

	local function title(p3)
		local v31 = tostring(p3 or "")

		return t4[v31] or v31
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
		Farm = {
			{
				"Live Stats",
				"activity",
				true
			},
			{
				"Arena Fights",
				"swords",
				true
			},
			{
				"Rewards & Gifts",
				"gift",
				true
			},
			{
				"Rebirths",
				"refresh-cw",
				true
			}
		},
		Junkyard = {
			{
				"Junk Collector",
				"package",
				true
			},
			{
				"Junk Filters",
				"filter",
				true
			}
		},
		["Parts & Builds"] = {
			{
				"Lever Rolls",
				"dices",
				true
			},
			{
				"Part Filters",
				"filter",
				true
			},
			{
				"Robot Builder",
				"wrench",
				true
			}
		},
		Character = {
			{
				"Movement Tools",
				"footprints",
				true
			},
			{
				"Flight",
				"plane",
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

	local function v38(p4)
		if p4.obj then
			return p4.obj
		end

		local Misc = t1.tabs[p4.tabName] or t1.tabs.Misc
		local v40 = t6[p4.tabName .. "/" .. p4.header]

		if not v40 then
			t1.extraOrder += 10
			v40 = {
				order = t1.extraOrder,
				opened = false
			}
		end

		local function v41(p5)
			local ok2, result2 = pcall(function()
				return Misc:Section({
					Title = p4.header,
					Icon = p5,
					Box = true,
					BoxBorder = true,
					Opened = v40.opened,
					TextSize = 17
				})
			end)

			if ok2 and type(result2) == "table" and type(result2.Toggle) == "function" then
				return result2
			end

			return nil
		end

		local icon = v40.icon and v41(v40.icon)

		icon = icon or v41(nil)

		if icon then
			pcall(function()
				icon.ElementFrame.LayoutOrder = v40.order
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
			return v38(p6)[v](v38(p6), p7)
		end
	end

	t1.section = function(p8, p9)
		if not t1.tabs[p8] then
			p8 = "Misc"
		end

		local v47 = p8 .. "/" .. p9
		local obj = t1.boxes[v47]

		if not obj then
			obj = setmetatable({
				tabName = p8,
				header = p9
			}, t7)
			t1.boxes[v47] = obj
		end

		return obj
	end

	local u49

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

		local v52 = tostring(p11 or "")

		if v52 == "" or not (t1.alerts or p13) then
			return
		end

		pcall(function()
			v18:Notify({
				Title = tostring(p10 or "NEOX HUB"),
				Content = v52,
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

	local function v53(p20)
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
	local function v57(p21, p22)
		local t10 = {}
		local v59 = p22 or {}

		for _, v in ipairs(v59) do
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
	local function v64(p23, p24)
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
	local function v67(p25, p26)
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
			local v74 = p28 == true

			if not v67(p27, v74) then
				v74 = false
			end

			p27.building = true
			pcall(function()
				p27.element:Set(v74)
			end)
			p27.building = false

			if p27.Value ~= v74 or not p27.Initialized then
				p27.Initialized = true
				v64(p27, v74)
			end
		elseif Type == "Slider" then
			local clamp = math.clamp
			local v76 = clamp(tonumber(p28) or p27.Default, p27.Min, p27.Max)

			p27.building = true
			pcall(function()
				p27.element:Set(v76)
			end)
			p27.building = false
			v64(p27, v76)
		elseif Type ~= "Dropdown" then
			local v77 = tostring(p28 or "")

			p27.building = true
			pcall(function()
				p27.element:Set(v77)
			end)
			p27.building = false
			v64(p27, v77)
		elseif p27.Multi then
			local v78 = v53(p28)

			p27.building = true
			pcall(function()
				p27.element:Select(v57(v78, p27.Values))
			end)
			p27.building = false
			v64(p27, v78)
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
			v64(p27, p28)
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
				p29.element:Select(v57(p29.Value or {}, p29.Values))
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
		if p36.Type == "Toggle" then
			if not p36.picker then
				p36.picker = {
					text = p36.title .. " Key",
					default = type(p38) == "table" and p38.Default or nil,
					toggle = p36,
					key = tostring(p37 or p36.Idx .. "Key")
				}
				t1.pickers[#t1.pickers + 1] = p36.picker

				return p36
			end
		end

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
			v64(p39, false)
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

			local v82 = table.find(t1.order, p39.Idx)

			if v82 then
				table.remove(t1.order, v82)
			end
		end

		if p39.picker then
			local v83 = table.find(t1.pickers, p39.picker)

			if v83 then
				table.remove(t1.pickers, v83)
			end

			p39.picker = nil
		end
	end

	local function v84(p40, p41, p42, p43, p44)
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
		local v88 = p47 or {}
		local obj = setmetatable({
			Value = false,
			Callback = v88.Callback,
			building = true,
			title = title(v88.Text),
			Initialized = true
		}, t11)

		v84(obj, "Toggle", p46, false, v88.NoSave)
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
					if not v67(obj, true) then
						obj.building = true
						pcall(function()
							obj.element:Set(false)
						end)
						obj.building = false
						obj.Value = false

						return
					end
				end

				v64(obj, value)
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
		local v91 = p51 or {}
		local v92 = tonumber(v91.Min) or 0
		local v93 = tonumber(v91.Max) or 100
		local v94 = math.clamp(tonumber(v91.Default) or v92, v92, v93)
		local v95 = tonumber(v91.Rounding) or 0
		local v96 = v95 > 0 and 10 ^ (-v95) or 1
		local obj = setmetatable({
			Value = v94,
			Min = v92,
			Max = v93,
			Callback = v91.Callback,
			building = true,
			title = title(v91.Text)
		}, t11)

		v84(obj, "Slider", p50, v94, v91.NoSave)
		obj.element = p49.tab:Slider({
			Title = obj.title,
			Step = v96,
			Value = {
				Min = v92,
				Max = v93,
				Default = v94
			},
			Callback = function(p52)
				local v98 = tonumber(p52) or v94
				local v99

				if v95 > 0 then
					local v100 = 10 ^ v95

					v99 = math.floor(v98 * v100 + 0.5) / v100
				else
					v99 = math.floor(v98 + 0.5)
				end

				v64(obj, v99)
			end
		})
		obj.building = false
		obj.box = p49.tab
		p49.tab.count = (p49.tab.count or 0) + 1

		return obj
	end
	t12.AddDropdown = function(p53, p54, p55)
		local v101 = p55 or {}
		local Values = type(v101.Values) == "table" and v101.Values or {}
		local v103 = v101.Multi == true
		local v104 = v103 and {} or nil
		local obj = setmetatable({
			Value = v104,
			Values = Values,
			Multi = v103,
			Callback = v101.Callback,
			building = true,
			title = title(v101.Text)
		}, t11)

		v84(obj, "Dropdown", p54, v103 and v57(v104, Values) or v104, v101.NoSave)
		obj.element = p53.tab:Dropdown({
			Title = obj.title,
			Values = Values,
			Value = v103 and v57(v104, Values) or v104,
			Multi = v103,
			AllowNone = v103 or nil,
			SearchBarEnabled = v101.Searchable == true or #Values > 10 or nil,
			Callback = function(p56)
				if v103 then
					v64(obj, v53(p56))
				else
					if type(p56) == "table" then
						p56 = p56.Title or p56[1]
					end

					v64(obj, p56)
				end
			end
		})
		obj.building = false
		obj.box = p53.tab
		p53.tab.count = (p53.tab.count or 0) + 1

		return obj
	end

	local s1 = "AddInput"

	local function v107(p57, p58, p59)
		local v108 = p59 or {}
		local v109 = tostring(v108.Default or "")
		local obj = setmetatable({
			Value = v109,
			Callback = v108.Callback,
			building = true,
			title = title(v108.Text)
		}, t11)

		v84(obj, "Input", p58, v109, v108.NoSave)
		obj.element = p57.tab:Input({
			Title = obj.title,
			Value = v109,
			Placeholder = v108.Placeholder or v108.Numeric and "Number" or "",
			Callback = function(p60)
				local v111 = tostring(p60 or "")

				if v108.Numeric then
					if v111 ~= "" then
						if not tonumber(v111) then
							return
						end
					end
				end

				v64(obj, v111)
			end
		})
		obj.building = false
		obj.box = p57.tab
		p57.tab.count = (p57.tab.count or 0) + 1

		return obj
	end

	t12[s1] = v107

	local function v112(p61, p62)
		local v113 = p62 or {}

		p61.tab.count = (p61.tab.count or 0) + 1

		local v114 = title(v113.Text)
		local Func = v113.Func or v113.Callback

		pcall(function()
			p61.tab:Button({
				Title = v114,
				Callback = function()
					if type(Func) ~= "function" then
						return
					end

					local ok2, result2 = pcall(Func)

					if not ok2 then
						warn("[NEOX HUB] " .. v114 .. ": " .. tostring(result2))
					end
				end
			})
		end)

		return setmetatable({}, {
			__index = {
				AddButton = function(p63, p64)
					return v112(p61, p64)
				end
			}
		})
	end

	t12.AddButton = function(p65, p66)
		return v112(p65, p66)
	end
	t12.AddParagraph = function(p67, p68)
		local v118 = p68 or {}
		local u119
		local u120 = tostring(v118.Content or v118.Desc or "")

		p67.tab.count = (p67.tab.count or 0) + 1
		pcall(function()
			u119 = p67.tab:Paragraph({
				Title = tostring(v118.Title or ""),
				Desc = u120
			})
		end)

		local function v121(p69)
			local v122 = tostring(p69)

			if not u119 or v122 == u120 then
				return
			end

			u120 = v122
			pcall(function()
				u119:SetDesc(v122)
			end)
		end

		return {
			SetText = function(p70, p71)
				v121(p71)
			end,
			SetDesc = function(p72, p73)
				v121(p73)
			end,
			SetTitle = function(p74, p75)
				if u119 then
					pcall(function()
						u119:SetTitle(tostring(p75))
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

	local function v123(p78)
		local v124 = t3[tostring(p78)]

		if v124 then
			return v124[1], v124[2]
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
		local v126, v127 = v123(p82)

		return t1.card(v126, v127)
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

					local v133 = Api.HookMetamethod(proxy, "__index", function()
						return "hooked"
					end)
					local v134 = type(v133) == "function" and proxy.probe == "hooked" and v133(proxy, "probe") == "plain"

					return v134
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

			local function v137()
				n2 += 1
			end

			local connection = BindableEvent.Event:Connect(v137)

			for _, v in ipairs(compat.Api.GetConnections(BindableEvent.Event)) do
				if v.Function == v137 then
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
			local v141 = t15[p84]

			if not v141 then
				return nil
			end

			local thread = coroutine.create(v141)
			local v143, v144 = coroutine.resume(thread)
			local v145 = v143 and coroutine.status(thread) == "dead" and v144 == true

			if coroutine.status(thread) == "suspended" then
				pcall(coroutine.close, thread)
			end

			rawset(p83, p84, v145)

			return v145
		end
	})
	compat.Has = function(p85)
		local v146 = type(p85) == "table" and p85

		v146 = v146 or { p85 }

		for _, v in ipairs(v146) do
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

		local u149 = p88

		pcall(function()
			local v150 = compat.Api.NewCClosure(p88)

			if type(v150) == "function" then
				u149 = v150
			end
		end)

		local ok2, result2 = pcall(compat.Api.HookMetamethod, p86, p87, u149)

		if not ok2 or type(result2) ~= "function" then
			return nil
		end

		local function v153()
			compat.Api.HookMetamethod(p86, p87, result2)
		end

		table.insert(compat.Restores, v153)

		local function v154()
			local v155 = table.find(compat.Restores, v153)

			if not v155 then
				return
			end

			table.remove(compat.Restores, v155)
			pcall(v153)
		end

		return result2, v154
	end
	compat.RestoreAll = function()
		for i = #compat.Restores, 1, -1 do
			pcall(compat.Restores[i])
		end

		table.clear(compat.Restores)
	end

	local function v157(p89)
		if type(p89) == "string" then
			return t8.Options[p89]
		end

		return p89
	end

	compat.NeedCap = function(p90, p91)
		local v158 = v157(p90)

		if type(v158) == "table" then
			if v158.Hide and not compat.Has(p91) then
				v158:Hide()
			end
		end
	end
	compat.Block = function(p92)
		local v159 = v157(p92)

		if type(v159) == "table" and v159.Hide then
			v159:Hide()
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

	local function unload()
		t1.unload()
	end

	t8.Unload = unload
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
		u49 = v18:CreateWindow({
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
		t1.Window = u49
		pcall(function()
			u49:SetToggleKey(Enum.KeyCode.Q)
		end)
		pcall(function()
			v18:SetNotificationLower(true)
		end)

		local t16 = {}

		for _, v in ipairs(t2) do
			local v166 = v[3]
			local v167 = u49

			if v166 then
				if t16[v166] == nil then
					local ok2, result2 = pcall(function()
						return u49:Section({
							Title = v166,
							Opened = true
						})
					end)

					t16[v166] = ok2 and type(result2) == "table" and type(result2.Tab) == "function" and result2 or false
				end

				v167 = t16[v166] or u49
			end

			local ok2, result2 = pcall(function()
				return v167:Tab({
					Title = v[1],
					Icon = v[2]
				})
			end)

			if not ok2 or type(result2) ~= "table" then
				ok2, result2 = pcall(function()
					return v167:Tab({
						Title = v[1]
					})
				end)
			end

			if not ok2 or type(result2) ~= "table" then
				result2 = u49:Tab({
					Title = v[1]
				})
			end

			t1.tabs[v[1]] = result2
		end

		pcall(function()
			u49:OnDestroy(function()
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
		local function v175(p102, p103)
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
				local v179 = ok2 and result2 or nil

				return v179
			end,
			dur = function(p105)
				local v180 = math.max(0, math.floor(p105))

				if v180 < 60 then
					return v180 .. "s"
				end

				if v180 < 3600 then
					return string.format("%dm %ds", v180 // 60, v180 % 60)
				end

				if v180 < 86400 then
					return string.format("%dh %dm", v180 // 3600, v180 % 3600 // 60)
				end

				return string.format("%dd %dh", v180 // 86400, v180 % 86400 // 3600)
			end,
			isPremium = function()
				local neoxKeyType = t18.genv("NEOX_KEY_TYPE")

				return neoxKeyType == "lifetime" or neoxKeyType == "1month"
			end
		}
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

		local s2 = "timeLeft"

		local function v184()
			if t18.genv("NEOX_KEY_IS_LIFETIME") then
				return "Never"
			end

			local neoxKeyExpiry = t18.genv("NEOX_KEY_EXPIRY")

			if type(neoxKeyExpiry) ~= "number" then
				return "Unknown"
			end

			local v186 = math.floor(neoxKeyExpiry - os.time())

			if v186 <= 0 then
				return "Expired"
			end

			return t18.dur(v186)
		end

		t18[s2] = v184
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
		t18.field = function(p106, p107, p108)
			return string.format("<font color=\"rgb(%d,%d,%d)\">%s:</font> %s", math.floor(p108.R * 255), math.floor(p108.G * 255), math.floor(p108.B * 255), p106, tostring(p107))
		end
		t18.copy = function(p109, p110, p111)
			local setclipboard_ = setclipboard or toclipboard

			if type(setclipboard_) == "function" and pcall(setclipboard_, p109) then
				v175("Copied", p110)
			else
				v175("NEOX HUB", p111 or p109)
			end
		end
		t18.put = function(p112, p113, p114)
			if p112 and t18.cache[p113] ~= p114 then
				t18.cache[p113] = p114
				pcall(function()
					p112:SetDesc(p114)
				end)
			end
		end
		t18.executor = "Unknown"
		pcall(function()
			if type(identifyexecutor) == "function" then
				local v189, v190 = identifyexecutor()

				if type(v189) == "string" and v189 ~= "" then
					t18.executor = type(v190) == "string" and v190 ~= "" and v189 .. " " .. v190 or v189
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
			local v199 = tostring(game.JobId)

			if #v199 > 18 then
				v199 = string.sub(v199, 1, 18) .. "..."
			end

			local neoxKeyUsageCount = t18.genv("NEOX_KEY_USAGE_COUNT")
			local neoxKeyDiscord = t18.genv("NEOX_KEY_DISCORD")
			local neoxActiveHwid = t18.genv("NEOX_ACTIVE_HWID")
			local s3 = "-"

			local function v204()
				local value = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()

				if type(value) == "number" then
					s3 = math.floor(value) .. "ms"
				end
			end

			pcall(v204)

			local s4 = "Unknown"

			pcall(function()
				s4 = tostring(LocalPlayer.AccountAge) .. " days"
			end)

			local User = field("User", LocalPlayer.Name, color3)
			local Executor = field("Executor", t18.executor, color3)
			local Game = field("Game", "Steel Fighters [" .. tostring(game.PlaceId) .. "]", color32)
			local Server = field("Server", v199, color33)
			local Players2 = field("Players", #Players:GetPlayers() .. "/" .. tostring(Players.MaxPlayers), color33)
			local sessionTime = field("Session time", t18.dur(os.clock() - t18.start), color34)
			local keyType = field("Key Type", t18.keyType(), color32)
			local timeLeft = field("Time Left", t18.timeLeft(), color34)
			local expiresOn = field("Expires On", t18.expiresOn(), color33)
			local Usage = field("Usage", type(neoxKeyUsageCount) == "number" and tostring(neoxKeyUsageCount) or "-", color33)
			local Discord = field("Discord", type(neoxKeyDiscord) == "string" and neoxKeyDiscord ~= "" and neoxKeyDiscord or "Not Linked", color32)
			local v218 = field
			local s5 = "HWID"
			local v220 = type(neoxActiveHwid) == "string" and #neoxActiveHwid >= 4 and "****" .. string.sub(neoxActiveHwid, -4) or "Unknown"

			return User .. "\n" .. Executor .. "\n" .. Game .. "\n" .. Server .. "\n" .. Players2 .. "\n" .. sessionTime .. "\n" .. keyType .. "\n" .. timeLeft .. "\n" .. expiresOn .. "\n" .. Usage .. "\n" .. Discord .. "\n" .. v218(s5, v220, color33) .. "\n" .. field("Ping", s3, color3) .. "\n" .. field("FPS", tostring(t18.fps), color3) .. "\n" .. field("Account Age", s4, color33)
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
			if t1.alive then
				task.wait(1)

				if t1.alive then
					while true do
						pcall(function()
							t18.put(t18.session, "session", t18.sessionDesc())
						end)
						pcall(function()
							local t19 = {}

							for _, v in ipairs(t1.order) do
								local v225 = t1.Registry[v]

								if v225.kind == "Toggle" and v225.obj.Value == true and v225.default ~= true then
									t19[#t19 + 1] = v225.obj.title or v
								end
							end

							local v226 = "Features on: " .. #t19

							for i = 1, math.min(#t19, 14) do
								v226 ..= "\n  - " .. t19[i]
							end

							if #t19 > 14 then
								v226 ..= "\n  + " .. #t19 - 14 .. " more"
							end

							t18.put(t18.status, "status", v226)
						end)

						if t1.alive then
							task.wait(1)

							if not t1.alive then
								break
							end
						else
							break
						end
					end
				end
			end
		end)
		task.spawn(function()
			if t18.isPremium() then
				return
			end

			task.wait(20)

			local t20 = {}
			local now = os.clock()

			local function v230(p115, p116, p117)
				if t20[p115] then
					return
				end

				t20[p115] = true
				v175(p116, p117 .. "\nCopy the link in Home > Copy Premium Link.")
			end

			while t1.alive do
				local neoxKeyExpiry = t18.genv("NEOX_KEY_EXPIRY")
				local v232 = type(neoxKeyExpiry) == "number" and math.floor(neoxKeyExpiry - os.time()) or nil

				if v232 and v232 > 0 then
					if v232 <= 900 then
						v230("15m", "Key Expiring Soon", "Your free key ends in about " .. math.max(1, math.floor(v232 / 60)) .. " minutes. Premium never stops your session.")
					elseif v232 <= 3600 then
						v230("60m", "Key Ends In 1 Hour", "Your free key has about 1 hour left. With Premium you never need a new key.")
					end
				end

				if os.clock() - now >= 1800 then
					v230("play", "Nice Session!", "You've been playing for 30+ minutes. Premium keeps it going all night with no key resets.")
				end

				task.wait(30)
			end
		end)

		local Settings = t1.card("Settings", "Appearance")
		local t21 = {}

		pcall(function()
			local t22 = {}

			for k, v in pairs(v18:GetThemes()) do
				local v238 = type(k) == "string" and k or type(v) == "string" and v

				v238 = v238 or type(v) == "table" and v.Name or nil

				if not (type(v238) ~= "string" or t22[v238]) then
					t22[v238] = true
					table.insert(t21, v238)
				end
			end
		end)
		table.sort(t21)

		local v239 = table.find(t21, "NEOX")

		if v239 then
			table.remove(t21, v239)
		end

		table.insert(t21, 1, "NEOX")
		Settings:AddDropdown("NX_Theme", {
			Text = "Theme",
			Values = t21,
			Default = 1,
			Callback = function(p118)
				pcall(function()
					v18:SetTheme(p118)
				end)
			end
		})
		Settings:AddToggle("NX_SeeThrough", {
			Text = "See-Through Window",
			Default = false,
			Callback = function(p119)
				pcall(function()
					u49:ToggleTransparency(p119)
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
					u49:SetUIScale(p120)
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
				local v241 = Enum.KeyCode[tostring(p121)]

				if v241 then
					pcall(function()
						u49:SetToggleKey(v241)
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
				local v245 = table.clone(t17)
				local default = type(picker.default) == "string" and picker.default ~= "" and picker.default or "None"

				if not table.find(v245, default) then
					table.insert(v245, 2, default)
				end

				picker.bound = default ~= "None" and default or nil
				Settings3:AddDropdown(picker.key, {
					Text = picker.text,
					Values = v245,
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
			if type(makefolder) == "function" then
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

			return false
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
				local v259 = string.match(tostring(v), "([^/\\]+)%.json$")

				if v259 then
					table.insert(t24, v259)
				end
			end

			table.sort(t24)

			return t24
		end

		local function v260(p128)
			local Value = p128.obj.Value

			if p128.kind == "Color" then
				local ok2, result2 = pcall(function()
					return Value:ToHex()
				end)
				local v264 = ok2 and result2 or nil

				return v264
			end

			if p128.kind ~= "Dropdown" or not p128.obj.Multi then
				local kind = type(Value)

				if kind == "boolean" or kind == "number" or kind == "string" then
					return Value
				end

				return nil
			end

			local t25 = {}
			local v267 = type(Value) == "table" and Value or {}

			for k, v in pairs(v267) do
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
				local v273 = t1.Registry[v]
				local v274 = not v273.nosave and v260(v273) or nil

				if v274 ~= nil then
					t26[v] = {
						kind = v273.kind,
						value = v274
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
				local v279 = t1.Registry[k]

				if v279 and not (v279.nosave or type(v) ~= "table" or v.value == nil) then
					table.insert(t28, {
						entry = v279,
						value = v.value
					})
				end
			end

			table.sort(t28, function(p130, p131)
				local v280 = t27[p130.entry.kind] or 6
				local v281 = t27[p131.entry.kind] or 6

				if v280 == v281 then
					return p130.entry.order < p131.entry.order
				end

				return v280 < v281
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
				return HttpService:JSONEncode(p132)
			end)
			local v287 = ok2 and result2 or nil

			return v287
		end
		t23.decode = function(p133)
			local ok2, result2 = pcall(function()
				return HttpService:JSONDecode(p133)
			end)
			local v290 = ok2 and result2 or nil

			return v290
		end
		t23.ago = function(p134)
			if not p134 then
				return "never"
			end

			local v291 = math.max(0, math.floor(os.clock() - p134))

			if v291 < 60 then
				return v291 .. "s ago"
			end

			if v291 < 3600 then
				return math.floor(v291 / 60) .. "m ago"
			end

			return math.floor(v291 / 3600) .. "h ago"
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
			local v296 = ok3 and t23.clean(result3) or ""

			return v296 ~= "" and v296 or nil
		end
		t23.status = function()
			if not t23.statusRef then
				return
			end

			local v298 = "Current: " .. (t23.current or "none loaded")
			local v299 = "Last saved: " .. t23.ago(t23.savedAt)
			local autoLoad = t23.autoName() or "off"
			local t29 = {
				v298,
				v299,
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

			local v301 = t23.list()

			pcall(function()
				t23.drop:Refresh(v301)
			end)

			if p135 and table.find(v301, p135) then
				t23.selected = p135
				pcall(function()
					t23.drop:Select(p135)
				end)
			end
		end
		t23.save = function(p136, p137)
			local v302 = t23.clean(p136)

			if v302 == "" then
				v175("Config", "Type a config name first.")

				return false
			end

			local v303 = t23.encode(t23.payload())

			if t23.canFiles and v303 and t23.ensureFolders() then
				if pcall(writefile, t23.path(v302), v303) then
					local now = os.clock()

					t23.current = v302
					t23.savedAt = now
					t23.savedText = v303

					if not p137 then
						v175("Config Saved", "Saved as \"" .. v302 .. "\".")
					end

					t23.refresh(v302)
					t23.status()

					return true
				end
			end

			v175("Save Failed", t23.canFiles and "Could not write the config file." or "Your executor does not support saving files.")

			return false
		end
		t23.load = function(p138, p139)
			local v305 = t23.clean(p138)
			local ok2, result2 = pcall(readfile, t23.path(v305))
			local v308 = ok2 and t23.decode(result2) or nil

			if type(v308) ~= "table" then
				if not p139 then
					v175("Load Failed", "Could not read \"" .. v305 .. "\".")
				end

				return false
			end

			local v309 = t23.apply(v308)

			t23.current = v305
			t23.savedText = t23.encode(t23.payload())

			if not p139 then
				v175("Config Loaded", "\"" .. v305 .. "\": applied " .. v309 .. " settings.")
			end

			t23.status()

			return true, v309
		end

		local function v310()
			if t23.selected then
				return true
			end

			v175("Config", "Pick a config in Select Config first.")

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
				local v312 = type(p140) == "table" and p140[1] or p140
				local v313 = v312 and t23.clean(v312)

				t23.selected = v313 or nil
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
				if v310() then
					t23.load(t23.selected)
				end
			end
		})
		Config:Button({
			Title = "Overwrite Selected",
			Callback = function()
				if v310() then
					t23.save(t23.selected)
				end
			end
		})
		Config:Button({
			Title = "Rename Selected",
			Callback = function()
				if not v310() then
					return
				end

				local selected = t23.selected
				local v316 = t23.clean(t23.typed)

				if v316 == "" or v316 == selected then
					v175("Config", "Type the new name in Config Name first.")

					return
				end

				local ok2, result2 = pcall(readfile, t23.path(selected))

				if ok2 and type(result2) == "string" then
					if pcall(writefile, t23.path(v316), result2) then
						if type(delfile) == "function" then
							pcall(delfile, t23.path(selected))
						end

						if t23.autoName() == selected then
							pcall(writefile, t23.AUTOLOAD, v316)
						end

						if t23.current == selected then
							t23.current = v316
						end

						v175("Config", "Renamed to \"" .. v316 .. "\".")
						t23.refresh(v316)
						t23.status()

						return
					end
				end

				v175("Rename Failed", "Could not rename that config.")
			end
		})
		Config:Button({
			Title = "Delete Selected",
			Callback = function()
				if not v310() then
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
							v175("Config", "Deleted \"" .. selected .. "\".")
							t23.selected = nil
						else
							v175("Config", "Deleted \"" .. selected .. "\".")
							t23.selected = nil
						end

						t23.refresh()
						t23.status()

						return
					end
				end

				v175("Delete Failed", "Could not delete that config.")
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
					if t23.autoName() and not (t23.selected or t23.current) then
						return
					end
				end

				if p142 then
					local selected = t23.selected or t23.current

					if not selected then
						v175("Config", "Pick or save a config first, then turn this on.")

						return
					end

					t23.ensureFolders()
					pcall(writefile, t23.AUTOLOAD, selected)
					v175("Config", "\"" .. selected .. "\" will load when the script starts.")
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
					v175("Config", "Load or save a config first; auto save keeps that one up to date.")
				end
			end
		})

		local Config3 = t1.section("Config", "Clipboard")

		Config3:Button({
			Title = "Export Settings To Clipboard",
			Callback = function()
				local v325 = t23.encode(t23.payload())
				local setclipboard_ = setclipboard or toclipboard

				if v325 then
					if type(setclipboard_) == "function" and pcall(setclipboard_, v325) then
						v175("Exported", "Settings copied to clipboard.")

						return
					end
				end

				v175("Export Failed", "Your executor does not support the clipboard.")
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
				local v327 = string.match(tostring(t23.importText or ""), "^%s*(.-)%s*$")

				if v327 == "" then
					v175("Import Failed", "Paste exported settings into the box first.")

					return
				end

				local v328 = t23.decode(v327)

				if type(v328) ~= "table" then
					v175("Import Failed", "That is not valid exported settings.")

					return
				end

				local v329 = t23.apply(v328)

				if v329 ~= 0 then
					v175("Imported", "Applied " .. v329 .. " settings. Save them as a config to keep them.")

					return
				end

				v175("Import Failed", "Nothing in there matched this script.")
			end
		})
		t1.section("Config", "Reset"):Button({
			Title = "Reset All Settings To Default",
			Callback = function()
				if os.clock() - t23.resetArmed > 4 then
					t23.resetArmed = os.clock()
					v175("Reset", "Tap again within 4 seconds to reset every setting to default.")

					return
				end

				t23.resetArmed = 0

				local t30 = {}

				for _, v in ipairs(t1.order) do
					local v333 = t1.Registry[v]

					if v333.default ~= nil and not v333.nosave then
						local default = v333.default

						if v333.kind == "Color" then
							local ok2, result2 = pcall(function()
								return default:ToHex()
							end)

							default = ok2 and result2 or nil
						end

						if default ~= nil then
							t30[v] = {
								kind = v333.kind,
								value = default
							}
						end
					end
				end

				local v337 = t23.apply(t30)

				t23.current = nil
				t23.status()
				v175("Reset", "Reset " .. v337 .. " settings to default.")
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
					local v338 = t23.encode(t23.payload())

					if v338 and v338 ~= t23.savedText then
						t23.save(t23.current, true)
					end
				end

				t23.status()
			end
		end)
		pcall(function()
			u49:SelectTab(1)
		end)
		v175(t1.TITLE, "Loaded Successfully! Press Q to hide or show the menu.")
		task.delay(1, function()
			if not t1.alive then
				return
			end

			local v339 = t23.autoName()

			if not v339 then
				return
			end

			local v340, v341 = t23.load(v339, true)

			if v340 then
				t23.refresh(v339)
				v175("Config Auto-Loaded", "\"" .. v339 .. "\": applied " .. tostring(v341) .. " settings.")
			end
		end)
	end
	t1.unload = function()
		if not t1.alive then
			return
		end

		for _, v in ipairs(t1.order) do
			local v344 = t1.Registry[v]

			if v344.kind == "Toggle" and v344.obj.Value == true and v344.default ~= true then
				pcall(function()
					v344.obj:SetValue(false)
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
				u49:Destroy()
			end)
		end

		if _G_.NEOX_SF_Unload == t1.unload then
			_G_.NEOX_SF_Unload = nil
		end
	end
	_G_.NEOX_SF_Unload = t1.unload

	return t8
end

local v349 = v1()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")
local TeleportService = game:GetService("TeleportService")
local GuiService = game:GetService("GuiService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

game:GetService("StarterGui")

local LocalPlayer = Players.LocalPlayer
local u359 = false
local t31 = {}
local t32 = {}
local t33 = {
	AutoFight = false,
	AutoSpeed = false,
	FightSpeed = "2x",
	AutoRetreat = false,
	RetreatFloor = 10,
	AutoDaily = false,
	AutoQuests = false,
	AutoGifts = false,
	AutoRoll = false,
	AutoBuy = false,
	BuyMinRarity = "Rare",
	BuyRobots = {},
	BuySlots = {},
	BuyMinLevel = 1,
	BuyReserve = 0,
	AutoRebirth = false,
	AutoBuild = false,
	BuildMode = "Best Rarity",
	BuildMinRarity = "Common",
	BuildEquipBest = true,
	AutoJunk = false,
	AutoDeposit = false,
	JunkRarities = {
		"Common",
		"Uncommon",
		"Rare",
		"Epic",
		"Legendary"
	},
	JunkScraps = true,
	JunkParts = true,
	CarrySpeed = 1.3,
	DepositAt = 10,
	WalkSpeedEnabled = false,
	WalkSpeed = 32,
	InfJump = false,
	NoClip = false,
	InstantProximityPrompt = false,
	Fly = false,
	FlySpeed = 60,
	AutoReconnect = false,
	Disable3DRendering = false,
	FpsBoost = false,
	AntiAfk = true
}
local t34 = {}
local t35 = {}
local t36 = {}
local t37 = {}
local u367
local u368
local u369
local u370
local u371
local u372
local n4 = 0
local u374
local u375
local n5 = 0
local u377
local t38 = {
	busy = false,
	retreatedAt = 0,
	fightTpAt = 0,
	dailyAt = 0,
	pulls = 0,
	bought = 0,
	built = 0,
	rebirths = 0,
	claims = 0,
	junk = 0,
	delivered = 0,
	speedScale = 1,
	retreats = 0
}
local t39 = {}

pcall(function()
	local Modules = ReplicatedStorage:WaitForChild("Modules", 15)

	t39.Arena = require(Modules:WaitForChild("Arena", 10))
	t39.Robots = require(Modules:WaitForChild("Robots", 10))
	t39.Rebirths = require(Modules:WaitForChild("Rebirths", 10))
	t39.Daily = require(Modules:WaitForChild("Daily", 10))
	t39.Quests = require(Modules:WaitForChild("Quests", 10))
	t39.Junkyard = require(Modules:WaitForChild("Junkyard", 10))
	t39.Cache = require(ReplicatedStorage:WaitForChild("Client", 10):WaitForChild("Cache", 10))
end)

local Remotes = ReplicatedStorage:WaitForChild("Packages", 15):WaitForChild("Net", 15):WaitForChild("Remotes", 15)
local t40 = {
	"Common",
	"Uncommon",
	"Rare",
	"Epic",
	"Legendary"
}
local t41 = {}

for i, v in ipairs(t40) do
	t41[v] = i
end

local t42 = {
	"1x",
	"2x",
	"3x",
	"4x"
}
local t43 = {
	"Head",
	"Torso",
	"LeftArm",
	"RightArm",
	"LeftLeg",
	"RightLeg"
}

local function v388(p145)
	if p145 then
		table.insert(t31, p145)
	end

	return p145
end
local function v389(p146)
	v349.NX.notify("NEOX HUB", p146, 3)
end
local function v390(p147)
	local t44 = {}

	if typeof(p147) == "table" then
		for _, v in ipairs(p147) do
			table.insert(t44, v)
		end
	elseif type(p147) == "string" then
		table.insert(t44, p147)
	end

	return t44
end
local function v394(p148)
	if typeof(p148) == "table" then
		return p148[1]
	end

	return p148
end
local function v395(p149)
	local t45 = {}

	for _, v in ipairs(p149) do
		t45[v] = true
	end

	return t45
end
local function v399()
	local Character = LocalPlayer.Character

	if not Character then
		return nil, nil
	end

	local Humanoid = Character:FindFirstChildOfClass("Humanoid")
	local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

	if Humanoid and Humanoid.Health > 0 and HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
		return Humanoid, HumanoidRootPart
	end

	return nil, nil
end
local function v403(p150, p151)
	local now = os.clock()

	while os.clock() - now < p151 and not u359 do
		if p150() then
			return true
		end

		task.wait(0.1)
	end

	return p150()
end
local function v405(p152, p153, p154)
	if t32[p152] then
		return
	end

	t32[p152] = true
	task.spawn(function()
		if t32[p152] and not u359 then
			repeat
				local ok, result = pcall(p154)

				if not ok then
					warn("[NEOX HUB] " .. p152 .. ": " .. tostring(result))
				end

				task.wait(p153)
			until not t32[p152] or u359

			t32[p152] = nil
		else
			t32[p152] = nil
		end
	end)
end
local function v408(p155)
	t32[p155] = false
end
local function v409(p156, p157, p158, p159)
	if p157 then
		v405(p156, p158, p159)
	else
		v408(p156)
	end
end
local function v410()
	return t39.Cache and t39.Cache.PlayerData
end
local function v411()
	local v412 = v410()

	return v412 and v412.Core and tonumber(v412.Core.Cash) or 0
end
local function v413(p160, ...)
	local v414 = Remotes and Remotes:FindFirstChild(p160)

	if v414 then
		local ok, result, result2 = pcall(v414.InvokeServer, v414, ...)

		if ok then
			return result, result2
		end

		return false, result
	end

	return false, "missing remote " .. p160
end
local function v418(p161, ...)
	local v419 = Remotes and Remotes:FindFirstChild(p161)

	if v419 then
		v419:FireServer(...)
	end
end
local function v420()
	local Plots = workspace:FindFirstChild("Server") and workspace.Server:FindFirstChild("Plots")

	if not Plots then
		return nil
	end

	for _, child in ipairs(Plots:GetChildren()) do
		if child:GetAttribute("Owner") == LocalPlayer.UserId then
			return child
		end
	end

	return nil
end
local function v424(p162)
	local Plots = workspace:FindFirstChild("Client") and workspace.Client:FindFirstChild("Plots")
	local v426 = Plots and p162 and Plots:FindFirstChild(p162.Name)

	return v426 and v426:FindFirstChild("Plot")
end
local function v427(p163)
	if p163 then
		return tostring(p163:GetAttribute("ArenaPhase") or "Idle"), tonumber(p163:GetAttribute("ArenaFloor")) or 0
	end

	return "None", 0
end
local function v428(p164)
	local Character = LocalPlayer.Character

	if not Character or not select(2, v399()) then
		return false
	end

	Character:PivotTo(p164)

	return true
end
local function v430(p165)
	local Origin = p165:FindFirstChild("Origin")
	local Character = LocalPlayer.Character

	if not t39.Arena or not Origin or not Character then
		return false
	end

	local v433 = t39.Arena.FloorCFrame(Origin.CFrame, 1)
	local n6 = 3

	pcall(function()
		n6 = t39.Arena.RootHeight(Character)
	end)

	local v435 = v433:PointToWorldSpace(Vector3.new(0, n6 + 0.5, -t39.Arena.FloorSize.Y / 2 + 4))

	return v428(CFrame.lookAt(v435, Vector3.new(v433.Position.X, v435.Y, v433.Position.Z)))
end
local function v436()
	local v437 = v420()

	if not v437 or t38.busy then
		return
	end

	local v438, v439 = v427(v437)
	local now = os.clock()

	if not t33.AutoRetreat or v438 == "Idle" or v438 == "Sinking" or v438 == "Recovering" or not (t33.RetreatFloor <= v439) or not (now - t38.retreatedAt > 3) then
		if t33.AutoFight and v438 == "Idle" and now - t38.fightTpAt > 3 and now - t38.retreatedAt > 1.5 and not LocalPlayer:GetAttribute("Carrying") then
			t38.fightTpAt = now
			v430(v437)
		end

		return
	end

	t38.retreatedAt = now
	t38.retreats += 1
	v418("ArenaRetreat")
end
local function v441()
	local v442 = v420()

	if not v442 or not t39.Arena then
		return
	end

	if v427(v442) == "Idle" then
		return
	end

	local v443 = tonumber(string.match(tostring(t33.FightSpeed), "%d")) or 1
	local n7 = 1

	pcall(function()
		n7 = t39.Arena.MostSpeed(LocalPlayer)
	end)

	local v445 = math.clamp(v443, 1, math.max(n7, 1))

	if (tonumber(v442:GetAttribute("ArenaSpeed")) or 1) ~= v445 then
		v418("ArenaSpeed", v445)
	end
end
local function v446()
	local v447 = v410()

	if not v447 then
		return
	end

	local now = os.clock()

	if t33.AutoDaily and now - t38.dailyAt > 300 then
		t38.dailyAt = now

		if v413("ClaimDaily") then
			t38.claims += 1
		end
	end

	if t33.AutoQuests and t39.Quests and typeof(v447.Quests) == "table" then
		for _, v in ipairs({
			"Daily",
			"Weekly"
		}) do
			local v451 = v447.Quests[v]

			if typeof(v451) ~= "table" then
				continue
			end

			for k, v2 in pairs(v451) do
				if u359 or not t33.AutoQuests then
					return
				end

				local ok, result = pcall(t39.Quests.Progress, v447, v2)

				if not v2.Claimed and ok and tonumber(result) then
					if (v2.Goal or math.huge) <= result then
						if v413("ClaimQuest", v, k) then
							t38.claims += 1
						end

						task.wait(1.5)
					end
				end
			end
		end
	end

	if t33.AutoGifts and t39.Daily and typeof(t39.Daily.Gifts) == "table" then
		local v456 = t39.Daily.Today()
		local ok, _, result2 = pcall(t39.Daily.GiftState, v447, v456)
		local Gifts = v447.Gifts
		local v461 = typeof(Gifts) == "table" and Gifts.Day == v456 and tonumber(Gifts.Played) or 0

		for k, gift in pairs(t39.Daily.Gifts) do
			if u359 or not t33.AutoGifts then
				return
			end

			if (not ok or typeof(result2) ~= "table" or result2[tostring(k)] ~= true) and gift.Minutes * 60 <= v461 then
				if v413("ClaimGift", k) then
					t38.claims += 1
				end

				task.wait(1.5)
			end
		end
	end
end
local function v464(p166)
	local v465, v466, v467 = string.match(tostring(p166), "^(.-):(%d+):(%w+)$")

	return v465, tonumber(v466), v467
end
local function v468(p167)
	local ok, result = pcall(t39.Robots.RarityIndex, p167)

	return ok and tonumber(result) or 0
end
local function v471(p168)
	local v472, v473, v474 = v464(p168)

	if not v472 then
		return false
	end

	if v468(p168) < (t41[t33.BuyMinRarity] or 1) then
		return false
	end

	if v473 < t33.BuyMinLevel then
		return false
	end

	if #t33.BuyRobots > 0 and not v395(t33.BuyRobots)[v472] then
		return false
	end

	if not (#t33.BuySlots > 0) or v395(t33.BuySlots)[v474] then
		return true
	end

	return false
end
local function v475(p169, p170)
	local RNG = p170 and p170:FindFirstChild("RNG")
	local Pedestal = RNG and RNG:FindFirstChild("Pedestal")

	if not Pedestal then
		return
	end

	local v478 = t39.Robots.Pedestals(Pedestal)

	for i, v in ipairs(t39.Robots.GetOffers(p169)) do
		if u359 or not t33.AutoBuy then
			return
		end

		local v481 = v478[i]

		if v481 and v ~= "" and v471(v) then
			local huge = t39.Robots.Price(v, v410() and v410().Robots) or math.huge

			if t33.BuyReserve <= v411() - huge then
				v428(CFrame.new(v481.Position + Vector3.new(0, 4, 0)))
				task.wait(0.3)

				if v413("BuyPart", i, v) then
					t38.bought += 1
				end

				task.wait(0.3)
			end
		end
	end
end
local function v483()
	local v484 = v420()
	local v485 = v424(v484)

	if v484 and v485 and t39.Robots then
		if not t38.busy and not LocalPlayer:GetAttribute("Carrying") then
			t38.busy = true

			local ok, result = pcall(function()
				if t33.AutoBuy then
					v475(v484, v485)
				end

				if t33.AutoRoll then
					if not u359 then
						local Lever = v485:FindFirstChild("RNG") and v485.RNG:FindFirstChild("Lever")
						local Base = Lever and Lever:FindFirstChild("Base")

						if not Base then
							return
						end

						v428(Base.CFrame * CFrame.new(0, 3, -4))
						task.wait(0.3)

						local attribute = v484:GetAttribute("RNGPulls")

						v418("PullLever")

						if v403(function()
							return v484:GetAttribute("RNGPulls") ~= attribute
						end, 3) then
							t38.pulls += 1
							task.wait(0.4)

							if t33.AutoBuy then
								v475(v484, v485)
							end
						end

						return
					end
				end
			end)

			t38.busy = false

			if not ok then
				error(result, 0)
			end

			task.wait(math.max((t39.Robots.LeverCooldown or 3) - 0.6, 0))

			return
		end
	end
end
local function v491()
	local v492 = v410()

	if v492 then
		if t39.Rebirths then
			local v493 = t39.Rebirths.Count(v492)

			if t39.Rebirths.Maxed(v493) or not t39.Rebirths.Ready(v492) then
				return
			end

			if v413("Rebirth", v493) then
				t38.rebirths += 1
				v389("Rebirthed to " .. tostring(v493 + 1), "Success")
			end

			return
		end
	end
end
local function v494()
	local v495 = v410()
	local Robots = v495 and v495.Robots

	Robots = Robots and v495.Robots.Parts

	if typeof(Robots) ~= "table" then
		return nil
	end

	local v497 = t41[t33.BuildMinRarity] or 1
	local v498 = t33.BuildMode == "Highest Level"
	local t46 = {}

	for k, Robot in pairs(Robots) do
		local _, v503, v504 = v464(k)
		local v505 = v468(k)

		if v504 then
			if (tonumber(Robot) or 0) > 0 and v497 <= v505 then
				local v506 = t46[v504]
				local v507 = not v506

				if v506 then
					local v508 = v498 and {
						v503,
						v505
					} or {
						v505,
						v503
					}
					local v509 = v498 and {
						v506.level,
						v506.rarity
					} or {
						v506.rarity,
						v506.level
					}

					v507 = v508[1] > v509[1] or v508[1] == v509[1] and v508[2] > v509[2]
				end

				if v507 then
					t46[v504] = {
						spec = k,
						level = v503,
						rarity = v505
					}
				end
			end
		end
	end

	local t47 = {}
	local Slots = t39.Robots.Slots or t43

	for _, Slot in ipairs(Slots) do
		if t46[Slot] then
			t47[Slot] = t46[Slot].spec

			continue
		end

		return nil
	end

	return t47
end
local function v514()
	local v515 = v410()

	if not v515 or not t39.Robots then
		return
	end

	local Built = v515.Robots and v515.Robots.Built
	local n8 = 0

	if typeof(Built) == "table" then
		for _ in pairs(Built) do
			n8 += 1
		end
	end

	if (t39.Robots.MaxBuilt or 100) <= n8 then
		return
	end

	local v519 = v494()

	if not v519 then
		return
	end

	if v413("BuildRobot", v519) then
		t38.built += 1

		if t33.BuildEquipBest then
			task.wait(0.5)
			v413("EquipBest")
		end
	end

	task.wait(1)
end
local function v520()
	return not u359 and (t33.AutoJunk or t33.AutoDeposit)
end
local function v521(p171)
	local v522, v523 = v399()

	if not v523 then
		return false
	end

	local n9 = 0
	local Position = v523.Position
	local now = os.clock()
	local v527 = (p171 - v523.Position).Magnitude / math.max(v522.WalkSpeed * 0.6, 4) + 8

	while v520() do
		if not (os.clock() - now < v527) then
			break
		end

		local result = RunService.Heartbeat:Wait()
		local v529, v530 = v399()

		if not v530 then
			return false
		end

		if (v530.Position - Position).Magnitude > 6 then
			n9 += 1
			t38.speedScale = math.max(t38.speedScale - 0.1, 0.5)

			if n9 >= 3 then
				return false
			end

			task.wait(1)
			Position = v530.Position

			continue
		end

		local v531 = p171 - v530.Position

		if v531.Magnitude < 1.5 then
			return true
		end

		local v532 = v529.WalkSpeed * t33.CarrySpeed * t38.speedScale
		local v533 = v530.Position + v531.Unit * math.min(v531.Magnitude, v532 * result)

		v530.CFrame = CFrame.new(v533) * v530.CFrame.Rotation
		v530.AssemblyLinearVelocity = v531.Unit * v532
		Position = v533
	end

	return false
end
local function v534(p172)
	local Junkyard = t39.Junkyard
	local v536 = Junkyard.ScrapOf(p172) ~= nil

	if v536 and not t33.JunkScraps then
		return false
	end

	if not v536 then
		if not t33.JunkParts then
			return false
		end
	end

	local ok, result = pcall(Junkyard.RarityIndex, p172)
	local v539 = ok

	if v539 then
		v539 = v395(t33.JunkRarities)[t40[result] or ""] == true
	end

	return v539
end
local function v540(p173, p174)
	local Junkyard = t39.Junkyard
	local JunkyardFolder = workspace:FindFirstChild("Server") and workspace.Server:FindFirstChild(Junkyard.Folder)

	if not JunkyardFolder then
		return nil
	end

	local t48

	for k, v in pairs(JunkyardFolder:GetAttributes()) do
		local v546 = Junkyard.IdOf(k)
		local v547, v548, v549, v550 = string.match(tostring(v), "^(.-)|([%-%d%.]+)|([%-%d%.]+)|([%-%d%.]+)")

		if v546 and v547 then
			local vector3 = Vector3.new(tonumber(v548), tonumber(v549), tonumber(v550))

			if Junkyard.YardOf(vector3) == "Overworld" and v534(v547) and Junkyard.CanAdd(p173, v547, LocalPlayer) then
				local Magnitude = (vector3 - p174.Position).Magnitude

				if not t48 or Magnitude < t48.dist then
					t48 = {
						id = v546,
						key = v547,
						pos = vector3,
						dist = Magnitude
					}
				end
			end
		end
	end

	return t48
end
local function v553(p175)
	if not v521(p175.pos + Vector3.new(0, 3, 0)) then
		return
	end

	for i = 1, 3 do
		local PickUpJunk, v556 = v413("PickUpJunk", p175.id)

		if PickUpJunk then
			t38.junk += 1

			return
		end

		if v556 == "Slow down" or v556 == "Too fast" then
			task.wait(0.8)

			continue
		end

		return
	end
end
local function v557(p176)
	local v558 = v420()
	local v559 = v424(v558)
	local Entry = v559 and v559:FindFirstChild("Entry")
	local SpawnPad = v558 and v558:FindFirstChild("SpawnPad")

	if not Entry or not v521(Entry.Position + Vector3.new(0, 3, 0)) then
		return
	end

	if SpawnPad and SpawnPad:IsA("BasePart") then
		v521(SpawnPad.Position + Vector3.new(0, 3, 0))
	end

	if v403(function()
		return not LocalPlayer:GetAttribute("Carrying")
	end, 3) then
		t38.delivered += p176
	end
end
local function v562()
	local Junkyard = t39.Junkyard
	local _, v565 = v399()

	if Junkyard then
		if v565 and not t38.busy then
			local v566 = Junkyard.DecodeCarrying(LocalPlayer:GetAttribute(Junkyard.Carrying))
			local v567 = #v566 > 0 and (Junkyard.ScrapOf(v566[1]) == nil or math.min(t33.DepositAt, Junkyard.StackLimit(LocalPlayer)) <= #v566)

			t38.busy = true

			local ok, result = pcall(function()
				local v570 = t33.AutoJunk and not v567

				v570 = v570 and v540(v566, v565)

				if v570 then
					v553(v570)
				elseif t33.AutoDeposit and #v566 > 0 then
					v557(#v566)
				end
			end)

			t38.busy = false

			if not ok then
				error(result, 0)
			end

			return
		end
	end
end
local function v571(p177)
	local v572 = tonumber(p177) or 0

	for _, v in ipairs({
		{
			1e15,
			"Qa"
		},
		{
			1e12,
			"T"
		},
		{
			1e9,
			"B"
		},
		{
			1000000,
			"M"
		},
		{
			1000,
			"K"
		}
	}) do
		if v[1] <= math.abs(v572) then
			return string.format("%.2f%s", v572 / v[1], v[2])
		end
	end

	return tostring(math.floor(v572))
end
local function v575()
	local v576 = v420()
	local v577, v578 = v427(v576)
	local v579 = v410()
	local Core = v579 and v579.Core

	Core = Core and v579.Core.Rebirths or 0

	local t49 = {
		{
			Text = "Cash",
			Value = "$" .. v571(v411())
		},
		{
			Text = "Arena",
			Value = v577 .. (v578 > 0 and " @ floor " .. v578 or "")
		},
		{
			Text = "Rebirths",
			Value = tostring(Core)
		},
		{
			Text = "Session",
			Value = t38.pulls .. " pulls, " .. t38.bought .. " bought, " .. t38.built .. " built"
		},
		{
			Text = "Junk",
			Value = t38.junk .. " picked, " .. t38.delivered .. " delivered, " .. t38.claims .. " claims"
		}
	}

	return t49
end
local function v587()
	local value = select(1, v399())

	if not value then
		return
	end

	if t33.WalkSpeedEnabled then
		if t34[value] == nil then
			t34[value] = value.WalkSpeed
		end

		value.WalkSpeed = t33.WalkSpeed
	elseif t34[value] ~= nil then
		value.WalkSpeed = t34[value]
		t34[value] = nil
	end
end
local function v589(p178)
	t33.WalkSpeedEnabled = p178 == true
	v587()
end
local function v590(p179)
	local walkSpeed = tonumber(p179)

	t33.WalkSpeed = walkSpeed or t33.WalkSpeed

	if t33.WalkSpeedEnabled then
		v587()
	end
end
local function v592(p180)
	t33.InfJump = p180 == true

	if u368 then
		u368:Disconnect()
		u368 = nil
	end

	if not t33.InfJump then
		return
	end

	u368 = v388(UserInputService.JumpRequest:Connect(function()
		if not u359 then
			if t33.InfJump then
				local value = select(1, v399())

				if value then
					value:ChangeState(Enum.HumanoidStateType.Jumping)
				end

				return
			end
		end
	end))
end
local function v594(p181)
	t33.NoClip = p181 == true

	if u369 then
		u369:Disconnect()
		u369 = nil
	end

	if t33.NoClip then
		u369 = v388(RunService.Stepped:Connect(function()
			if u359 or not t33.NoClip then
				return
			end

			local Character = LocalPlayer.Character

			if not Character then
				return
			end

			for _, descendant in ipairs(Character:GetDescendants()) do
				if descendant:IsA("BasePart") then
					if t35[descendant] == nil then
						t35[descendant] = descendant.CanCollide
					end

					descendant.CanCollide = false
				end
			end
		end))

		return
	end

	for k, v in pairs(t35) do
		if k.Parent then
			k.CanCollide = v
		end
	end

	table.clear(t35)
end
local function v600(p182)
	if t36[p182] == nil then
		t36[p182] = {
			HoldDuration = p182.HoldDuration,
			MaxActivationDistance = p182.MaxActivationDistance,
			RequiresLineOfSight = p182.RequiresLineOfSight
		}
	end

	p182.HoldDuration = 0
	p182.MaxActivationDistance = 50
	p182.RequiresLineOfSight = false
end
local function v601(p183)
	t33.InstantProximityPrompt = p183 == true

	if u370 then
		u370:Disconnect()
		u370 = nil
	end

	if t33.InstantProximityPrompt then
		for _, descendant in ipairs(workspace:GetDescendants()) do
			if descendant:IsA("ProximityPrompt") then
				v600(descendant)
			end
		end

		u370 = v388(workspace.DescendantAdded:Connect(function(descendant)
			if not u359 then
				if t33.InstantProximityPrompt then
					if descendant:IsA("ProximityPrompt") then
						v600(descendant)
					end

					return
				end
			end
		end))

		return
	end

	for k, v in pairs(t36) do
		if k.Parent then
			k.HoldDuration = v.HoldDuration
			k.MaxActivationDistance = v.MaxActivationDistance
			k.RequiresLineOfSight = v.RequiresLineOfSight
		end
	end

	table.clear(t36)
end
local function v606()
	if u367 and u367.conn then
		u367.conn:Disconnect()
	end

	local humanoid = u367 and u367.humanoid

	if humanoid then
		if humanoid.Parent and u367.platformStand ~= nil then
			humanoid.PlatformStand = u367.platformStand
		end
	end

	u367 = nil
end
local function v608(p184)
	t33.Fly = p184 == true
	v606()

	if not t33.Fly then
		return
	end

	local v609, v610 = v399()

	if v609 and v610 then
		u367 = {
			humanoid = v609,
			root = v610,
			platformStand = v609.PlatformStand
		}
		v609.PlatformStand = true
		u367.conn = v388(RunService.RenderStepped:Connect(function()
			if u359 or not t33.Fly then
				return
			end

			if UserInputService:GetFocusedTextBox() then
				return
			end

			local v611, v612 = v399()

			if not v611 or not v612 then
				return
			end

			if not workspace.CurrentCamera then
				return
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
				vector3 += Vector3.yAxis
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
				vector3 -= Vector3.yAxis
			end

			if vector3.Magnitude > 0 then
				v612.AssemblyLinearVelocity = vector3.Unit * t33.FlySpeed
			else
				v612.AssemblyLinearVelocity = Vector3.zero
			end

			v611.PlatformStand = true
		end))

		return
	end
end
local function v614(p185)
	t33.FlySpeed = tonumber(p185) or t33.FlySpeed
end
local function v615(p186)
	t33.AutoReconnect = p186 == true

	if u374 then
		u374:Disconnect()
		u374 = nil
	end

	if u375 then
		u375:Disconnect()
		u375 = nil
	end

	if not t33.AutoReconnect then
		n5 += 1

		return
	end

	u374 = v388(GuiService.ErrorMessageChanged:Connect(function()
		if u359 or not t33.AutoReconnect then
			return
		end

		local v616 = n5 + 1

		n5 = v616
		task.delay(1.5, function()
			if not u359 then
				if t33.AutoReconnect and n5 == v616 then
					pcall(function()
						TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
					end)

					return
				end
			end
		end)
	end))
	u375 = v388(TeleportService.TeleportInitFailed:Connect(function(p187)
		if p187 ~= LocalPlayer or u359 or not t33.AutoReconnect then
			return
		end

		task.delay(2, function()
			if not u359 then
				if t33.AutoReconnect then
					pcall(function()
						TeleportService:Teleport(game.PlaceId, LocalPlayer)
					end)

					return
				end
			end
		end)
	end))
end
local function v617(p188)
	t33.Disable3DRendering = p188 == true

	if t33.Disable3DRendering then
		pcall(function()
			RunService:Set3dRenderingEnabled(false)
		end)

		if not u377 then
			local ScreenGui = Instance.new("ScreenGui")

			ScreenGui.Name = "NX_RenderBacking"
			ScreenGui.IgnoreGuiInset = true
			ScreenGui.DisplayOrder = -100
			ScreenGui.ResetOnSpawn = false

			local Frame = Instance.new("Frame")

			Frame.BackgroundColor3 = Color3.new(0, 0, 0)
			Frame.Size = UDim2.fromScale(1, 1)
			Frame.BorderSizePixel = 0
			Frame.Parent = ScreenGui
			ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
			u377 = ScreenGui
		end
	else
		pcall(function()
			RunService:Set3dRenderingEnabled(true)
		end)

		if u377 then
			u377:Destroy()
			u377 = nil
		end
	end
end
local function v620(p189)
	if t37[p189] ~= nil then
		return
	end

	local t55 = {}

	if p189:IsA("ParticleEmitter") or p189:IsA("Trail") or p189:IsA("Beam") or p189:IsA("Fire") or p189:IsA("Smoke") or p189:IsA("Sparkles") then
		t55.Enabled = p189.Enabled
		p189.Enabled = false
	elseif p189:IsA("Explosion") then
		t55.Visible = p189.Visible
		p189.Visible = false
	end

	t37[p189] = t55
end
local function v622(p190)
	t33.FpsBoost = p190 == true

	if u371 then
		u371:Disconnect()
		u371 = nil
	end

	if not t33.FpsBoost then
		for k, v in pairs(t37) do
			if typeof(k) == "Instance" and k.Parent then
				for k2, v2 in pairs(v) do
					pcall(function()
						k[k2] = v2
					end)
				end
			end
		end

		local Lighting2 = t37.Lighting

		if Lighting2 then
			Lighting.GlobalShadows = Lighting2.GlobalShadows
			Lighting.FogEnd = Lighting2.FogEnd
		end

		table.clear(t37)

		return
	end

	if t37.Lighting == nil then
		t37.Lighting = {
			GlobalShadows = Lighting.GlobalShadows,
			FogEnd = Lighting.FogEnd
		}
		Lighting.GlobalShadows = false
		Lighting.FogEnd = 1000000
	end

	for _, descendant in ipairs(workspace:GetDescendants()) do
		v620(descendant)
	end

	u371 = v388(workspace.DescendantAdded:Connect(function(descendant)
		if u359 or not t33.FpsBoost then
			return
		end

		v620(descendant)
	end))
end
local function v630()
	if u359 or not t33.AntiAfk then
		return
	end

	if not workspace.CurrentCamera then
		return
	end

	pcall(function()
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new(), workspace.CurrentCamera.CFrame)
	end)
end
local function v631(p191)
	t33.AntiAfk = p191 == true

	if u372 then
		u372:Disconnect()
		u372 = nil
	end

	if not t33.AntiAfk then
		v408("AntiAfk")

		return
	end

	n4 = os.clock()
	u372 = v388(LocalPlayer.Idled:Connect(function()
		v630()
	end))
	v405("AntiAfk", 1, function()
		if not t33.AntiAfk then
			return
		end

		if os.clock() - n4 >= 60 then
			n4 = os.clock()
			v630()
		end
	end)
end
local function v632(character)
	task.defer(function()
		if u359 then
			return
		end

		v587()

		if t33.Fly then
			v608(true)
		end
	end)

	local Humanoid = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid", 5)

	if Humanoid then
		v388(Humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
			if t33.WalkSpeedEnabled then
				if not (u359 or Humanoid.WalkSpeed == t33.WalkSpeed) then
					Humanoid.WalkSpeed = t33.WalkSpeed
				end
			end
		end))
	end
end

local t56 = {
	AutoFight = {
		1,
		v436
	},
	AutoRetreat = {
		0.5,
		v436
	},
	AutoSpeed = {
		2,
		v441
	},
	AutoDaily = {
		5,
		v446
	},
	AutoQuests = {
		5,
		v446
	},
	AutoGifts = {
		5,
		v446
	},
	AutoRoll = {
		0.5,
		v483
	},
	AutoBuy = {
		2,
		v483
	},
	AutoRebirth = {
		5,
		v491
	},
	AutoBuild = {
		5,
		v514
	},
	AutoJunk = {
		0.3,
		v562
	},
	AutoDeposit = {
		0.3,
		v562
	}
}
local t57 = {
	AutoFight = "Fight",
	AutoRetreat = "Fight",
	AutoDaily = "Claims",
	AutoQuests = "Claims",
	AutoGifts = "Claims",
	AutoRoll = "Parts",
	AutoBuy = "Parts",
	AutoJunk = "Junk",
	AutoDeposit = "Junk"
}
local t58 = {
	feature = function(p192, p193)
		t33[p192] = p193 == true

		local v637 = t56[p192]

		if not v637 then
			return
		end

		local v638 = t57[p192]

		if not v638 then
			v409(p192, t33[p192], v637[1], v637[2])

			return
		end

		local v639 = false
		local huge = math.huge

		for k, v in pairs(t57) do
			if v == v638 and t33[k] then
				v639 = true
				huge = math.min(huge, t56[k][1])
			end
		end

		v409(v638, v639, v639 and huge or 1, v637[2])
	end
}

local function v643()
	for k in pairs(t32) do
		t32[k] = false
	end

	for k in pairs(t56) do
		t33[k] = false
	end

	v589(false)
	v592(false)
	v594(false)
	v601(false)
	v608(false)
	v615(false)
	v617(false)
	v622(false)
	v631(false)
end
local function v646()
	if u359 then
		return
	end

	u359 = true

	local ok, result = pcall(v643)

	if not ok then
		warn("[NEOX HUB] cleanup: " .. tostring(result))
	end

	for _, v in ipairs(t31) do
		pcall(function()
			v:Disconnect()
		end)
	end

	table.clear(t31)
end

local t59 = {}

if t39.Robots and typeof(t39.Robots.List) == "table" then
	for k in pairs(t39.Robots.List) do
		table.insert(t59, k)
	end

	table.sort(t59)
end

local function v653(p194, p195)
	local t60 = {}
	local v655 = p195 or {}

	for _, v in ipairs(v655) do
		if type(p194) == "table" and p194[v] then
			t60[#t60 + 1] = v
		end
	end

	return t60
end
local function v658(p196, p197, p198)
	local _

	return p196:AddToggle(p197, {
		Text = p198,
		Callback = function(p199)
			t58.feature(p197, p199)
		end
	})
end
local function v661()
	local v662 = v349.NX.card("Farm", "Live Stats"):AddParagraph({
		Title = "Session Progress",
		Content = "Loading..."
	})

	task.spawn(function()
		while not u359 do
			pcall(function()
				local t61 = {}

				for _, v in ipairs(v575()) do
					t61[#t61 + 1] = v.Text .. ": " .. v.Value
				end

				v662:SetText(table.concat(t61, "\n"))
			end)
			task.wait(1)
		end
	end)

	local Farm = v349.NX.card("Farm", "Arena Fights")

	v658(Farm, "AutoFight", "Auto Arena Fights")
	v658(Farm, "AutoSpeed", "Auto Set Fight Speed")
	Farm:AddDropdown("FightSpeed", {
		Text = "Arena Speed (None = 2x)",
		Values = t42,
		Callback = function(p200)
			t33.FightSpeed = p200 or "2x"
		end
	})
	v658(Farm, "AutoRetreat", "Auto Retreat At Floor")
	Farm:AddSlider("RetreatFloor", {
		Text = "Retreat Floor",
		Min = 2,
		Max = 200,
		Default = 10,
		Rounding = 0,
		Callback = function(p201)
			t33.RetreatFloor = tonumber(p201) or 10
		end
	})

	local Farm2 = v349.NX.card("Farm", "Rewards & Gifts")

	v658(Farm2, "AutoDaily", "Auto Daily Reward")
	v658(Farm2, "AutoQuests", "Auto Quest Rewards")
	v658(Farm2, "AutoGifts", "Auto Playtime Gifts")
	v658(v349.NX.card("Farm", "Rebirths"), "AutoRebirth", "Auto Rebirth When Ready")

	local Junkyard = v349.NX.card("Junkyard", "Junk Collector")

	v658(Junkyard, "AutoJunk", "Auto Pick Up Junk")
	v658(Junkyard, "AutoDeposit", "Auto Deliver Junk")
	Junkyard:AddSlider("CarrySpeed", {
		Text = "Carry Speed (x Walk)",
		Min = 0.8,
		Max = 2,
		Default = 1.3,
		Rounding = 1,
		Callback = function(p202)
			t38.speedScale = 1
			t33.CarrySpeed = tonumber(p202) or 1.3
		end
	})
	Junkyard:AddSlider("DepositAt", {
		Text = "Deliver After Scraps",
		Min = 1,
		Max = 20,
		Default = 10,
		Rounding = 0,
		Callback = function(p203)
			t33.DepositAt = tonumber(p203) or 10
		end
	})

	local Junkyard2 = v349.NX.card("Junkyard", "Junk Filters")

	Junkyard2:AddDropdown("JunkRarities", {
		Text = "Junk Rarities (None = All)",
		Values = t40,
		Multi = true,
		Callback = function(p204)
			local v670 = v653(p204, t40)

			t33.JunkRarities = #v670 > 0 and v670 or table.clone(t40)
		end
	})
	Junkyard2:AddToggle("JunkScrapsOff", {
		Text = "Skip Scraps",
		Callback = function(p205)
			t33.JunkScraps = not p205
		end
	})
	Junkyard2:AddToggle("JunkPartsOff", {
		Text = "Skip Parts",
		Callback = function(p206)
			t33.JunkParts = not p206
		end
	})

	local v671 = v349.NX.card("Parts & Builds", "Lever Rolls")

	v658(v671, "AutoRoll", "Auto Pull Lever")
	v658(v671, "AutoBuy", "Auto Buy Rolled Parts")
	v671:AddSlider("BuyReserve", {
		Text = "Cash To Keep",
		Min = 0,
		Max = 1000000,
		Default = 0,
		Rounding = 0,
		Callback = function(p207)
			t33.BuyReserve = tonumber(p207) or 0
		end
	})

	local v672 = v349.NX.card("Parts & Builds", "Part Filters")

	v672:AddDropdown("BuyMinRarity", {
		Text = "Minimum Rarity (None = Rare)",
		Values = t40,
		Callback = function(p208)
			t33.BuyMinRarity = p208 or "Rare"
		end
	})
	v672:AddSlider("BuyMinLevel", {
		Text = "Minimum Level",
		Min = 1,
		Max = 3,
		Default = 1,
		Rounding = 0,
		Callback = function(p209)
			t33.BuyMinLevel = tonumber(p209) or 1
		end
	})
	v672:AddDropdown("BuyRobots", {
		Text = "Robot Types (None = Any)",
		Values = t59,
		Multi = true,
		Searchable = #t59 > 8,
		Callback = function(p210)
			t33.BuyRobots = v653(p210, t59)
		end
	})
	v672:AddDropdown("BuySlots", {
		Text = "Part Slots (None = Any)",
		Values = t43,
		Multi = true,
		Callback = function(p211)
			t33.BuySlots = v653(p211, t43)
		end
	})

	local v673 = v349.NX.card("Parts & Builds", "Robot Builder")

	v658(v673, "AutoBuild", "Auto Build Robots")
	v673:AddDropdown("BuildMode", {
		Text = "Choose Parts By (None = Rarity)",
		Values = {
			"Best Rarity",
			"Highest Level"
		},
		Callback = function(p212)
			t33.BuildMode = p212 or "Best Rarity"
		end
	})
	v673:AddDropdown("BuildMinRarity", {
		Text = "Lowest Part Rarity (None = Common)",
		Values = t40,
		Callback = function(p213)
			t33.BuildMinRarity = p213 or "Common"
		end
	})
	v673:AddToggle("BuildEquipBestOff", {
		Text = "Don't Equip After Building",
		Callback = function(p214)
			t33.BuildEquipBest = not p214
		end
	})

	local Character = v349.NX.card("Character", "Movement Tools")

	Character:AddToggle("WalkSpeedEnabled", {
		Text = "Speed Boost",
		Callback = v589
	})
	Character:AddSlider("WalkSpeed", {
		Text = "Speed Value",
		Min = 16,
		Max = 250,
		Default = 32,
		Rounding = 0,
		Callback = v590
	})
	Character:AddToggle("InfJump", {
		Text = "Air Jump",
		Callback = v592
	})
	Character:AddToggle("NoClip", {
		Text = "Walk Through Walls",
		Callback = v594
	})
	Character:AddToggle("InstantProximityPrompt", {
		Text = "Instant Interact",
		Callback = v601
	})

	local Character2 = v349.NX.card("Character", "Flight")

	Character2:AddToggle("Fly", {
		Text = "Flight Mode",
		Callback = v608
	})
	Character2:AddSlider("FlySpeed", {
		Text = "Flight Speed",
		Min = 10,
		Max = 400,
		Default = 60,
		Rounding = 0,
		Callback = v614
	})

	local Character3 = v349.NX.card("Character", "Performance")

	Character3:AddToggle("AutoReconnect", {
		Text = "Auto Rejoin On Kick",
		Callback = v615
	})
	Character3:AddToggle("Disable3DRendering", {
		Text = "Turn Off 3D Rendering",
		Callback = v617
	})
	Character3:AddToggle("FpsBoost", {
		Text = "Low Effects Mode",
		Callback = v622
	})
	Character3:AddToggle("AntiAfkOff", {
		Text = "Allow Idle Kick",
		Callback = function(p215)
			v631(not p215)
		end
	})
end

table.insert(v349.NX.unloadHooks, v646)
v388(LocalPlayer.CharacterAdded:Connect(v632))

if LocalPlayer.Character then
	task.spawn(v632, LocalPlayer.Character)
end

v631(true)
v349:CreateWindow({
	OnUnlocked = v661
})