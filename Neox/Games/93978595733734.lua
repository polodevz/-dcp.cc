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

local spilled = {
	v4 = function()
		local Players = game:GetService("Players")
		local RunService = game:GetService("RunService")
		local UserInputService = game:GetService("UserInputService")
		local HttpService = game:GetService("HttpService")
		local LocalPlayer = Players.LocalPlayer
		local ok, result = pcall(function()
			return getgenv()
		end)
		local _G_ = ok and type(result) == "table" and result or _G

		if type(_G_.NEOX_VD_Unload) == "function" then
			pcall(_G_.NEOX_VD_Unload)
		end

		local t1 = {
			TITLE = "NEOX HUB - Violence District",
			LOGO = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
			DIR = "NEOX HUB/Violence District",
			Registry = {},
			Toggles = {},
			pickers = {},
			connections = {},
			unloadHooks = {},
			panicHooks = {},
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
		local v21, v22, n1, n2, v25, v26, ok2, result2, v29, v30

		if v14 then
			pcall(function()
				if isfile("NeoxHub/WindUI.lua") then
					lua = readfile("NeoxHub/WindUI.lua")
				end
			end)
			v21 = v16(lua)

			if v21 then
				task.spawn(function()
					task.wait(15)

					local ok3, result3 = pcall(function()
						return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
					end)

					if ok3 and type(result3) == "string" and #result3 > 10000 and result3 ~= lua then
						v15(result3)
					end
				end)
			else
				v22 = nil
				n1 = 1
				n2 = 4

				local v33 = 1 - n1

				v25 = v33 + n1

				if not (n1 <= 0) then
					if v25 <= n2 then
						v26 = v25

						local exitTo

						while true do
							ok2, result2 = pcall(function()
								return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
							end)
							v29 = ok2 and v16(result2) or nil

							if v29 then
								exitTo = 1

								break
							end

							v30 = ok2 and "bad source" or result2
							v22 = v30

							if v26 < 4 then
								task.wait(2)
							end

							v25 += n1

							if not (n1 <= 0) then
								if not (v25 <= n2) then
									exitTo = 2

									break
								end

								v26 = v25

								continue
							elseif v25 >= n2 then
								v26 = v25

								continue
							end

							break
						end

						if exitTo == 1 then
							v21 = v29
							v15(result2)

							if not v21 then
								error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v22), 0)
							end
						elseif exitTo == 2 then
							if not v21 then
								error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v22), 0)
							end
						elseif not v21 then
							error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v22), 0)
						end
					elseif not v21 then
						error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v22), 0)
					end
				elseif v25 >= n2 then
					v26 = v25

					local exitTo2

					while true do
						ok2, result2 = pcall(function()
							return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
						end)
						v29 = ok2 and v16(result2) or nil

						if v29 then
							exitTo2 = 1

							break
						end

						v30 = ok2 and "bad source" or result2
						v22 = v30

						if v26 < 4 then
							task.wait(2)
						end

						v25 += n1

						if not (n1 <= 0) then
							if not (v25 <= n2) then
								exitTo2 = 2

								break
							end

							v26 = v25

							continue
						elseif v25 >= n2 then
							v26 = v25

							continue
						end

						break
					end

					if exitTo2 == 1 then
						v21 = v29
						v15(result2)

						if not v21 then
							error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v22), 0)
						end
					elseif exitTo2 == 2 then
						if not v21 then
							error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v22), 0)
						end
					elseif not v21 then
						error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v22), 0)
					end
				elseif not v21 then
					error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v22), 0)
				end
			end
		else
			v21 = v16(lua)

			if v21 then
				task.spawn(function()
					task.wait(15)

					local ok3, result3 = pcall(function()
						return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
					end)

					if ok3 and type(result3) == "string" and #result3 > 10000 and result3 ~= lua then
						v15(result3)
					end
				end)
			else
				v22 = nil
				n1 = 1
				n2 = 4
				v25 = 1 - n1 + n1

				if not (n1 <= 0) then
					if v25 <= n2 then
						v26 = v25

						local exitTo3

						while true do
							ok2, result2 = pcall(function()
								return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
							end)
							v29 = ok2 and v16(result2) or nil

							if v29 then
								exitTo3 = 1

								break
							end

							v30 = ok2 and "bad source" or result2
							v22 = v30

							if v26 < 4 then
								task.wait(2)
							end

							v25 += n1

							if not (n1 <= 0) then
								if not (v25 <= n2) then
									exitTo3 = 2

									break
								end

								v26 = v25

								continue
							elseif v25 >= n2 then
								v26 = v25

								continue
							end

							break
						end

						if exitTo3 == 1 then
							v21 = v29
							v15(result2)

							if not v21 then
								error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v22), 0)
							end
						elseif exitTo3 == 2 then
							if not v21 then
								error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v22), 0)
							end
						elseif not v21 then
							error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v22), 0)
						end
					elseif not v21 then
						error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v22), 0)
					end
				elseif v25 >= n2 then
					v26 = v25

					local exitTo4

					while true do
						ok2, result2 = pcall(function()
							return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
						end)
						v29 = ok2 and v16(result2) or nil

						if v29 then
							exitTo4 = 1

							break
						end

						v22 = ok2 and "bad source" or result2

						if v26 < 4 then
							task.wait(2)
						end

						v25 += n1

						if not (n1 <= 0) then
							if not (v25 <= n2) then
								exitTo4 = 2

								break
							end

							v26 = v25

							continue
						elseif v25 >= n2 then
							v26 = v25

							continue
						end

						break
					end

					if exitTo4 == 1 then
						v21 = v29
						v15(result2)

						if not v21 then
							error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v22), 0)
						end
					elseif exitTo4 == 2 then
						if not v21 then
							error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v22), 0)
						end
					elseif not v21 then
						error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v22), 0)
					end
				elseif not v21 then
					error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v22), 0)
				end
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
				"Survivor",
				"heart-pulse",
				"Gameplay"
			},
			{
				"Combat",
				"crosshair",
				"Gameplay"
			},
			{
				"Killer",
				"skull",
				"Gameplay"
			},
			{
				"Movement",
				"footprints",
				"Player & World"
			},
			{
				"Visuals",
				"eye",
				"Player & World"
			},
			{
				"Camera",
				"camera",
				"Player & World"
			},
			{
				"Teleport",
				"map-pin",
				"Player & World"
			},
			{
				"Misc",
				"wrench",
				"Hub"
			},
			{
				"Config",
				"save",
				"Hub"
			},
			{
				"Settings",
				"settings",
				"Hub"
			}
		}
		local t3 = {
			Movement = {
				"Movement",
				"Mobility"
			},
			["Server Utility"] = {
				"Misc",
				"Match & Privacy"
			},
			["Fake Perks"] = {
				"Movement",
				"Free Speed Perks"
			},
			["Camera Settings"] = {
				"Camera",
				"View"
			},
			["Camera DBD"] = {
				"Camera",
				"Shoulder Cam"
			},
			["Streamer Mode"] = {
				"Misc",
				"Match & Privacy"
			},
			["Players Utility"] = {
				"Movement",
				"Extra Movement"
			},
			Crosshair = {
				"Visuals",
				"Custom Crosshair"
			},
			["Copy Avatar"] = {
				"Misc",
				"Avatar Swap"
			},
			["Generator Settings"] = {
				"Survivor",
				"Repair Boost"
			},
			["Silent Aim (Pistol)"] = {
				"Combat",
				"Twist Of Fate Pistol"
			},
			["Anti Hook"] = {
				"Survivor",
				"Hook Escape"
			},
			["Survivor Ability"] = {
				"Survivor",
				"Survivor Tools"
			},
			["Survivor Aimbot"] = {
				"Combat",
				"Survivor Aim Assist"
			},
			["Auto Parry V1"] = {
				"Combat",
				"Parry Assist (Classic)"
			},
			["Auto Parry V2"] = {
				"Combat",
				"Parry Assist (Smart)"
			},
			["Auto Drop Pallet"] = {
				"Survivor",
				"Chase Escape"
			},
			["Killer Aimbot"] = {
				"Killer",
				"Melee Aim Assist"
			},
			["Silent Veil"] = {
				"Killer",
				"Veil Spear"
			},
			["Killer Ability"] = {
				"Killer",
				"Killer Tools"
			},
			["Silent Aim Flask (Cure)"] = {
				"Killer",
				"Cure Flask"
			},
			["Anti Looping"] = {
				"Killer",
				"Killer Tools"
			},
			["ESP Settings"] = {
				"Visuals",
				"Player Vision"
			},
			["World Effects"] = {
				"Visuals",
				"Lighting & World"
			},
			["Map ESP"] = {
				"Visuals",
				"Object Vision"
			},
			Information = {
				"Visuals",
				"Match Intel"
			},
			["Teleport Map"] = {
				"Teleport",
				"Object Teleports"
			},
			["Teleport Player"] = {
				"Teleport",
				"Player Teleport"
			}
		}
		local t4 = {
			["Auto Vault"] = "Auto Window Vault",
			["Auto Pallet Slide"] = "Auto Slide Over Pallets",
			["Auto Run PC"] = "Auto Sprint (PC)",
			["Auto Run Mobile"] = "Auto Sprint (Mobile)",
			["Enable Speed Boost"] = "Walk Speed Boost",
			SpeedAmount = "Boost Strength",
			["Skip Endscreen"] = "Skip End Screen",
			["Quick Recovery"] = "Quick Recovery Perk",
			["Perfect Landing"] = "Perfect Landing Perk",
			Flowstate = "Flowstate Perk",
			["Adrenaline Rush"] = "Adrenaline Rush Perk",
			["Perk Cooldown"] = "Perk Cooldown (s)",
			["Enable Stretch Res"] = "Stretched Screen",
			["Stretch Amount"] = "Stretch Ratio",
			["Third Person (Killer)"] = "Killer Third Person",
			["Infinity Zoom Out"] = "Max Zoom Unlocked",
			["Camera FOV"] = "Custom FOV",
			["FOV Value"] = "FOV Amount",
			Fly = "Flight Mode",
			["Fly Speed"] = "Flight Speed",
			["DBD Camera"] = "Shoulder Cam",
			["DBD Distance"] = "Cam Distance",
			["DBD Height"] = "Cam Height",
			["DBD Run Smooth"] = "Follow Smoothness",
			["DBD Look Smooth"] = "Look Smoothness",
			["DBD Sensitivity"] = "Mouse Sensitivity",
			["DBD Pitch Min"] = "Lowest Pitch",
			["DBD Pitch Max"] = "Highest Pitch",
			["DBD FOV"] = "Shoulder Cam FOV",
			["Streamer Mode"] = "Hide Player Names",
			["Moonwalk GUI"] = "Moonwalk Button (Mobile)",
			["Moonwalk PC"] = "Moonwalk",
			["Enable Crosshair"] = "Show Crosshair",
			Style = "Crosshair Style",
			Size = "Crosshair Size",
			Thickness = "Crosshair Thickness",
			["Position X"] = "Crosshair Offset X",
			["Position Y"] = "Crosshair Offset Y",
			["Select Avatar"] = "Preset Avatar",
			["Username / ID"] = "Username Or ID",
			["Apply Avatar"] = "Wear Avatar",
			["Random Avatar"] = "Wear Random Avatar",
			["Reset Avatar"] = "Restore My Avatar",
			["Add to Favorite"] = "Save To Favorites",
			Favorites = "Saved Avatars",
			["Delete Favorite"] = "Remove From Favorites",
			["Apply Korless"] = "Korless Head Look",
			["Auto Skill Check"] = "Perfect Skill Checks",
			["Skill Check Mode"] = "Skill Check Style",
			["Gen Boost Mode"] = "Repair Boost Mode",
			["Gen Boost (Multi-Repair)"] = "Repair Boost",
			["Silent Aim Twist Of Fate"] = "Pistol Silent Aim",
			["Predict Aim ToF"] = "Movement Prediction",
			["Block aim Knocked"] = "Skip Knocked Players",
			["Lock Aim (Twist Of Fate)"] = "Sticky Target",
			Wallcheck = "Visible Targets Only",
			["Enable Laser Effect"] = "Aim Laser",
			["Silent Aim Flashlight"] = "Flashlight Silent Aim",
			FlashHeadOffset = "Flashlight Height Offset",
			["Anti Hook"] = "Anti Hook (Desync)",
			Offset = "Desync Depth",
			["Send HZ"] = "Desync Rate (Hz)",
			["Instant TP Gate"] = "Instant Gate Cast",
			["Auto Crouch (Dodge S1)"] = "Auto Crouch Dodge",
			["Unlimited Vault"] = "Ignore Blocked Windows",
			["Anti Slow Vault"] = "Fast Vault",
			["Flowstate No CD"] = "Permanent Flowstate",
			["No Fall Damage"] = "Fall Damage Immunity",
			["Bypass Exit Gate"] = "Walk Through Exit Gates",
			["Self Heal"] = "Silent Self Heal",
			["God Mode (Anti Knockdown)"] = "Anti Knockdown",
			["Instant Escape"] = "Teleport To Exit",
			["Enable Aimbot"] = "Survivor Aim Assist",
			["Show FOV Circle"] = "Show Aim Circle",
			["Show FOV"] = "Show Aim Circle",
			["FOV Radius"] = "Aim Circle Size",
			FOV = "Aim Circle Size",
			["Max Distance"] = "Aim Range",
			["Max Dist"] = "Aim Range",
			Smoothness = "Aim Smoothness",
			["Predict Offset"] = "Lead Amount",
			["Target Part"] = "Aim At",
			["Auto Parry V1"] = "Classic Auto Parry",
			["Custom GUI (V1)"] = "On-Screen Parry Button",
			["Safety Parry"] = "Safe Parry",
			["Aggressive Mode"] = "Aggressive Timing",
			["Show Range Circle"] = "Show Parry Range",
			["Parry Radius"] = "Parry Range",
			["Face Sensitivity"] = "Facing Tolerance",
			["Killer Face"] = "Facing Tolerance",
			["Auto Parry V2"] = "Smart Auto Parry",
			Mode = "Timing Mode",
			Trigger = "Parry Input",
			["Auto Drop Pallet"] = "Auto Pallet Drop",
			Safety = "Smart Drop",
			["Trigger Distance"] = "Drop Distance",
			["Drop All Pallets"] = "Drop Every Pallet",
			["Enable Aimbot (Melee)"] = "Melee Aim Assist",
			["Silent Veil"] = "Spear Silent Aim",
			["Auto Predict"] = "Smart Prediction",
			Lead = "Lead Strength",
			["Spear Speed"] = "Spear Velocity",
			["Spear Gravity"] = "Spear Drop",
			["Aura Speed"] = "Aura Spear Velocity",
			["Aura Gravity"] = "Aura Spear Drop",
			["Anti Blind (Flashlight)"] = "Flashlight Immunity",
			["Anti Parry"] = "Ignore Parries",
			["Infinite Lunge"] = "Endless Lunge",
			["Auto Stalk"] = "Auto Stalk (Masked)",
			["No Slowdown Killer"] = "No Attack Slowdown",
			["Skill Hidden No CD"] = "Hidden: No Ability Cooldown",
			["Infinite Corrupt (Abyssal)"] = "Abyssal: Endless Corrupt",
			["Silent Aim Flask"] = "Flask Silent Aim",
			["Flask Laser"] = "Flask Aim Laser",
			["Block Vault & Pallets"] = "Block Survivor Vaults & Pallets",
			["Enable ESP"] = "Master ESP Switch",
			["ESP Max Distance"] = "ESP Range",
			["ESP Name"] = "Name Tags",
			["ESP Distance"] = "Distance Tags",
			["ESP Status survivors"] = "Health State Tags",
			["ESP Item Icon"] = "Held Item Icons",
			["ESP Killer Warn"] = "Killer Nearby Warning",
			["ESP Outline Mode"] = "Outline Style",
			["ESP Hook Count"] = "Hook Stage Tags",
			["Full Bright"] = "Bright Mode",
			["Time Of Day"] = "Clock Time",
			["No Fog"] = "Clear Fog",
			["No Shadow"] = "Remove Shadows",
			["Remove Texture (Low GFX)"] = "Low Detail Mode",
			["Generator Name & Progress"] = "Generator Progress",
			["Refresh Map"] = "Rescan Objects",
			["Next Killer Display"] = "Next Killer Prediction",
			["Next Map Prediction"] = "Upcoming Map",
			["Killer Perks Display"] = "Killer Loadout",
			["Killer Stun Indicator"] = "Killer Stun Timer",
			["Spectator info"] = "Spectator Counter",
			["Refresh Map Cache"] = "Rescan Map Objects",
			["Teleport To Generator"] = "TP: Next Generator",
			["Teleport To Hook"] = "TP: Next Hook",
			["Teleport To Gate"] = "TP: Next Exit Gate",
			["Teleport To Pallet"] = "TP: Next Pallet",
			["Teleport To Window"] = "TP: Next Window",
			["Select Player"] = "Chosen Player",
			["Refresh Player List"] = "Reload Player List",
			["Teleport To Player"] = "TP: Chosen Player",
			["Gate Color"] = "Exit Gate Color",
			["Player ESP"] = "Show Survivors",
			["Killer ESP"] = "Show Killer",
			["Generator ESP"] = "Show Generators",
			["Pallet ESP"] = "Show Pallets",
			["Window ESP"] = "Show Windows",
			["Hook ESP"] = "Show Hooks",
			["Gate ESP"] = "Show Exit Gates",
			["SCP ESP"] = "Show SCP Objects",
			["Crosshair Color"] = "Crosshair Tint",
			["Player ESP Color"] = "Survivor Color",
			["Killer ESP Color"] = "Killer Color"
		}
		local t5 = {
			["Fake Quick Recovery"] = "Quick Recovery Perk",
			["Fake Perfect Landing"] = "Perfect Landing Perk",
			["Fake Flowstate"] = "Flowstate Perk",
			["Fake Perks"] = "Free Speed Perks",
			["DBD Camera"] = "Shoulder Cam",
			["Stretch Res"] = "Stretched Screen",
			["Infinity Zoom"] = "Max Zoom Unlocked",
			["Third Person"] = "Killer Third Person",
			["Camera FOV"] = "Custom FOV",
			["Remove Texture"] = "Low Detail Mode",
			["Stun Indicator"] = "Killer Stun Timer",
			["Spectator Info"] = "Spectator Counter",
			["God Mode"] = "Anti Knockdown",
			["Bypass Gate"] = "Walk Through Exit Gates",
			["Instant TP Gate"] = "Instant Gate Cast",
			["Gen Boost"] = "Repair Boost",
			["TP Generator"] = "Teleport",
			["TP Hook"] = "Teleport",
			["TP Gate"] = "Teleport",
			["TP Pallet"] = "Teleport",
			["TP Window"] = "Teleport",
			["Flowstate No CD"] = "Permanent Flowstate",
			["Skill Hidden No CD"] = "Hidden: No Ability Cooldown",
			["Infinite Corrupt"] = "Abyssal: Endless Corrupt",
			["Anti Blind"] = "Flashlight Immunity",
			["Counter Auto Parry"] = "Ignore Parries",
			["Silent Veil"] = "Spear Silent Aim",
			["Killer Aimbot"] = "Melee Aim Assist",
			["Survivor Aimbot"] = "Survivor Aim Assist",
			["Predict Aim"] = "Movement Prediction",
			["Flash Silent Aim"] = "Flashlight Silent Aim",
			["Auto Parry V1"] = "Classic Auto Parry",
			["Auto Parry V2"] = "Smart Auto Parry",
			["Auto Parry GUI"] = "On-Screen Parry Button",
			["Auto Parry"] = "Parry Assist",
			["Moonwalk GUI"] = "Moonwalk Button",
			["Moonwalk PC"] = "Moonwalk",
			["Copy Avatar"] = "Avatar Swap",
			Korless = "Korless Head Look",
			["Drop All Pallet"] = "Drop Every Pallet",
			["Auto Drop Pallet"] = "Auto Pallet Drop",
			["Anti Looping"] = "Chase Control",
			["Next Killer Display"] = "Next Killer Prediction",
			["Killer Perks Display"] = "Killer Loadout",
			["Streamer Mode"] = "Hide Player Names",
			["Skip Endscreen"] = "Skip End Screen",
			["Self Heal"] = "Silent Self Heal",
			["Unlimited Vault"] = "Ignore Blocked Windows",
			["Anti Slow Vault"] = "Fast Vault",
			["No Fall Damage"] = "Fall Damage Immunity",
			["Anti Hook"] = "Anti Hook (Desync)",
			["Speed Boost"] = "Walk Speed Boost",
			["Auto Vault"] = "Auto Window Vault",
			["Auto Pallet Slide"] = "Auto Slide Over Pallets",
			["No Fog"] = "Clear Fog",
			["No Shadow"] = "Remove Shadows",
			["Full Bright"] = "Bright Mode",
			["Infinite Lunge"] = "Endless Lunge",
			["No Slowdown Killer"] = "No Attack Slowdown",
			["Hook ESP"] = "Show Hooks",
			["Next Map Prediction"] = "Upcoming Map",
			["Silent Aim Flask"] = "Flask Silent Aim",
			["Flask Laser"] = "Flask Aim Laser",
			["Instant Escape"] = "Teleport To Exit",
			ESP = "ESP"
		}

		local function v44(p3)
			local v45 = tostring(p3 or "")

			return t4[v45] or v45
		end

		local u46

		t1.tabs = {}

		local t6 = {
			Scheme = {},
			NX = t1,
			Notify = function(p4, p5)
				if not t1.alive or type(p5) ~= "table" then
					return
				end

				local v48 = tostring(p5.Description or p5.Content or "")

				if v48 == "Enabled" or v48 == "Disabled" then
					return
				end

				if not t1.alerts and not p5.Force then
					return
				end

				local v49 = tostring(p5.Title or "NEOX HUB")
				local v50 = t5[v49] or t4[v49] or v49

				pcall(function()
					v21:Notify({
						Title = v50,
						Content = v48,
						Duration = tonumber(p5.Duration) or 3,
						Icon = "bell"
					})
				end)
			end,
			SetWatermark = function()
			end
		}

		local function v51(p6, p7)
			p6.Value = p7
			p6.fired = (p6.fired or 0) + 1

			if p6.building or not p6.Callback then
				return
			end

			local ok3, result3 = pcall(p6.Callback, p7)

			if not ok3 then
				warn("[NEOX HUB] " .. tostring(p6.key) .. ": " .. tostring(result3))
			end
		end
		local function v54(p8, p9, p10)
			local fired = p8.fired or 0

			pcall(p9)

			if (p8.fired or 0) == fired then
				v51(p8, p10)
			end
		end

		local t7 = {}

		t7.__index = t7
		t7.SetValue = function(p11, p12)
			local Type = p11.Type

			if Type == "Toggle" then
				local v58 = p12 == true

				v54(p11, function()
					p11.element:Set(v58)
				end, v58)
			elseif Type == "Slider" then
				local v59 = math.clamp(tonumber(p12) or p11.Default, p11.Min, p11.Max)

				v54(p11, function()
					p11.element:Set(v59)
				end, v59)
			elseif Type == "Dropdown" then
				v54(p11, function()
					p11.element:Select(p12)
				end, p12)
			elseif Type == "Color" then
				local color3 = typeof(p12) == "Color3" and p12 or type(p12) == "string" and Color3.fromHex(p12) or p11.Default

				p11.building = true
				pcall(function()
					p11.element:Update(color3)
				end)
				p11.building = false
				v51(p11, color3)
			else
				local v61 = tostring(p12 or "")

				v54(p11, function()
					p11.element:Set(v61)
				end, v61)
			end
		end
		t7.Set = function(p13, p14)
			p13:SetValue(p14)
		end
		t7.Refresh = function(p15, p16)
			p15.Values = p16 or {}
			p15.building = true
			pcall(function()
				p15.element:Refresh(p15.Values)
			end)

			if p15.Value ~= nil and table.find(p15.Values, p15.Value) then
				pcall(function()
					p15.element:Select(p15.Value)
				end)
			end

			p15.building = false
		end

		local Refresh = t7.Refresh
		local Refresh2 = t7.Refresh

		t7.SetValues = t7.Refresh
		t7.SetOptions = Refresh
		t7.Update = Refresh2

		local t8 = {}

		t8.__index = t8

		local function v65(p17, p18, p19, p20, p21, p22)
			local Flag = type(p22) == "table" and p22.Flag or p17.source .. "/" .. tostring(p19)
			local v67 = Flag
			local n3 = 1

			while t1.Registry[Flag] do
				n3 += 1
				Flag = v67 .. "#" .. n3
			end

			local v69 = v44(p19)

			p20.key = Flag
			p20.Type = p18
			p20.Default = p21
			p20.title = v69
			t1.Registry[Flag] = {
				key = Flag,
				kind = p18,
				obj = p20,
				default = p21,
				order = #t1.order + 1
			}
			t1.order[#t1.order + 1] = Flag

			if p18 == "Toggle" then
				t1.Toggles[Flag] = p20
			end

			return p20
		end

		t1.order = {}

		local function v70(p23, p24, p25)
			p24.AddKeyPicker = function(p26, p27, p28)
				if type(p28) == "table" and p28.Text then
					t1.pickers[#t1.pickers + 1] = {
						text = p24.title .. " Key",
						default = p28.Default,
						callback = p28.Callback,
						toggle = p24,
						key = "Key_" .. p24.key
					}
				end

				return p24
			end
			p24.AddColorPicker = function(p29, p30, p31)
				return p23:AddColorPicker(type(p31) == "table" and p31.Title or v44(p25) .. " Color", p30, p31)
			end

			return p24
		end

		t8.AddToggle = function(p32, p33, p34, p35, p36)
			local obj = setmetatable({
				Value = p34 == true,
				Callback = p35,
				building = true
			}, t7)

			v65(p32, "Toggle", p33, obj, p34 == true, p36)
			obj.element = p32.tab:Toggle({
				Title = v44(p33),
				Value = p34 == true,
				Callback = function(p37)
					v51(obj, p37 == true)
				end
			})
			obj.building = false

			return v70(p32, obj, p33)
		end
		t8.AddCheckbox = t8.AddToggle
		t8.AddSlider = function(p38, p39, p40, p41, p42, p43, p44)
			local v72 = type(p44) == "table" and tonumber(p44.Increment)

			v72 = v72 or nil

			if not v72 then
				v72 = math.floor(p40) == p40 and math.floor(p41) == p41 and math.floor(p42) == p42 and 1 or 0.01
			end

			local obj = setmetatable({
				Value = p42,
				Min = p40,
				Max = p41,
				Callback = p43,
				building = true
			}, t7)

			v65(p38, "Slider", p39, obj, p42, p44)
			obj.element = p38.tab:Slider({
				Title = v44(p39),
				Step = v72,
				Value = {
					Min = p40,
					Max = p41,
					Default = p42
				},
				Callback = function(p45)
					local v74 = tonumber(p45) or p42

					if v72 < 1 then
						local v75 = 1 / v72

						v74 = math.floor(v74 * v75 + 0.5) / v75
					end

					v51(obj, v74)
				end
			})
			obj.building = false

			return v70(p38, obj, p39)
		end
		t8.AddDropdown = function(p46, p47, p48, p49, p50, p51)
			local v76 = type(p48) == "table" and p48
			local v77 = v76 or {}
			local v78 = v77[1]
			local obj = setmetatable({
				Value = v78,
				Values = v77,
				Callback = p50,
				building = true
			}, t7)

			v65(p46, "Dropdown", p47, obj, v78, p51)
			obj.element = p46.tab:Dropdown({
				Title = v44(p47),
				Values = v77,
				Value = v78,
				Callback = function(p52)
					if type(p52) == "table" then
						p52 = p52.Title or p52[1]
					end

					v51(obj, p52)
				end
			})
			obj.building = false

			return obj
		end
		t8.AddTextbox = function(p53, p54, p55, p56, p57)
			local obj = setmetatable({
				Value = "",
				Callback = p56,
				building = true
			}, t7)

			v65(p53, "Input", p54, obj, "", p57)
			obj.element = p53.tab:Input({
				Title = v44(p54),
				Value = "",
				Placeholder = p55,
				Callback = function(p58)
					v51(obj, tostring(p58 or ""))
				end
			})
			obj.building = false

			return obj
		end
		t8.AddButton = function(p59, p60, p61)
			local tab = p59.tab
			local _

			return tab:Button({
				Title = v44(p60),
				Callback = function()
					local ok3, result3 = pcall(p61)

					if not ok3 then
						warn("[NEOX HUB] " .. tostring(p60) .. ": " .. tostring(result3))
					end
				end
			})
		end
		t8.AddColorPicker = function(p62, p63, p64, p65)
			if typeof(p63) == "Color3" then
				local v86 = p63
				local v87 = p64

				p63 = "Color"
				p64 = v86
				p65 = v87
			end

			local v88 = type(p65) == "table" and p65 or {}
			local color3 = typeof(p64) == "Color3" and p64 or Color3.new(1, 1, 1)
			local obj = setmetatable({
				Value = color3,
				Callback = v88.Callback,
				building = true
			}, t7)

			v65(p62, "Color", p63, obj, color3, v88)
			obj.element = p62.tab:Colorpicker({
				Title = v44(v88.Title or p63),
				Default = color3,
				Callback = function(p66)
					v51(obj, p66)
				end
			})
			obj.building = false

			return obj
		end
		t8.AddKeybind = function()
		end
		t8.AddConfigManager = function()
		end

		local t9 = {}
		local v92, v93, v94 = pairs({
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
			Survivor = {
				{
					"AFK Autofarm",
					"bot",
					true
				},
				{
					"Auto Generators",
					"zap",
					true
				},
				{
					"Repair Boost",
					"gauge"
				},
				{
					"Auto Skill Checks",
					"target"
				},
				{
					"Healing & Rescue",
					"heart-pulse"
				},
				{
					"Hook Escape",
					"anchor"
				},
				{
					"Exit Gates",
					"door-open"
				},
				{
					"Chase Escape",
					"footprints"
				},
				{
					"Item Automation",
					"package"
				},
				{
					"Survivor Tools",
					"shield"
				}
			},
			Combat = {
				{
					"Survivor Aim Assist",
					"crosshair",
					true
				},
				{
					"Twist Of Fate Pistol",
					"target"
				},
				{
					"Parry Assist (Smart)",
					"shield-check"
				},
				{
					"Parry Assist (Classic)",
					"shield"
				}
			},
			Killer = {
				{
					"Killer Status",
					"activity",
					true
				},
				{
					"Auto Swing",
					"swords",
					true
				},
				{
					"Auto Actions",
					"hand"
				},
				{
					"Power Automation",
					"flame"
				},
				{
					"Chase Follow",
					"route"
				},
				{
					"Melee Aim Assist",
					"crosshair"
				},
				{
					"Veil Spear",
					"sparkles"
				},
				{
					"Cure Flask",
					"flask-conical"
				},
				{
					"Killer Tools",
					"skull"
				}
			},
			Movement = {
				{
					"Mobility",
					"footprints",
					true
				},
				{
					"Extra Movement",
					"move"
				},
				{
					"Free Speed Perks",
					"zap"
				}
			},
			Visuals = {
				{
					"Player Vision",
					"eye",
					true
				},
				{
					"Object Vision",
					"radar"
				},
				{
					"Extra Tags",
					"tag"
				},
				{
					"Lighting & World",
					"sun"
				},
				{
					"Match Intel",
					"info"
				},
				{
					"Custom Crosshair",
					"crosshair"
				}
			},
			Camera = {
				{
					"View",
					"camera",
					true
				},
				{
					"Shoulder Cam",
					"video"
				},
				{
					"Free Roam Camera",
					"navigation"
				}
			},
			Teleport = {
				{
					"Quick Teleports",
					"zap",
					true
				},
				{
					"Object Teleports",
					"map-pin"
				},
				{
					"Player Teleport",
					"users"
				}
			},
			Misc = {
				{
					"Server",
					"server",
					true
				},
				{
					"Match & Privacy",
					"lock"
				},
				{
					"Avatar Swap",
					"user"
				},
				{
					"FPS & AFK",
					"gauge"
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
					"Panic",
					"ban",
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
		})

		for k, v in v92, v93, v94 do
			for i, v2 in ipairs(v) do
				t9[k .. "/" .. v2[1]] = {
					order = i * 10,
					icon = v2[2],
					opened = v2[3] == true
				}
			end
		end

		local t10 = {}

		t10.__index = t10
		t1.boxes = {}
		t1.extraOrder = 500

		local function v100(p67)
			if p67.obj then
				return p67.obj
			end

			local Misc = t1.tabs[p67.tabName] or t1.tabs.Misc
			local v102 = t9[p67.tabName .. "/" .. p67.header]

			if not v102 then
				t1.extraOrder += 10
				v102 = {
					order = t1.extraOrder,
					opened = false
				}
			end

			local function v103(p68)
				local ok3, result3 = pcall(function()
					return Misc:Section({
						Title = p67.header,
						Icon = p68,
						Box = true,
						BoxBorder = true,
						Opened = v102.opened,
						TextSize = 17
					})
				end)

				if ok3 and type(result3) == "table" and type(result3.Toggle) == "function" then
					return result3
				end

				return nil
			end

			local icon = v102.icon and v103(v102.icon) or v103(nil)

			if icon then
				pcall(function()
					icon.ElementFrame.LayoutOrder = v102.order
				end)
				p67.obj = icon
			else
				pcall(function()
					Misc:Section({
						Title = p67.header
					})
				end)
				p67.obj = Misc
			end

			return p67.obj
		end

		local v107, v108, v109 = ipairs({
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
		})

		for _, v in v107, v108, v109 do
			t10[v] = function(p69, p70)
				return v100(p69)[v](v100(p69), p70)
			end
		end

		t1.section = function(p71, p72)
			if not t1.tabs[p71] then
				p71 = "Misc"
			end

			local v112 = p71 .. "/" .. p72
			local obj = t1.boxes[v112]

			if not obj then
				obj = setmetatable({
					tabName = p71,
					header = p72
				}, t10)
				t1.boxes[v112] = obj
			end

			return obj
		end

		local function v114(p73, p74)
			local v115 = t3[p74]
			local v116 = v115

			v116 = v116 and v115[1]

			if not v116 then
				v116 = p73 == "Main" and "Misc"
				v116 = v116 or p73 == "Visual" and "Visuals" or p73
			end

			return v116, v115 and v115[2] or v44(p74)
		end

		t1.card = function(p75, p76)
			return setmetatable({
				tab = t1.section(p75, p76),
				source = "NX/" .. p75 .. "/" .. p76
			}, t8)
		end

		local t11 = {}

		t11.__index = t11
		t11.CreatePage = function(p77)
			return p77
		end
		t11.CreateSection = function(p78, p79)
			local v118, v119 = v114(p78.name, p79)

			return setmetatable({
				tab = t1.section(v118, v119),
				source = p78.name .. "/" .. tostring(p79)
			}, t8)
		end

		local t12 = {}

		t12.__index = t12
		t12.CreateTab = function(p80, p81)
			task.wait()

			return setmetatable({
				name = p81
			}, t11)
		end
		t12.SetMenuKey = function()
		end
		t12.SetTransparency = function()
		end
		t12.SetLocked = function()
		end
		t6.CreateWindow = function()
			u46 = v21:CreateWindow({
				Title = t1.TITLE,
				Icon = t1.LOGO,
				Folder = "NEOX HUB",
				Size = UDim2.fromOffset(620, 460),
				Theme = "NEOX",
				SideBarWidth = 190,
				HideSearchBar = false,
				KeySystem = false,
				User = {
					Enabled = true,
					Anonymous = false,
					Callback = function()
						pcall(function()
							u46:SelectTab(1)
						end)
					end
				},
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
			t1.Window = u46
			t1.menuKey = Enum.KeyCode.Q
			pcall(function()
				u46:SetToggleKey(Enum.KeyCode.Q)
			end)
			pcall(function()
				v21:SetNotificationLower(true)
			end)

			local t13 = {}

			for _, v in ipairs(t2) do
				local v124 = v[3]
				local v125 = u46

				if v124 then
					if t13[v124] == nil then
						local ok3, result3 = pcall(function()
							return u46:Section({
								Title = v124,
								Opened = true
							})
						end)

						t13[v124] = ok3 and type(result3) == "table" and type(result3.Tab) == "function" and result3 or false
					end

					v125 = t13[v124] or u46
				end

				local ok3, result3 = pcall(function()
					return v125:Tab({
						Title = v[1],
						Icon = v[2]
					})
				end)

				if not ok3 or type(result3) ~= "table" then
					result3 = u46:Tab({
						Title = v[1],
						Icon = v[2]
					})
				end

				t1.tabs[v[1]] = result3
			end

			pcall(function()
				u46:OnDestroy(function()
					t1.windowGone = true

					if t1.unload then
						t1.unload()
					end
				end)
			end)
			pcall(function()
				local ScreenGui = Instance.new("ScreenGui")

				ScreenGui.Name = "NX_Cursor"
				ScreenGui.ResetOnSpawn = false
				ScreenGui.IgnoreGuiInset = true

				if not pcall(function()
					ScreenGui.Parent = typeof(gethui) == "function" and gethui() or game:GetService("CoreGui")
				end) then
					ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
				end

				local TextButton = Instance.new("TextButton")

				TextButton.Name = "Release"
				TextButton.Modal = true
				TextButton.Text = ""
				TextButton.BackgroundTransparency = 1
				TextButton.Size = UDim2.fromOffset(1, 1)
				TextButton.Visible = false
				TextButton.Parent = ScreenGui
				t1.cursorGui = ScreenGui

				local u132 = false
				local MouseIconEnabled

				RunService:BindToRenderStep("NX_FreeMouse", Enum.RenderPriority.Camera.Value + 1, function()
					local visible = t1.alive and t1.freeMouse ~= false

					visible = visible and u46 ~= nil and u46.Closed ~= true and u46.Destroyed ~= true
					visible = visible and not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)

					if visible ~= u132 then
						u132 = visible
						TextButton.Visible = visible

						if visible then
							MouseIconEnabled = UserInputService.MouseIconEnabled
						elseif MouseIconEnabled ~= nil then
							UserInputService.MouseIconEnabled = MouseIconEnabled
							MouseIconEnabled = nil
						end
					end

					if visible then
						UserInputService.MouseBehavior = Enum.MouseBehavior.Default
						UserInputService.MouseIconEnabled = true
					end
				end)
				t1.cursorBound = true
			end)

			return setmetatable({}, t12)
		end

		local function connect(p82, p83)
			local connection = p82:Connect(p83)

			t1.connections[#t1.connections + 1] = connection

			return connection
		end

		t1.connect = connect

		local t14 = {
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

		t6.Finish = function()
			local Settings = t1.tabs.Settings

			local function v139(p84, p85)
				t6:Notify({
					Title = p84,
					Description = p85,
					Duration = 3,
					Force = true
				})
			end

			local t15 = {
				start = os.clock(),
				fps = 0,
				frames = 0,
				fpsAt = 0,
				cache = {},
				PREMIUM_URL = "www.neoxsoftworks.eu/getneox",
				DISCORD = "https://neoxsoftworks.eu/discord",
				genv = function(p86)
					local ok3, result3 = pcall(function()
						return _G_[p86]
					end)
					local v143 = ok3 and result3 or nil

					return v143
				end,
				dur = function(p87)
					local v144 = math.max(0, math.floor(p87))

					if v144 < 60 then
						return v144 .. "s"
					end

					if v144 < 3600 then
						return string.format("%dm %ds", v144 // 60, v144 % 60)
					end

					if v144 < 86400 then
						return string.format("%dh %dm", v144 // 3600, v144 % 3600 // 60)
					end

					return string.format("%dd %dh", v144 // 86400, v144 % 86400 // 3600)
				end
			}

			t15.isPremium = function()
				local neoxKeyType = t15.genv("NEOX_KEY_TYPE")

				return neoxKeyType == "lifetime" or neoxKeyType == "1month"
			end
			t15.keyType = function()
				local neoxKeyType = t15.genv("NEOX_KEY_TYPE")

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
			t15.timeLeft = function()
				if t15.genv("NEOX_KEY_IS_LIFETIME") then
					return "Never"
				end

				local neoxKeyExpiry = t15.genv("NEOX_KEY_EXPIRY")

				if type(neoxKeyExpiry) ~= "number" then
					return "Unknown"
				end

				local v148 = math.floor(neoxKeyExpiry - os.time())

				if v148 <= 0 then
					return "Expired"
				end

				return t15.dur(v148)
			end
			t15.expiresOn = function()
				if t15.genv("NEOX_KEY_IS_LIFETIME") then
					return "Never"
				end

				local neoxKeyExpiry = t15.genv("NEOX_KEY_EXPIRY")

				if type(neoxKeyExpiry) == "number" then
					return os.date("%Y-%m-%d %H:%M", neoxKeyExpiry)
				end

				return "Unknown"
			end
			t15.field = function(p88, p89, p90)
				return string.format("<font color=\"rgb(%d,%d,%d)\">%s:</font> %s", math.floor(p90.R * 255), math.floor(p90.G * 255), math.floor(p90.B * 255), p88, tostring(p89))
			end
			t15.copy = function(p91, p92, p93)
				local setclipboard_ = setclipboard or toclipboard

				if type(setclipboard_) == "function" and pcall(setclipboard_, p91) then
					v139("Copied", p92)
				else
					v139("NEOX HUB", p93 or p91)
				end
			end
			t15.put = function(p94, p95, p96)
				if p94 then
					if t15.cache[p95] ~= p96 then
						t15.cache[p95] = p96
						pcall(function()
							p94:SetDesc(p96)
						end)
					end
				end
			end
			t15.executor = "Unknown"
			pcall(function()
				if type(identifyexecutor) == "function" then
					local v151, v152 = identifyexecutor()

					if type(v151) == "string" and v151 ~= "" then
						t15.executor = type(v152) == "string" and v152 ~= "" and v151 .. " " .. v152 or v151
					end
				end
			end)

			local Home = t1.section("Home", "Membership")

			if t15.isPremium() then
				Home:Paragraph({
					Title = "NEOX HUB | PREMIUM ACTIVE",
					Desc = "Thank you for supporting NEOX HUB!\nNo ads, no key resets. Enjoy the match.",
					Image = t1.LOGO,
					ImageSize = 60
				})
			else
				Home:Paragraph({
					Title = "NEOX HUB | GO PREMIUM",
					Desc = "You are on the free 10 hour key.\n\n" .. "With Premium you get:\n" .. "  - No ads, no new key every 10 hours\n" .. "  - Play all night without your key running out\n" .. "  - Monthly or Lifetime (never expires)\n" .. "  - You support new features and fixes\n\n" .. "Get it at: " .. t15.PREMIUM_URL,
					Image = t1.LOGO,
					ImageSize = 60
				})
				Home:Button({
					Title = "Copy Premium Link",
					Callback = function()
						t15.copy("https://" .. t15.PREMIUM_URL, "Premium link copied! Paste it in your browser.", "Go to " .. t15.PREMIUM_URL)
					end
				})
			end

			local Home2 = t1.section("Home", "Account")

			connect(RunService.Heartbeat, function()
				t15.frames += 1

				local now = os.clock()

				if now - t15.fpsAt >= 1 then
					t15.fps = t15.frames
					t15.frames = 0
					t15.fpsAt = now
				end
			end)

			local function v156()
				local ok3, result3 = pcall(function()
					return GetRole and GetRole()
				end)
				local v159 = ok3 and result3 or nil

				return v159
			end

			t15.sessionDesc = function()
				local field = t15.field
				local color3 = Color3.fromRGB(100, 230, 160)
				local color32 = Color3.fromRGB(120, 180, 255)
				local color33 = Color3.fromRGB(160, 165, 180)
				local color34 = Color3.fromRGB(255, 175, 90)
				local v165 = tostring(game.JobId)

				if #v165 > 18 then
					v165 = string.sub(v165, 1, 18) .. "..."
				end

				local neoxKeyUsageCount = t15.genv("NEOX_KEY_USAGE_COUNT")
				local neoxKeyDiscord = t15.genv("NEOX_KEY_DISCORD")
				local neoxActiveHwid = t15.genv("NEOX_ACTIVE_HWID")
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
				local Executor = field("Executor", t15.executor, color3)
				local Game = field("Game", "Violence District [" .. tostring(game.PlaceId) .. "]", color32)
				local Server = field("Server", v165, color33)
				local Players2 = field("Players", #Players:GetPlayers() .. "/" .. tostring(Players.MaxPlayers), color33)
				local sessionTime = field("Session time", t15.dur(os.clock() - t15.start), color34)
				local keyType = field("Key Type", t15.keyType(), color32)
				local timeLeft = field("Time Left", t15.timeLeft(), color34)
				local expiresOn = field("Expires On", t15.expiresOn(), color33)
				local Usage = field("Usage", type(neoxKeyUsageCount) == "number" and tostring(neoxKeyUsageCount) or "-", color33)
				local Discord = field("Discord", type(neoxKeyDiscord) == "string" and neoxKeyDiscord ~= "" and neoxKeyDiscord or "Not Linked", color32)
				local v183 = field
				local s3 = "HWID"
				local v185 = type(neoxActiveHwid) == "string" and #neoxActiveHwid >= 4 and "****" .. string.sub(neoxActiveHwid, -4) or "Unknown"

				return User .. "\n" .. Executor .. "\n" .. Game .. "\n" .. Server .. "\n" .. Players2 .. "\n" .. sessionTime .. "\n" .. keyType .. "\n" .. timeLeft .. "\n" .. expiresOn .. "\n" .. Usage .. "\n" .. Discord .. "\n" .. v183(s3, v185, color33) .. "\n" .. field("Ping", s1, color3) .. "\n" .. field("FPS", tostring(t15.fps), color3) .. "\n" .. field("Account Age", s2, color33)
			end
			t15.session = Home2:Paragraph({
				Title = "Session",
				Desc = t15.sessionDesc()
			})

			local Home3 = t1.section("Home", "Live Status")

			t15.status = Home3:Paragraph({
				Title = "Active Features",
				Desc = "Loading..."
			})

			if t1.homeExtra then
				pcall(t1.homeExtra, Home3)
			end

			t1.section("Home", "Community"):Button({
				Title = "Copy Discord Invite",
				Callback = function()
					t15.copy(t15.DISCORD, "Discord invite has been copied to your clipboard.", "neoxsoftworks.eu/discord")
				end
			})
			task.spawn(function()
				while t1.alive do
					task.wait(1)

					if not t1.alive then
						break
					end

					pcall(function()
						t15.put(t15.session, "session", t15.sessionDesc())
					end)
					pcall(function()
						local t16 = {}

						for _, v in ipairs(t1.order) do
							local v190 = t1.Registry[v]

							if v190.kind == "Toggle" and v190.obj.Value == true and v190.default ~= true then
								t16[#t16 + 1] = v190.obj.title or v
							end
						end

						local v191 = "Role: " .. tostring(v156() or "Lobby") .. "\nFeatures on: " .. #t16

						for i = 1, math.min(#t16, 14) do
							v191 ..= "\n  - " .. t16[i]
						end

						if #t16 > 14 then
							v191 ..= "\n  + " .. #t16 - 14 .. " more"
						end

						t15.put(t15.status, "status", v191)
					end)
				end
			end)
			task.spawn(function()
				if t15.isPremium() then
					return
				end

				task.wait(20)

				local t17 = {}
				local now = os.clock()

				local function v195(p97, p98, p99)
					if t17[p97] then
						return
					end

					t17[p97] = true
					v139(p98, p99 .. "\nCopy the link in Home > Copy Premium Link.")
				end

				while t1.alive do
					local neoxKeyExpiry = t15.genv("NEOX_KEY_EXPIRY")
					local v197 = type(neoxKeyExpiry) == "number" and math.floor(neoxKeyExpiry - os.time()) or nil

					if v197 and v197 > 0 then
						if v197 <= 900 then
							v195("15m", "Key Expiring Soon", "Your free key ends in about " .. math.max(1, math.floor(v197 / 60)) .. " minutes. Premium never stops your session.")
						elseif v197 <= 3600 then
							v195("60m", "Key Ends In 1 Hour", "Your free key has about 1 hour left. With Premium you never need a new key.")
						end
					end

					if os.clock() - now >= 1800 then
						v195("play", "Nice Session!", "You've been playing for 30+ minutes. Premium keeps it going all night with no key resets.")
					end

					task.wait(30)
				end
			end)

			local obj = setmetatable({
				tab = Settings,
				source = "NEOX/Settings"
			}, t8)

			obj.tab = t1.section("Settings", "Appearance")

			local t18 = {}

			pcall(function()
				local t19 = {}

				for k, v in pairs(v21:GetThemes()) do
					local Name = type(k) == "string" and k or type(v) == "string" and v or type(v) == "table" and v.Name or nil

					if not (type(Name) ~= "string" or t19[Name]) then
						t19[Name] = true
						table.insert(t18, Name)
					end
				end
			end)
			table.sort(t18)

			local v204 = table.find(t18, "NEOX")

			if v204 then
				table.remove(t18, v204)
			end

			table.insert(t18, 1, "NEOX")
			obj:AddDropdown("Theme", t18, false, function(p100)
				pcall(function()
					v21:SetTheme(p100)
				end)
			end, {
				Flag = "NX_Theme"
			})
			obj:AddToggle("See-Through Window", false, function(p101)
				pcall(function()
					u46:ToggleTransparency(p101)
				end)
			end, {
				Flag = "NX_SeeThrough"
			})
			obj:AddSlider("Window Scale", 0.7, 1.3, 1, function(p102)
				pcall(function()
					u46:SetUIScale(p102)
				end)
			end, {
				Increment = 0.05,
				Flag = "NX_MenuScale"
			})
			obj.tab = t1.section("Settings", "Menu")
			obj:AddDropdown("Menu Key", {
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
			}, false, function(p103)
				local v205 = Enum.KeyCode[tostring(p103)]

				if v205 then
					t1.menuKey = v205
					pcall(function()
						u46:SetToggleKey(v205)
					end)
				end
			end, {
				Flag = "NX_MenuKey"
			})
			obj:AddToggle("Pop-up Alerts", true, function(p104)
				t1.alerts = p104
			end, {
				Flag = "NX_Alerts"
			})
			obj:AddToggle("Free Mouse While Menu Open", true, function(p105)
				t1.freeMouse = p105
			end, {
				Flag = "NX_FreeMouse"
			})
			t1.panic = function()
				if not t1.alive then
					return
				end

				local n4 = 0

				for _, v in ipairs(t1.order) do
					local v209 = t1.Registry[v]

					if v209.kind == "Toggle" and v209.obj.Value == true and v209.default ~= true and pcall(function()
						v209.obj:SetValue(false)
					end) then
						n4 += 1
					end
				end

				for _, panicHook in ipairs(t1.panicHooks) do
					pcall(panicHook)
				end

				v139("Panic", n4 > 0 and "Turned off " .. n4 .. " features." or "Nothing was on.")
			end
			obj.tab = t1.section("Settings", "Panic")
			obj:AddButton("Panic: Turn Everything Off", function()
				t1.panic()
			end)

			local v212 = obj:AddDropdown("Panic Key", table.clone(t14), false, function(p106)
				t1.panicKey = p106 and p106 ~= "None" and p106 or nil
			end, {
				Flag = "NX_PanicKey"
			})

			v212.building = true
			pcall(function()
				v212.element:Select("P")
			end)
			v212.building = false
			v212.Value = "P"
			t1.Registry[v212.key].default = "P"
			t1.panicKey = "P"
			connect(UserInputService.InputBegan, function(p107, p108)
				if not p108 and t1.alive then
					if p107.UserInputType == Enum.UserInputType.Keyboard then
						if t1.panicKey then
							if p107.KeyCode.Name == t1.panicKey then
								t1.panic()
							end
						else
							return
						end

						return
					end
				end
			end)

			if #t1.pickers > 0 then
				obj.tab = t1.section("Settings", "Keybinds")

				for _, picker in ipairs(t1.pickers) do
					local v215 = table.clone(t14)
					local default = type(picker.default) == "string" and picker.default ~= "" and picker.default or "None"

					if not table.find(v215, default) then
						table.insert(v215, 2, default)
					end

					picker.bound = default ~= "None" and default or nil

					local v217 = obj:AddDropdown(picker.text, v215, false, function(p109)
						picker.bound = p109 and p109 ~= "None" and p109 or nil
					end, {
						Flag = picker.key
					})

					if default ~= "None" then
						v217.building = true
						pcall(function()
							v217.element:Select(default)
						end)
						v217.building = false
						v217.Value = default
						t1.Registry[v217.key].default = default
					end
				end

				connect(UserInputService.InputBegan, function(p110, p111)
					if not p111 and t1.alive then
						if p110.UserInputType == Enum.UserInputType.Keyboard then
							local Name = p110.KeyCode.Name

							for _, picker in ipairs(t1.pickers) do
								if picker.bound == Name then
									local toggle = picker.toggle
									local value = not toggle.Value

									if picker.callback then
										pcall(picker.callback, value)

										if toggle.Value ~= value then
											toggle.building = true
											pcall(function()
												toggle.element:Set(value)
											end)
											toggle.building = false
											toggle.Value = value
										end
									else
										toggle:SetValue(value)
									end
								end
							end

							return
						end
					end
				end)
			end

			local Settings2 = t1.section("Settings", "About")

			obj.tab = Settings2
			Settings2:Paragraph({
				Title = t1.TITLE,
				Desc = "Toggle the window with the key selected above (default: Q).",
				Image = t1.LOGO,
				ImageSize = 40
			})
			Settings2:Button({
				Title = "Unload NEOX HUB",
				Callback = function()
					t1.unload()
				end
			})

			local t20 = {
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

			t20.canFiles = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
			t20.ensureFolders = function()
				if type(makefolder) ~= "function" then
					return false
				end

				for _, v in ipairs({
					"NEOX HUB",
					t1.DIR,
					t20.PROFILES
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
			t20.clean = function(p112)
				return (string.gsub(string.gsub(string.gsub(tostring(p112 or ""), "[^%w%-_ ]", ""), "^%s+", ""), "%s+$", ""))
			end
			t20.path = function(p113)
				return t20.PROFILES .. "/" .. p113 .. ".json"
			end
			t20.list = function()
				local t21 = {}

				if type(listfiles) ~= "function" then
					return t21
				end

				local ok3, result3 = pcall(listfiles, t20.PROFILES)

				if not ok3 or type(result3) ~= "table" then
					return t21
				end

				for _, v in ipairs(result3) do
					local v232 = string.match(tostring(v), "([^/\\]+)%.json$")

					if v232 then
						table.insert(t21, v232)
					end
				end

				table.sort(t21)

				return t21
			end

			local function v233(p114)
				local Value = p114.obj.Value

				if p114.kind ~= "Color" then
					local kind = type(Value)

					if kind ~= "boolean" and kind ~= "number" and kind ~= "string" then
						return nil
					end

					return Value
				end

				local ok3, result3 = pcall(function()
					return Value:ToHex()
				end)
				local v238 = ok3 and result3 or nil

				return v238
			end

			t20.payload = function()
				local t22 = {}

				for _, v in ipairs(t1.order) do
					local v242 = t1.Registry[v]
					local v243 = v233(v242)

					if v243 ~= nil then
						t22[v] = {
							kind = v242.kind,
							value = v243
						}
					end
				end

				return t22
			end

			local t23 = {
				Input = 1,
				Dropdown = 2,
				Slider = 3,
				Color = 4,
				Toggle = 5
			}

			t20.apply = function(p115)
				if type(p115) ~= "table" then
					return 0
				end

				local t24 = {}

				for k, v in pairs(p115) do
					local v248 = t1.Registry[k]

					if v248 and type(v) == "table" and v.value ~= nil then
						table.insert(t24, {
							entry = v248,
							value = v.value
						})
					end
				end

				table.sort(t24, function(p116, p117)
					local v249 = t23[p116.entry.kind] or 6
					local v250 = t23[p117.entry.kind] or 6

					if v249 == v250 then
						return p116.entry.order < p117.entry.order
					end

					return v249 < v250
				end)

				local n5 = 0

				for _, v in ipairs(t24) do
					if v.entry.obj.Value == v.value and v.entry.kind ~= "Color" then
						n5 += 1
					elseif pcall(function()
							v.entry.obj:SetValue(v.value)
						end) then
						n5 += 1
					end
				end

				return n5
			end
			t20.encode = function(p118)
				local ok3, result3 = pcall(function()
					return HttpService:JSONEncode(p118)
				end)
				local v256 = ok3 and result3 or nil

				return v256
			end
			t20.decode = function(p119)
				local ok3, result3 = pcall(function()
					return HttpService:JSONDecode(p119)
				end)
				local v259 = ok3 and result3 or nil

				return v259
			end
			t20.ago = function(p120)
				if not p120 then
					return "never"
				end

				local v260 = math.max(0, math.floor(os.clock() - p120))

				if v260 < 60 then
					return v260 .. "s ago"
				end

				if v260 < 3600 then
					return math.floor(v260 / 60) .. "m ago"
				end

				return math.floor(v260 / 3600) .. "h ago"
			end
			t20.autoName = function()
				if not t20.canFiles then
					return nil
				end

				local ok3, result3 = pcall(isfile, t20.AUTOLOAD)

				if not ok3 or not result3 then
					return nil
				end

				local ok4, result4 = pcall(readfile, t20.AUTOLOAD)
				local v265 = ok4 and t20.clean(result4)
				local v266 = v265 or ""

				return v266 ~= "" and v266 or nil
			end
			t20.status = function()
				if not t20.statusRef then
					return
				end

				local v268 = "Current: " .. (t20.current or "none loaded")
				local v269 = "Last saved: " .. t20.ago(t20.savedAt)
				local autoLoad = t20.autoName() or "off"
				local t25 = {
					v268,
					v269,
					"Auto load: " .. autoLoad
				}

				if not t20.canFiles then
					t25 = {
						"Your executor cannot save files.",
						"Use Export / Import with the clipboard instead."
					}
				end

				pcall(function()
					t20.statusRef:SetDesc(table.concat(t25, "\n"))
				end)
			end
			t20.refresh = function(p121)
				if not t20.drop then
					return
				end

				local v271 = t20.list()

				pcall(function()
					t20.drop:Refresh(v271)
				end)

				if p121 and table.find(v271, p121) then
					t20.selected = p121
					pcall(function()
						t20.drop:Select(p121)
					end)
				end
			end
			t20.save = function(p122, p123)
				local v272 = t20.clean(p122)

				if v272 == "" then
					v139("Config", "Type a config name first.")

					return false
				end

				local v273 = t20.encode(t20.payload())

				if t20.canFiles and v273 then
					if t20.ensureFolders() and pcall(writefile, t20.path(v272), v273) then
						local now = os.clock()

						t20.current = v272
						t20.savedAt = now
						t20.savedText = v273

						if not p123 then
							v139("Config Saved", "Saved as \"" .. v272 .. "\".")
						end

						t20.refresh(v272)
						t20.status()

						return true
					end
				end

				v139("Save Failed", t20.canFiles and "Could not write the config file." or "Your executor does not support saving files.")

				return false
			end
			t20.load = function(p124, p125)
				local v275 = t20.clean(p124)
				local ok3, result3 = pcall(readfile, t20.path(v275))
				local v278 = ok3 and t20.decode(result3) or nil

				if type(v278) ~= "table" then
					if not p125 then
						v139("Load Failed", "Could not read \"" .. v275 .. "\".")
					end

					return false
				end

				local v279 = t20.apply(v278)

				t20.current = v275
				t20.savedText = t20.encode(t20.payload())

				if not p125 then
					v139("Config Loaded", "\"" .. v275 .. "\": applied " .. v279 .. " settings.")
				end

				t20.status()

				return true, v279
			end

			local function v280()
				if t20.selected then
					return true
				end

				v139("Config", "Pick a config in Select Config first.")

				return false
			end

			t20.statusRef = t1.section("Config", "Status"):Paragraph({
				Title = "Profile Status",
				Desc = ""
			})

			local Config = t1.section("Config", "My Configs")

			t20.drop = Config:Dropdown({
				Title = "Select Config",
				Values = t20.list(),
				Value = nil,
				Callback = function(p126)
					local v282

					if type(p126) == "table" then
						v282 = p126[1] or p126
					else
						v282 = p126
					end

					local v283 = v282
					local v284

					if v283 then
						v284 = t20.clean(v283) or nil
					else
						v284 = nil
						t20.selected = v284

						return
					end

					t20.selected = v284
				end
			})
			Config:Input({
				Title = "Config Name",
				Value = "",
				Placeholder = "e.g. Killer Main",
				Callback = function(p127)
					t20.typed = tostring(p127 or "")
				end
			})
			Config:Button({
				Title = "Save As New / Update",
				Callback = function()
					local selected = t20.clean(t20.typed)

					if selected == "" then
						selected = t20.selected or ""
					end

					t20.save(selected)
				end
			})
			Config:Button({
				Title = "Load Selected",
				Callback = function()
					if v280() then
						t20.load(t20.selected)
					end
				end
			})
			Config:Button({
				Title = "Overwrite Selected",
				Callback = function()
					if v280() then
						t20.save(t20.selected)
					end
				end
			})
			Config:Button({
				Title = "Rename Selected",
				Callback = function()
					if not v280() then
						return
					end

					local selected = t20.selected
					local v287 = t20.clean(t20.typed)

					if v287 == "" or v287 == selected then
						v139("Config", "Type the new name in Config Name first.")

						return
					end

					local ok3, result3 = pcall(readfile, t20.path(selected))

					if ok3 and type(result3) == "string" then
						if pcall(writefile, t20.path(v287), result3) then
							if type(delfile) == "function" then
								pcall(delfile, t20.path(selected))
							end

							if t20.autoName() == selected then
								pcall(writefile, t20.AUTOLOAD, v287)
							end

							if t20.current == selected then
								t20.current = v287
							end

							v139("Config", "Renamed to \"" .. v287 .. "\".")
							t20.refresh(v287)
							t20.status()

							return
						end
					end

					v139("Rename Failed", "Could not rename that config.")
				end
			})
			Config:Button({
				Title = "Delete Selected",
				Callback = function()
					if not v280() then
						return
					end

					local selected = t20.selected
					local ok3, result3 = pcall(isfile, t20.path(selected))

					if not t20.canFiles or type(delfile) ~= "function" or not ok3 or not result3 then
						v139("Delete Failed", "Could not delete that config.")

						return
					end

					pcall(delfile, t20.path(selected))

					if t20.autoName() == selected then
						pcall(delfile, t20.AUTOLOAD)
					end

					if t20.current == selected then
						t20.current = nil
					end

					v139("Config", "Deleted \"" .. selected .. "\".")
					t20.selected = nil
					t20.refresh()
					t20.status()
				end
			})

			local Config2 = t1.section("Config", "Automatic")

			Config2:Toggle({
				Title = "Auto Load Selected Config On Start",
				Value = t20.autoName() ~= nil,
				Callback = function(p128)
					if t20.building then
						return
					end

					if p128 and t20.autoName() and not t20.selected and not t20.current then
						return
					end

					if p128 then
						local selected = t20.selected or t20.current

						if not selected then
							v139("Config", "Pick or save a config first, then turn this on.")

							return
						end

						t20.ensureFolders()
						pcall(writefile, t20.AUTOLOAD, selected)
						v139("Config", "\"" .. selected .. "\" will load when the script starts.")
					elseif t20.canFiles and type(delfile) == "function" then
						pcall(delfile, t20.AUTOLOAD)
					end

					t20.status()
				end
			})
			Config2:Toggle({
				Title = "Auto Save Current Config",
				Value = false,
				Callback = function(p129)
					if t20.building then
						return
					end

					t20.autoSave = p129 == true

					if t20.autoSave and not t20.current then
						v139("Config", "Load or save a config first; auto save keeps that one up to date.")
					end
				end
			})

			local Config3 = t1.section("Config", "Clipboard")

			Config3:Button({
				Title = "Export Settings To Clipboard",
				Callback = function()
					local v296 = t20.encode(t20.payload())
					local setclipboard_ = setclipboard or toclipboard

					if v296 then
						if type(setclipboard_) == "function" and pcall(setclipboard_, v296) then
							v139("Exported", "Settings copied to clipboard.")

							return
						end
					end

					v139("Export Failed", "Your executor does not support the clipboard.")
				end
			})
			Config3:Input({
				Title = "Paste Settings",
				Value = "",
				Placeholder = "Paste exported settings here",
				Callback = function(p130)
					t20.importText = tostring(p130 or "")
				end
			})
			Config3:Button({
				Title = "Import Pasted Settings",
				Callback = function()
					local importText = t20.importText
					local v299 = string.match(tostring(importText or ""), "^%s*(.-)%s*$")

					if v299 == "" then
						v139("Import Failed", "Paste exported settings into the box first.")

						return
					end

					local v300 = t20.decode(v299)

					if type(v300) ~= "table" then
						v139("Import Failed", "That is not valid exported settings.")

						return
					end

					local v301 = t20.apply(v300)

					if v301 ~= 0 then
						v139("Imported", "Applied " .. v301 .. " settings. Save them as a config to keep them.")

						return
					end

					v139("Import Failed", "Nothing in there matched this script.")
				end
			})
			t1.section("Config", "Reset"):Button({
				Title = "Reset All Settings To Default",
				Callback = function()
					if os.clock() - t20.resetArmed > 4 then
						t20.resetArmed = os.clock()
						v139("Reset", "Tap again within 4 seconds to reset every setting to default.")

						return
					end

					t20.resetArmed = 0

					local t26 = {}

					for _, v in ipairs(t1.order) do
						local v305 = t1.Registry[v]

						if v305.default ~= nil then
							local default = v305.default

							if v305.kind == "Color" then
								local ok3, result3 = pcall(function()
									return default:ToHex()
								end)

								default = ok3 and result3 or nil
							end

							if default ~= nil then
								t26[v] = {
									kind = v305.kind,
									value = default
								}
							end
						end
					end

					local v309 = t20.apply(t26)

					t20.current = nil
					t20.status()
					v139("Reset", "Reset " .. v309 .. " settings to default.")
				end
			})
			t20.building = false
			t20.status()
			task.spawn(function()
				local exitTo

				while t1.alive do
					task.wait(60)

					if not t1.alive then
						exitTo = 1

						break
					end

					if t20.autoSave and t20.current and t20.canFiles then
						exitTo = 2

						break
					end

					t20.status()
				end

				if exitTo ~= 1 and exitTo == 2 then
					local exitTo2

					repeat
						local v312 = t20.encode(t20.payload())

						if v312 and v312 ~= t20.savedText then
							t20.save(t20.current, true)
						end

						exitTo2 = nil

						while true do
							t20.status()

							if t1.alive then
								task.wait(60)

								if not t1.alive then
									break
								end

								if t20.autoSave and t20.current and t20.canFiles then
									exitTo2 = 1

									break
								end

								continue
							end

							break
						end
					until exitTo2 ~= 1
				end
			end)
			pcall(function()
				u46:SelectTab(1)
			end)
			v139(t1.TITLE, "Loaded Successfully! Press Q to hide the menu and look around, or hold right-click to turn the camera with the menu open.")
			task.delay(1, function()
				if not t1.alive then
					return
				end

				local v313 = t20.autoName()

				if not v313 then
					return
				end

				local v314, v315 = t20.load(v313, true)

				if v314 then
					t20.refresh(v313)
					v139("Config Auto-Loaded", "\"" .. v313 .. "\": applied " .. tostring(v315) .. " settings.")
				end
			end)
		end

		local function unload()
			if not t1.alive then
				return
			end

			for _, v in ipairs(t1.order) do
				local v319 = t1.Registry[v]

				if v319.kind == "Toggle" and v319.obj.Value == true and v319.default ~= true then
					pcall(function()
						v319.obj:SetValue(false)
					end)
				end
			end

			for _, unloadHook in ipairs(t1.unloadHooks) do
				pcall(unloadHook)
			end

			t1.alive = false

			if type(t1.State) == "table" then
				t1.State.ScriptAlive = false
			end

			for _, connection in ipairs(t1.connections) do
				pcall(function()
					connection:Disconnect()
				end)
			end

			if t1.cursorBound then
				pcall(function()
					RunService:UnbindFromRenderStep("NX_FreeMouse")
				end)
			end

			if t1.cursorGui then
				pcall(function()
					t1.cursorGui:Destroy()
				end)
			end

			table.clear(t1.connections)

			if not t1.windowGone then
				t1.windowGone = true
				pcall(function()
					u46:Destroy()
				end)
			end

			if _G_.NEOX_VD_Unload == t1.unload then
				_G_.NEOX_VD_Unload = nil
			end
		end

		t1.unload = unload
		_G_.NEOX_VD_Unload = t1.unload

		return t6
	end
}

spilled.v323 = spilled.v4()

local Connections_, v325, v326
local Frame

do
	local GuiService, v329, u330

	do
		do
			do
				do
					do
						do
							spilled.v331 = spilled.v323:CreateWindow({})

							local function v332()
								local NX = spilled.v323.NX
								local Players = game:GetService("Players")
								local RunService = game:GetService("RunService")
								local CollectionService = game:GetService("CollectionService")
								local ReplicatedStorage = game:GetService("ReplicatedStorage")
								local UserInputService = game:GetService("UserInputService")
								local Lighting = game:GetService("Lighting")
								local TeleportService = game:GetService("TeleportService")
								local Workspace = game:GetService("Workspace")
								local VirtualInputManager

								pcall(function()
									VirtualInputManager = game:GetService("VirtualInputManager")
								end)

								local LocalPlayer = Players.LocalPlayer
								local CurrentCamera = Workspace.CurrentCamera

								local function v344()
									if LocalPlayer:GetAttribute("platform") == "Mobile" then
										return true
									end

									if LocalPlayer:GetAttribute("platform") == "PC" or LocalPlayer:GetAttribute("platform") == "Console" then
										return false
									end

									return UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
								end

								local u345 = v344()
								local t27 = {
									AutoRepair = false,
									RepairRadius = 60,
									RepairTeleport = true,
									RepairPreferProgress = true,
									RepairResume = true,
									AutoSafe = true,
									SafeDistance = 40,
									SafeFlee = true,
									AutoSkillCheck = false,
									SkillCheckOffset = 2,
									SkillCheckMode = "Great",
									SkillCheckMethod = "Input",
									AutoHealSelf = false,
									AutoHealTeam = false,
									HealTeleport = true,
									HealRadius = 40,
									AutoUnhook = false,
									UnhookTeleport = true,
									UnhookRadius = 150,
									AutoSelfUnhook = false,
									SelfUnhookInterval = 1.5,
									AutoLever = false,
									LeverTeleport = true,
									AutoEscape = false,
									AutoVault = false,
									AutoPalletDrop = false,
									AutoPalletSlide = false,
									DangerDistance = 22,
									LoopRadius = 26,
									AutoBandage = false,
									AutoAdrenaline = false,
									AutoGun = false,
									GunRange = 90,
									AutoShield = false,
									AutoHolyWater = false,
									AutoTracker = false,
									AfkFarm = false,
									HideSkillCheck = false,
									KillerAutoAttack = false,
									KillerAttackRange = 12,
									KillerHoldTime = 0.2,
									KillerFaceOnly = true,
									KillerAutoFace = false,
									KillerFaceSmooth = 0.35,
									KillerAutoCarry = false,
									KillerAutoHook = false,
									KillerAutoBreakPallet = false,
									KillerAutoBreakGen = false,
									KillerAutoVault = false,
									KillerActionRadius = 45,
									KillerChase = false,
									KillerChaseDistance = 6,
									KillerChaseHeight = 0,
									KillerAutoPower = false,
									KillerPowerInterval = 6,
									KillerAutoSecondary = false,
									KillerFastStun = false,
									KillerKillAura = false,
									EspExit = false,
									EspEscape = false,
									EspItem = false,
									RevealInvisible = false,
									EspHighlight = false,
									EspTracer = false,
									EspDistance = true,
									EspMaxDistance = 1200,
									EspRate = 5,
									EspTextSize = u345 and 13 or 14
								}

								t27.ColorExit = Color3.fromRGB(255, 140, 60)
								t27.ColorEscape = Color3.fromRGB(120, 255, 255)
								t27.ColorItem = Color3.fromRGB(255, 255, 255)
								t27.JumpPower = 0
								t27.InfiniteJump = false
								t27.NoClip = false
								t27.FreeCam = false
								t27.FreeCamSpeed = 2
								t27.NoAtmosphere = false
								t27.NoBlind = false
								t27.NoShake = false
								t27.AntiAfk = false
								t27.KillerWarning = false
								t27.WarningDistance = 30
								t27.FpsCap = 0

								local t28 = {}
								local t29 = {}
								local u349 = false
								local v350

								local function v351(p131)
									table.insert(t28, p131)

									return p131
								end

								local v352

								do
									local n6 = 0

									v352 = function(p132, p133)
										local thread = task.spawn(function()
											while not u349 and NX.alive do
												local ok, result = pcall(p133)

												if not ok and result then
													if os.clock() - n6 > 5 then
														n6 = os.clock()
														warn("[NEOX HUB] " .. tostring(result))
													end
												end

												local v357 = type(p132) == "function" and p132() or p132
												local wait = task.wait

												wait(math.max(v357 or 0, 0))
											end
										end)

										table.insert(t29, thread)

										return thread
									end
								end

								local function v359(p134, p135, p136)
									spilled.v323:Notify({
										Title = p134,
										Description = p135,
										Duration = p136 or 4
									})
								end
								local function v360()
									return LocalPlayer.Character
								end
								local function v361()
									local Character = LocalPlayer.Character

									return Character and Character:FindFirstChild("HumanoidRootPart")
								end
								local function v363()
									local Character = LocalPlayer.Character

									return Character and Character:FindFirstChildOfClass("Humanoid")
								end
								local function v365()
									local Character = LocalPlayer.Character

									return Character and Character:FindFirstChild("CheckInterractable")
								end
								local function v367()
									return LocalPlayer.Team and LocalPlayer.Team.Name or "None"
								end
								local function v368()
									return v367() == "Survivors"
								end
								local function v369()
									return v367() == "Killer"
								end
								local function v370()
									local v371 = v363()

									return v371 and v371.Health > 0
								end

								local t30 = {}

								local function v373(p137)
									local v374 = t30[p137]

									if v374 then
										if v374.Parent and v374:IsDescendantOf(game) then
											return v374
										end

										t30[p137] = nil
									end

									local Remotes = ReplicatedStorage:FindFirstChild("Remotes")

									if not Remotes then
										return nil
									end

									for match in string.gmatch(p137, "[^/]+") do
										Remotes = Remotes:FindFirstChild(match)

										if not Remotes then
											return nil
										end
									end

									t30[p137] = Remotes

									return Remotes
								end
								local function v377(p138, ...)
									local v378 = v373(p138)

									if not v378 then
										return false
									end

									return (pcall(function(...)
										if v378:IsA("RemoteEvent") then
											v378:FireServer(...)
										elseif v378:IsA("BindableEvent") then
											v378:Fire(...)
										end
									end, ...))
								end
								local function v379()
									local v380 = v361()

									if not v380 then
										return true
									end

									local ok, result = pcall(function()
										return v380:HasTag("doing action")
									end)
									local v383 = ok and result or false

									return v383
								end
								local function v384()
									local v385 = v360()

									if not v385 then
										return true
									end

									if not v385:GetAttribute("IsHooked") then
										if not v385:GetAttribute("IsCarried") and not v385:GetAttribute("Knocked") then
											local RagdollTrigger = v385:FindFirstChild("RagdollTrigger")

											if RagdollTrigger and RagdollTrigger:IsA("ValueBase") and RagdollTrigger.Value == true then
												return true
											end

											return false
										end
									end

									return true
								end
								local function v387(p139)
									local ok, result = pcall(function()
										return CollectionService:GetTagged(p139)
									end)

									if ok then
										return result
									end

									return {}
								end
								local function v390(p140)
									if not p140 then
										return nil
									end

									if p140:IsA("BasePart") then
										return p140.Position
									end

									if p140:IsA("Model") then
										if p140.PrimaryPart then
											return p140.PrimaryPart.Position
										end

										local ok, result = pcall(function()
											return p140:GetPivot().Position
										end)

										if ok then
											return result
										end
									end

									return nil
								end
								local function v393(p141)
									local v394 = v361()
									local v395 = v390(p141)

									if v394 then
										if v395 then
											return (v395 - v394.Position).Magnitude
										end
									end

									return math.huge
								end
								local function v396(p142, p143, p144)
									local v397 = v361()

									if not v397 then
										return nil, math.huge
									end

									local v398
									local huge = p143 or math.huge
									local Character = LocalPlayer.Character

									for _, v in ipairs(v387(p142)) do
										if v:IsA("BasePart") then
											if v:IsDescendantOf(Workspace) then
												if Character and v:IsDescendantOf(Character) then
													continue
												end

												if (not v.Parent or not CollectionService:HasTag(v.Parent, "Blocked")) and (not p144 or p144(v)) then
													local Magnitude = (v.Position - v397.Position).Magnitude

													if Magnitude < huge then
														v398 = v
														huge = Magnitude
													end
												end
											end
										end
									end

									return v398, huge
								end
								local function v404()
									for _, v in ipairs(v387("Killer")) do
										if v:IsA("Model") and v:IsDescendantOf(Workspace) then
											return v
										end
									end

									for _, player in ipairs(Players:GetPlayers()) do
										if player.Team and player.Team.Name == "Killer" and player.Character then
											return player.Character
										end
									end

									return nil
								end
								local function v409(p145)
									local t31 = {}

									for _, player in ipairs(Players:GetPlayers()) do
										if (p145 or player ~= LocalPlayer) and player.Team and player.Team.Name == "Survivors" then
											local Character = player.Character

											if Character and Character:FindFirstChild("HumanoidRootPart") then
												table.insert(t31, Character)
											end
										end
									end

									return t31
								end
								local function v414()
									local v415 = v361()
									local v416 = v404()

									if v415 then
										if v416 then
											local HumanoidRootPart = v416:FindFirstChild("HumanoidRootPart")

											if HumanoidRootPart then
												return (HumanoidRootPart.Position - v415.Position).Magnitude
											end

											return math.huge
										end
									end

									return math.huge
								end
								local function v418(p146)
									local v419 = v361()

									if not v419 or not p146 then
										return false
									end

									pcall(function()
										v419.CFrame = p146
									end)

									return true
								end
								local function v420(p147, p148)
									return CFrame.lookAt(p147, Vector3.new(p148.X, p147.Y, p148.Z))
								end
								local function v421()
									local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

									if not PlayerGui then
										return nil
									end

									for _, v in ipairs({
										"Survivor-mob",
										"Slasher-mob"
									}) do
										local v425 = PlayerGui:FindFirstChild(v)
										local Controls = v425 and v425:FindFirstChild("Controls")
										local action = Controls and Controls:FindFirstChild("action")

										if action and action:IsA("GuiButton") then
											return action
										end
									end

									return nil
								end
								local function v428()
									local u429 = false

									pcall(function()
										local focusedTextBox = UserInputService:GetFocusedTextBox()

										if focusedTextBox then
											focusedTextBox:ReleaseFocus(false)
										end
									end)

									local v431 = v421()

									if v431 then
										if firesignal then
											pcall(function()
												firesignal(v431.MouseButton1Down)
												u429 = true
											end)
										end
									end

									if VirtualInputManager then
										task.spawn(function()
											pcall(function()
												VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
												task.wait(0.03)
												VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
											end)
										end)
										u429 = true
									end

									return u429
								end
								local function v432(p149)
									if not VirtualInputManager then
										return
									end

									task.spawn(function()
										pcall(function()
											local ViewportSize = CurrentCamera.ViewportSize
											local v434 = ViewportSize.X * 0.5
											local v435 = ViewportSize.Y * 0.5

											VirtualInputManager:SendMouseButtonEvent(v434, v435, 0, true, game, 1)
											task.wait(math.clamp(p149 or 0.15, 0.02, 0.6))
											VirtualInputManager:SendMouseButtonEvent(v434, v435, 0, false, game, 1)
										end)
									end)
								end
								local function v436(p150, p151)
									if not VirtualInputManager then
										return
									end

									task.spawn(function()
										local v437 = NX.Window ~= nil and NX.menuKey ~= nil

										v437 = v437 and p150 == NX.menuKey

										if v437 then
											pcall(function()
												NX.Window:SetToggleKey(nil)
											end)
										end

										pcall(function()
											VirtualInputManager:SendKeyEvent(true, p150, false, game)
											task.wait(p151 or 0.05)
											VirtualInputManager:SendKeyEvent(false, p150, false, game)
										end)

										if v437 then
											task.wait(0.05)

											if NX.alive then
												pcall(function()
													NX.Window:SetToggleKey(NX.menuKey)
												end)
											end
										end
									end)
								end
								local function v438(p152)
									if not VirtualInputManager then
										return
									end

									task.spawn(function()
										pcall(function()
											local ViewportSize = CurrentCamera.ViewportSize
											local v440 = ViewportSize.X * 0.5
											local v441 = ViewportSize.Y * 0.5

											VirtualInputManager:SendMouseButtonEvent(v440, v441, 1, true, game, 1)
											task.wait(p152 or 0.1)
											VirtualInputManager:SendMouseButtonEvent(v440, v441, 1, false, game, 1)
										end)
									end)
								end

								local t32
								local v443

								do
									local function v444()
										if t32 then
											return t32
										end

										local Items = ReplicatedStorage:FindFirstChild("Items")

										if not Items then
											return nil
										end

										t32 = {}

										for _, child in ipairs(Items:GetChildren()) do
											t32[child.Name] = true
										end

										return t32
									end

									v443 = function()
										local v448 = v360()

										if not v448 then
											return nil
										end

										local v449 = v444()

										if not v449 then
											return nil
										end

										for _, child in ipairs(v448:GetChildren()) do
											if (child:IsA("Tool") or child:IsA("Model")) and v449[child.Name] then
												return child
											end
										end

										return nil
									end
								end

								local function v452()
									if t27.AutoGun then
										if v368() and v370() then
											local v453 = v443()

											if not v453 or v453.Name ~= "Twist of Fate" then
												return
											end

											local v454 = v404()
											local HumanoidRootPart = v454

											HumanoidRootPart = HumanoidRootPart and v454:FindFirstChild("HumanoidRootPart")

											local v456 = v361()

											if not HumanoidRootPart or not v456 then
												return
											end

											if t27.GunRange < (HumanoidRootPart.Position - v456.Position).Magnitude then
												return
											end

											v377("Items/Twist of Fate/Fire", v453, (HumanoidRootPart.Position - CurrentCamera.CFrame.Position).Unit)

											return
										end
									end
								end
								local function v457()
									if t27.AutoShield then
										if v368() then
											if v414() > 18 then
												return
											end

											v377("Items/Riot Shield/Rush")

											return
										end
									end
								end

								local v458

								do
									v458 = function()
										if t27.AutoHolyWater then
											if v368() then
												local v459 = v404()
												local HumanoidRootPart = v459 and v459:FindFirstChild("HumanoidRootPart")

												if not HumanoidRootPart then
													return
												end

												if v414() > 40 then
													return
												end

												v377("Items/Holy Water/Throw", HumanoidRootPart.Position)

												return
											end
										end
									end
								end

								local t33 = {
									connection = nil,
									inputConnection = nil,
									position = nil,
									yaw = 0,
									pitch = 0,
									prevType = nil
								}

								local function v462()
									if t33.connection then
										pcall(function()
											t33.connection:Disconnect()
										end)
										t33.connection = nil
									end

									if t33.inputConnection then
										pcall(function()
											t33.inputConnection:Disconnect()
										end)
										t33.inputConnection = nil
									end

									pcall(function()
										CurrentCamera.CameraType = t33.prevType or Enum.CameraType.Custom

										if t33.prevSubject and t33.prevSubject.Parent then
											CurrentCamera.CameraSubject = t33.prevSubject
										else
											local v463 = v363()

											if v463 then
												CurrentCamera.CameraSubject = v463
											end
										end

										UserInputService.MouseBehavior = Enum.MouseBehavior.Default
									end)
									t33.prevType = nil
									t33.prevSubject = nil
									t33.position = nil
								end
								local function v464()
									v462()

									local CFrame_ = CurrentCamera.CFrame

									t33.prevType = CurrentCamera.CameraType
									t33.prevSubject = CurrentCamera.CameraSubject
									t33.position = CFrame_.Position

									local LookVector = CFrame_.LookVector

									t33.yaw = math.atan2(-LookVector.X, -LookVector.Z)
									t33.pitch = math.asin(math.clamp(LookVector.Y, -1, 1))
									CurrentCamera.CameraType = Enum.CameraType.Scriptable
									t33.inputConnection = v351(UserInputService.InputChanged:Connect(function(input, gameProcessed)
										if not t27.FreeCam then
											return
										end

										if gameProcessed then
											return
										end

										if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
											return
										end

										local Delta = input.Delta

										t33.yaw -= Delta.X * 0.005
										t33.pitch = math.clamp(t33.pitch - Delta.Y * 0.005, -1.45, 1.45)
									end))
									t33.connection = v351(RunService.RenderStepped:Connect(function(dt)
										if t27.FreeCam then
											if t33.position then
												if CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
													CurrentCamera.CameraType = Enum.CameraType.Scriptable
												end

												if not u345 and not v350() and UserInputService.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
													UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
												end

												local cFrame = CFrame.fromEulerAnglesYXZ(t33.pitch, t33.yaw, 0)
												local vector3 = Vector3.zero

												if u345 then
													local v470 = v363()
													local MoveDirection = v470 and v470.MoveDirection or Vector3.zero

													if MoveDirection.Magnitude > 0.05 then
														vector3 = cFrame.LookVector * -MoveDirection.Z + cFrame.RightVector * MoveDirection.X
													end
												else
													if UserInputService:IsKeyDown(Enum.KeyCode.W) then
														vector3 += cFrame.LookVector
													end

													if UserInputService:IsKeyDown(Enum.KeyCode.S) then
														vector3 -= cFrame.LookVector
													end

													if UserInputService:IsKeyDown(Enum.KeyCode.A) then
														vector3 -= cFrame.RightVector
													end

													if UserInputService:IsKeyDown(Enum.KeyCode.D) then
														vector3 += cFrame.RightVector
													end

													if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
														vector3 += Vector3.new(0, 1, 0)
													end

													if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
														vector3 -= Vector3.new(0, 1, 0)
													end
												end

												if vector3.Magnitude > 0 then
													vector3 = vector3.Unit
												end

												t33.position += vector3 * t27.FreeCamSpeed * dt * 20
												CurrentCamera.CFrame = CFrame.new(t33.position) * cFrame

												return
											end
										end
									end))
								end
								local function v472()
									if not t27.RevealInvisible then
										return
									end

									local v473 = v404()

									if not v473 then
										return
									end

									for _, descendant in ipairs(v473:GetDescendants()) do
										if descendant:IsA("BasePart") and descendant.Transparency > 0.4 and descendant.Name ~= "HumanoidRootPart" then
											pcall(function()
												descendant.LocalTransparencyModifier = 0
												descendant.Transparency = 0.25
											end)
										end
									end
								end

								local Folder = Instance.new("Folder")

								Folder.Name = "NX_Tags_" .. tostring(math.random(10000, 99999))
								pcall(function()
									local hui = gethui and gethui()

									Folder.Parent = hui or game:GetService("CoreGui")
								end)

								if not Folder.Parent then
									Folder.Parent = LocalPlayer:WaitForChild("PlayerGui")
								end

								local v478, v479

								do
									local ScreenGui = Instance.new("ScreenGui")

									ScreenGui.Name = "NX_Lines"
									ScreenGui.ResetOnSpawn = false
									ScreenGui.IgnoreGuiInset = true
									ScreenGui.DisplayOrder = 9
									ScreenGui.Parent = Folder

									local t34 = {}

									local function v482(p153)
										local v483 = t34[p153]

										if not v483 then
											return
										end

										if v483.highlight then
											pcall(function()
												v483.highlight:Destroy()
											end)
										end

										if v483.billboard then
											pcall(function()
												v483.billboard:Destroy()
											end)
										end

										if v483.tracer then
											pcall(function()
												v483.tracer:Destroy()
											end)
										end

										t34[p153] = nil
									end

									v478 = function()
										for k in pairs(t34) do
											v482(k)
										end
									end

									local function v485(p154, p155, p156, p157)
										local v486 = t34[p154]

										if not v486 then
											v486 = {
												instance = p154
											}
											t34[p154] = v486
										end

										v486.alive = true
										v486.color = p155

										if t27.EspHighlight then
											if not v486.highlight or not v486.highlight.Parent then
												local Highlight = Instance.new("Highlight")

												Highlight.FillTransparency = 0.72
												Highlight.OutlineTransparency = 0
												Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
												Highlight.Parent = Folder
												v486.highlight = Highlight
											end

											v486.highlight.Adornee = p154
											v486.highlight.FillColor = p155
											v486.highlight.OutlineColor = p155
											v486.highlight.Enabled = true
										elseif v486.highlight then
											v486.highlight.Enabled = false
										end

										if not v486.billboard or not v486.billboard.Parent then
											local BillboardGui = Instance.new("BillboardGui")

											BillboardGui.Name = "NX_Tag"
											BillboardGui.AlwaysOnTop = true
											BillboardGui.Size = UDim2.fromOffset(220, 40)
											BillboardGui.StudsOffset = Vector3.new(0, 2.6, 0)
											BillboardGui.MaxDistance = t27.EspMaxDistance
											BillboardGui.LightInfluence = 0
											BillboardGui.Parent = Folder

											local TextLabel = Instance.new("TextLabel")

											TextLabel.Name = "Text"
											TextLabel.BackgroundTransparency = 1
											TextLabel.Size = UDim2.fromScale(1, 1)
											TextLabel.Font = Enum.Font.GothamBold
											TextLabel.TextSize = t27.EspTextSize
											TextLabel.TextStrokeTransparency = 0.35
											TextLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
											TextLabel.RichText = false
											TextLabel.Parent = BillboardGui
											v486.billboard = BillboardGui
											v486.label = TextLabel
										end

										local PrimaryPart = p157 or p154

										if PrimaryPart:IsA("Model") then
											PrimaryPart = PrimaryPart.PrimaryPart or PrimaryPart:FindFirstChildWhichIsA("BasePart", true)
										end

										v486.billboard.Adornee = PrimaryPart
										v486.billboard.MaxDistance = t27.EspMaxDistance
										v486.label.TextSize = t27.EspTextSize
										v486.label.Text = p156
										v486.label.TextColor3 = p155

										if t27.EspTracer then
											if not v486.tracer or not v486.tracer.Parent then
												local Frame2 = Instance.new("Frame")

												Frame2.Name = "Tracer"
												Frame2.BorderSizePixel = 0
												Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
												Frame2.Size = UDim2.fromOffset(1, 1)
												Frame2.Parent = ScreenGui
												v486.tracer = Frame2
											end

											v486.tracer.BackgroundColor3 = p155
										elseif v486.tracer then
											v486.tracer.Visible = false
										end
									end
									local function v492(p158, p159, p160)
										if p160 and p160 ~= "" then
											p158 ..= p160
										end

										if t27.EspDistance and p159 then
											p158 ..= " " .. math.floor(p159) .. "m"
										end

										return p158
									end

									v479 = function()
										if not t27.EspExit and not t27.EspEscape and not t27.EspItem then
											if next(t34) then
												v478()
											end

											return
										end

										for _, v in pairs(t34) do
											v.alive = false
										end

										local v495 = v361()
										local Position = v495 and v495.Position or CurrentCamera and CurrentCamera.CFrame.Position

										if not Position then
											return
										end

										local function v497(p161, p162, p163, p164)
											local v498 = v390(p161)

											if not v498 then
												return
											end

											if t27.EspMaxDistance < (v498 - Position).Magnitude then
												return
											end

											v485(p161, p162, p163, p164)
										end

										if t27.EspExit then
											for _, v in ipairs(v387("Exit")) do
												if v:IsA("BasePart") then
													v497(v, t27.ColorExit, v492("Exit Lever", (v.Position - Position).Magnitude, ""), v)
												end
											end

											for _, v in ipairs(v387("ExitPoint")) do
												if v:IsA("BasePart") then
													v497(v, t27.ColorExit, v492("Lever Ready", (v.Position - Position).Magnitude, ""), v)
												end
											end
										end

										if t27.EspEscape then
											for _, v in ipairs(v387("EscapePart")) do
												if v:IsA("BasePart") then
													v497(v, t27.ColorEscape, v492("ESCAPE", (v.Position - Position).Magnitude, ""), v)
												end
											end
										end

										if t27.EspItem then
											for _, v in ipairs(v387("Item")) do
												if v:IsDescendantOf(Workspace) then
													local v507 = v390(v)

													if v507 then
														v497(v, t27.ColorItem, v492(v.Name, (v507 - Position).Magnitude, ""), v)
													end
												end
											end
										end

										for k, v in pairs(t34) do
											if not v.alive or not k or not k.Parent then
												v482(k)
											end
										end
									end
								end

								local HideSkillCheck
								local t35 = {
									point = nil
								}
								local t36 = {
									target = nil
								}
								local t37 = {
									point = nil
								}
								local t38 = {
									candidates = {},
									nextBuild = 0,
									fired = false,
									lastRotation = nil,
									seen = 0,
									attempts = 0,
									lastInfo = "waiting",
									lastArgs = nil,
									lastKind = nil
								}
								local v515

								do
									v515 = function()
										if t35.point then
											v377("Generator/RepairEvent", t35.point, false)
											t35.point = nil
										end

										local v516 = v365()

										if v516 then
											v516:SetAttribute("isRepairing", false)
										end

										local v517 = v361()

										if v517 then
											v517.Anchored = false
										end

										local v518 = v363()

										if v518 then
											v518.AutoRotate = true
										end
									end
								end

								local function v519(p165)
									task.wait(p165 or 0.35)

									return not u349 and NX.alive
								end

								local u520, v521

								do
									local function v522(p166)
										local v523 = v361()
										local v524 = v363()
										local v525 = v365()

										if not v523 or not v524 then
											return
										end

										local Parent = p166.Parent
										local GeneratorBody = Parent

										GeneratorBody = GeneratorBody and (Parent:FindFirstChild("GeneratorBody") or Parent.PrimaryPart)

										local v528 = v420(p166.Position, GeneratorBody and GeneratorBody.Position or p166.Position)

										if t27.RepairTeleport and (v523.Position - p166.Position).Magnitude > 2 then
											v523.CFrame = v528

											if not v519(0.35) then
												return
											end

											v523 = v361()
											v524 = v363()
											v525 = v365()

											if not v523 or not v524 then
												return
											end

											if not t27.AutoRepair or not v368() then
												return
											end
										end

										if v525 then
											v525:SetAttribute("isRepairing", true)
										end

										v524.AutoRotate = false
										v523.CFrame = v528
										v523.Anchored = true
										v377("Generator/RepairEvent", p166, true)
										t35.point = p166
									end
									local function v529(p167)
										return p167 and p167.Parent
									end
									local function v530(p168)
										local v531 = v529(p168)

										if v531 then
											return (v531:GetAttribute("RepairProgress") or 0) < 100
										end

										return false
									end
									local function v532()
										local v533 = v404()
										local HumanoidRootPart = v533 and v533:FindFirstChild("HumanoidRootPart")

										return HumanoidRootPart or nil
									end
									local function v535(p169)
										local v536 = v532()

										if v536 then
											if p169 then
												return (v536.Position - p169).Magnitude
											end
										end

										return math.huge
									end
									local function v537(p170)
										if not t27.AutoSafe then
											return true
										end

										if p170 then
											return v535(p170.Position) > t27.SafeDistance
										end

										return false
									end
									local function v538()
										local v539 = v361()

										if not v539 then
											return nil
										end

										local RepairRadius = t27.RepairTeleport and 1500 or t27.RepairRadius
										local v541
										local v542

										for _, v in ipairs(v387("GeneratorPoint")) do
											if v:IsA("BasePart") and v:IsDescendantOf(Workspace) and v537(v) then
												local Parent = v.Parent
												local attribute = Parent and Parent:GetAttribute("RepairProgress") or 0
												local Magnitude = (v.Position - v539.Position).Magnitude

												if attribute < 100 and Magnitude <= RepairRadius and not CollectionService:HasTag(v, "GeneratorPointInUse") then
													local v548 = t27.RepairPreferProgress and 1000 - attribute * 8 + Magnitude * 0.05 or Magnitude

													if not v542 or v548 < v542 then
														v541 = v
														v542 = v548
													end
												end
											end
										end

										return v541
									end

									u520 = nil

									local function v549()
										for _, candidate in ipairs(t38.candidates) do
											if candidate.check.Parent and candidate.check.Visible then
												return true
											end
										end

										return false
									end

									v521 = function()
										if t27.AutoRepair and not t27.AutoSkillCheck then
											t27.AutoSkillCheck = true

											if u520 then
												pcall(u520, true)
											end
										end

										if t27.AutoRepair and v368() then
											if v370() then
												if v384() then
													if t35.point then
														v515()
													end

													return
												end

												local v552 = v363()

												if v552 and v552.Health <= 50 and (t27.AutoHealSelf or t27.AutoHealTeam) then
													if t35.point and not v549() then
														v515()
													end

													return
												end

												local v553, v554, v555, v556, v557

												if not t35.point then
													v553 = v538()

													if v553 then
														v522(v553)
													elseif t27.AutoSafe and t27.SafeFlee and t35.fleeUntil and os.clock() < t35.fleeUntil + 6 then
														v554 = v361()
														v555 = v532()

														if v554 and v555 then
															v556 = v554.Position - v555.Position

															if v556.Magnitude > 0.1 and v556.Magnitude < t27.SafeDistance then
																v557 = v363()

																if v557 then
																	v557:Move(Vector3.new(v556.Unit.X, 0, v556.Unit.Z), false)
																end
															end
														end
													end

													return
												end

												if not t35.point.Parent or not v530(t35.point) then
													v515()
													v553 = v538()

													if v553 then
														v522(v553)
													elseif t27.AutoSafe and t27.SafeFlee and t35.fleeUntil and os.clock() < t35.fleeUntil + 6 then
														v554 = v361()
														v555 = v532()

														if v554 and v555 then
															v556 = v554.Position - v555.Position

															if v556.Magnitude > 0.1 and v556.Magnitude < t27.SafeDistance then
																v557 = v363()

																if v557 then
																	v557:Move(Vector3.new(v556.Unit.X, 0, v556.Unit.Z), false)
																end
															end
														end
													end

													return
												end

												if t27.AutoSafe and not v537(t35.point) then
													v515()
													t35.fleeUntil = os.clock() + 1
													v553 = v538()

													if v553 then
														v522(v553)
													elseif t27.AutoSafe and t27.SafeFlee and t35.fleeUntil and os.clock() < t35.fleeUntil + 6 then
														v554 = v361()
														v555 = v532()

														if v554 and v555 then
															v556 = v554.Position - v555.Position

															if v556.Magnitude > 0.1 and v556.Magnitude < t27.SafeDistance then
																v557 = v363()

																if v557 then
																	v557:Move(Vector3.new(v556.Unit.X, 0, v556.Unit.Z), false)
																end
															end
														end
													end

													return
												end

												if v549() then
													return
												end

												local v558 = v365()

												if v558 then
													if v558:GetAttribute("isRepairing") == false and t27.RepairResume then
														v515()
														v553 = v538()

														if v553 then
															v522(v553)
														elseif t27.AutoSafe and t27.SafeFlee and t35.fleeUntil and os.clock() < t35.fleeUntil + 6 then
															v554 = v361()
															v555 = v532()

															if v554 and v555 then
																v556 = v554.Position - v555.Position

																if v556.Magnitude > 0.1 and v556.Magnitude < t27.SafeDistance then
																	v557 = v363()

																	if v557 then
																		v557:Move(Vector3.new(v556.Unit.X, 0, v556.Unit.Z), false)
																	end
																end
															end
														end

														return
													end
												end

												return
											end
										end

										if t35.point then
											v515()
										end
									end
								end

								local function v559()
									local candidates = {}
									local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
									local clock

									if PlayerGui then
										for _, descendant in ipairs(PlayerGui:GetDescendants()) do
											if descendant.Name == "Check" and descendant:IsA("GuiObject") then
												local Line = descendant:FindFirstChild("Line")
												local Goal = descendant:FindFirstChild("Goal")

												if Line and Goal and Line:IsA("GuiObject") and Goal:IsA("GuiObject") then
													table.insert(candidates, {
														check = descendant,
														line = Line,
														goal = Goal
													})
												end
											end
										end

										t38.candidates = candidates
										clock = os.clock
									else
										t38.candidates = candidates
										clock = os.clock
									end

									t38.nextBuild = clock() + 2
									HideSkillCheck = nil
								end

								local v567

								do
									local function v568()
										local v569 = t38
										local now = os.clock()
										local v571 = false
										local v572, v573, v574 = ipairs(v569.candidates)
										local v575 = geniter(v572, v573, v574)

										while true do
											local v576 = table.pack(v575())

											if v576[1] then
												local v577 = v576[3]

												if not v577.check.Parent or not v577.line.Parent then
													v571 = true

													break
												end
											else
												break
											end
										end

										if v571 or #v569.candidates == 0 or v569.nextBuild <= now then
											v559()
										end

										local v578, v579, v580 = ipairs(v569.candidates)

										for _, v in v578, v579, v580 do
											if v.check.Visible then
												return v
											end
										end

										return nil
									end
									local function v583()
										local v584 = v568()

										if v584 then
											return v584.check, v584.line, v584.goal
										end

										for _, candidate in ipairs(t38.candidates) do
											return candidate.check, candidate.line, candidate.goal
										end

										return nil
									end
									local function v587()
										local v588 = t38

										if not v588.lastArgs or not v588.lastKind then
											return false
										end

										if os.clock() - (v588.lastArgsTime or 0) > 6 then
											v588.lastArgs = nil

											return false
										end

										local v589 = v588.lastKind == "heal" and "Healing/SkillCheckResultEvent" or "Generator/SkillCheckResultEvent"
										local v590 = t27.SkillCheckMode == "Good" and "neutral" or "success"
										local v591 = v377(v589, v590, v590 == "success" and 1 or 0, v588.lastArgs[1], v588.lastArgs[2])

										v588.lastArgs = nil

										if v591 then
											v588.instantSent = (v588.instantSent or 0) + 1
											v588.lastMethod = "Instant"
										end

										return v591
									end

									v567 = function(p171)
										local v592 = t38

										if not t27.AutoSkillCheck then
											v592.fired = false
											v592.lastRotation = nil

											return
										end

										local v593 = v568()

										if not v593 then
											v592.fired = false
											v592.lastRotation = nil

											return
										end

										local Rotation = v593.line.Rotation
										local Rotation2 = v593.goal.Rotation

										if v592.lastRotation and Rotation < v592.lastRotation - 5 then
											v592.fired = false
										end

										if v592.lastRotation == nil then
											v592.seen += 1
										end

										if v592.fired then
											v592.lastRotation = Rotation

											return
										end

										local v596 = v365()
										local v597, v598, v599, v600, v601

										if v596 then
											if not v596:GetAttribute("isRepairing") and not v596:GetAttribute("isHealing") then
												if t35.point then
													v596:SetAttribute("isRepairing", true)
												elseif t36.target then
													v596:SetAttribute("isHealing", true)
												end
											end

											local v602, v603

											if t27.SkillCheckMode == "Good" then
												v602 = 118 + Rotation2
												v603 = 157 + Rotation2
											else
												v602 = 102 + Rotation2
												v603 = 116 + Rotation2
											end

											v597 = v602 + t27.SkillCheckOffset
											v598 = v603 + t27.SkillCheckOffset

											local v604 = math.clamp(p171 or 0.016666666666666666, 0.0020833333333333333, 0.066666666666666666)
											local n7 = 0

											if v592.lastRotation and v592.lastRotation < Rotation then
												n7 = (Rotation - v592.lastRotation) / v604
											end

											v599 = Rotation + n7 * v604
											v600 = Rotation >= v597 and Rotation <= v598
											v601 = v599 >= v597 and Rotation <= v598
										else
											local v606, v607

											if t27.SkillCheckMode == "Good" then
												v606 = 118 + Rotation2
												v607 = 157 + Rotation2
											else
												v606 = 102 + Rotation2
												v607 = 116 + Rotation2
											end

											v597 = v606 + t27.SkillCheckOffset
											v598 = v607 + t27.SkillCheckOffset

											local v608 = math.clamp(p171 or 0.016666666666666666, 0.0020833333333333333, 0.066666666666666666)
											local n8 = 0

											if v592.lastRotation and v592.lastRotation < Rotation then
												n8 = (Rotation - v592.lastRotation) / v608
											end

											v599 = Rotation + n8 * v608
											v600 = Rotation >= v597 and Rotation <= v598
											v601 = v599 >= v597 and Rotation <= v598
										end

										local v610 = Rotation < v597 and v599 > v598

										if v600 or v601 or v610 then
											v592.fired = true
											v592.attempts += 1
											v592.lastInfo = string.format("hit at %.0f in [%.0f - %.0f]%s", Rotation, v597, v598, v610 and " lowfps" or "")

											if t27.SkillCheckMethod ~= "Instant" then
												v592.lastMethod = "Input"
												v428()
											elseif not v587() then
												v592.lastMethod = "Input (instant had no data)"
												v428()
											end
										end

										v592.lastRotation = Rotation
									end
								end

								local v611

								do
									v611 = function()
										local SkillCheckEvent = v373("Generator/SkillCheckEvent")
										local SkillCheckEvent2 = v373("Healing/SkillCheckEvent")

										if SkillCheckEvent then
											v351(SkillCheckEvent.OnClientEvent:Connect(function(p172, p173)
												t38.lastArgs = {
													p172,
													p173
												}
												t38.lastKind = "gen"
												t38.lastArgsTime = os.clock()
												t38.received = (t38.received or 0) + 1
											end))
										end

										if SkillCheckEvent2 then
											v351(SkillCheckEvent2.OnClientEvent:Connect(function(p174, p175)
												t38.lastArgs = {
													p174,
													p175
												}
												t38.lastKind = "heal"
												t38.lastArgsTime = os.clock()
												t38.received = (t38.received or 0) + 1
											end))
										end

										local function v614()
											t38.validated = (t38.validated or 0) + 1
										end

										for _, v in ipairs({
											"Generator/Skillcheckvalidated",
											"Healing/Skillcheckvalidated"
										}) do
											local v617 = v373(v)

											if v617 then
												if v617:IsA("RemoteEvent") then
													v351(v617.OnClientEvent:Connect(v614))
												elseif v617:IsA("BindableEvent") then
													v351(v617.Event:Connect(v614))
												end
											end
										end
									end
								end

								local v618

								do
									v618 = function()
										if t36.target then
											v377("Healing/HealEvent", t36.target, false)
											t36.target = nil
										end

										local v619 = v365()

										if v619 then
											v619:SetAttribute("isHealing", false)
										end
									end
								end

								local v620

								do
									local function v621(p176)
										local v622 = v365()

										if v622 then
											v622:SetAttribute("isHealing", true)
										end

										v377("Healing/HealEvent", p176, true)
										t36.target = p176
									end
									local function v623()
										local v624 = v361()
										local v625 = v363()

										if not v624 or not v625 then
											return nil
										end

										if t27.AutoHealSelf and v625.Health <= 50 then
											return v624
										end

										if not t27.AutoHealTeam then
											return nil
										end

										local v626
										local HealRadius = t27.HealRadius

										for _, player in ipairs(Players:GetPlayers()) do
											if player ~= LocalPlayer then
												local Character = player.Character
												local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
												local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

												if HumanoidRootPart and Humanoid and Humanoid.Health > 0 and HumanoidRootPart:GetAttribute("CanGetHealed") == true then
													local Magnitude = (HumanoidRootPart.Position - v624.Position).Magnitude

													if Magnitude < HealRadius then
														v626 = HumanoidRootPart
														HealRadius = Magnitude
													end
												end
											end
										end

										return v626
									end

									v620 = function()
										if v368() then
											if v370() and not v384() then
												if not t27.AutoHealSelf and not t27.AutoHealTeam then
													if t36.target then
														v618()
													end

													return
												end

												if t36.target then
													local v634 = v365()

													if not v634 or v634:GetAttribute("isHealing") then
														local v635 = v363()

														if t36.target == v361() and v635 and v635.Health > 95 then
															v618()
														end

														return
													end

													t36.target = nil
												end

												local v636 = v623()

												if not v636 then
													return
												end

												local v637 = v361()

												if v636 ~= v637 and v637 then
													if (v636.Position - v637.Position).Magnitude > 4 then
														if not t27.HealTeleport then
															return
														end

														if t35.point then
															v515()
														end

														v637.CFrame = v420(v636.Position + v636.CFrame.LookVector * 2.5, v636.Position)

														if not v519(0.35) then
															return
														end
													end
												end

												v621(v636)

												return
											end
										end

										if t36.target then
											v618()
										end
									end
								end

								local function v638()
									if t27.AutoUnhook and v368() then
										if v370() and not v384() then
											if v379() then
												return
											end

											local v639 = v365()

											if v639 and v639:GetAttribute("isUnhooking") then
												return
											end

											local UnhookPoint, v641 = v396("UnhookPoint", t27.UnhookRadius)

											if not UnhookPoint then
												return
											end

											if t27.UnhookTeleport and v641 > 3.5 then
												local v642 = v361()

												if v642 then
													if t35.point then
														v515()
													end

													v642.CFrame = v420(UnhookPoint.Position + Vector3.new(0, 0, 2), UnhookPoint.Position)

													if not v519(0.35) then
														return
													end
												end
											end

											if v639 then
												v639:SetAttribute("isUnhooking", true)
											end

											v377("Carry/UnHookEvent", UnhookPoint)
											task.delay(2.2, function()
												local v643 = v365()

												if v643 then
													v643:SetAttribute("isUnhooking", false)
												end
											end)

											return
										end
									end
								end

								local v644

								do
									v644 = function()
										if not t27.AutoSelfUnhook or not v368() then
											return
										end

										local v645 = v360()

										if v645 then
											if v645:GetAttribute("IsHooked") then
												v377("Carry/SelfUnHookEvent")

												return
											end
										end
									end
								end

								local function v646()
									if t37.point then
										v377("Exit/LeverEvent", t37.point, false)
										t37.point = nil
									end

									local v647 = v365()

									if v647 then
										v647:SetAttribute("isExiting", false)
									end
								end

								local v648

								do
									v648 = function()
										if t27.AutoLever then
											if v368() and v370() and not v384() then
												if t37.point then
													local v649 = v365()

													if not v649 or v649:GetAttribute("isExiting") then
														return
													end

													t37.point = nil
												end

												local ExitPoint, v651 = v396("ExitPoint", math.huge)

												if not ExitPoint then
													return
												end

												if t27.LeverTeleport and v651 > 3.5 then
													local v652 = v361()

													if v652 then
														if t35.point then
															v515()
														end

														v652.CFrame = v420(ExitPoint.Position + Vector3.new(0, 0, 2), ExitPoint.Position)

														if not v519(0.35) then
															return
														end
													end
												end

												local v653 = v365()

												if v653 then
													v653:SetAttribute("isExiting", true)
												end

												v377("Exit/LeverEvent", ExitPoint, true)
												t37.point = ExitPoint

												return
											end
										end

										if t37.point then
											v646()
										end
									end
								end

								local v654

								do
									v654 = function()
										if not t27.AutoEscape or not v368() or not v370() then
											return
										end

										local EscapePart, v656 = v396("EscapePart", math.huge)

										if not EscapePart then
											return
										end

										local v657 = v361()

										if v657 and v656 > 4 then
											if t35.point then
												v515()
											end

											v657.CFrame = CFrame.new(EscapePart.Position + Vector3.new(0, 3, 0))
										end
									end
								end

								local v658

								do
									local function v659()
										local v660 = v360()

										if not v660 then
											return false
										end

										if v660:GetAttribute("Crouching") then
											return false
										end

										return v660:GetAttribute("Sprinting") == true
									end

									v658 = function()
										if not v368() or not v370() or v384() then
											return
										end

										local v661 = v363()

										if v661 and v661.Health <= 50 then
											return
										end

										if v379() then
											return
										end

										if t27.DangerDistance < v414() then
											return
										end

										local v662 = v365()

										if t27.AutoPalletDrop then
											local PalletPoint, v664 = v396("PalletPoint", t27.LoopRadius)

											if PalletPoint and v664 <= 5 then
												if v662 then
													v662:SetAttribute("isDroppingPallet", true)
												end

												v377("Pallet/PalletDropEvent", PalletPoint)
												task.delay(1.2, function()
													local v665 = v365()

													if v665 then
														v665:SetAttribute("isDroppingPallet", false)
													end
												end)

												return
											end
										end

										if t27.AutoPalletSlide then
											local PalletPointSlide, v667 = v396("PalletPointSlide", t27.LoopRadius)

											if PalletPointSlide and v667 <= 5 then
												if v662 then
													v662:SetAttribute("isSliding", true)
												end

												local v668 = v659()

												v377("Pallet/PalletSlideEvent", PalletPointSlide, v668)
												v377("Pallet/Slidebindable", PalletPointSlide, v668)
												task.delay(1.4, function()
													local v669 = v365()

													if v669 then
														v669:SetAttribute("isSliding", false)
													end
												end)

												return
											end
										end

										if t27.AutoVault then
											local VaultPoint, v671 = v396("VaultPoint", t27.LoopRadius)

											if VaultPoint and v671 <= 5 then
												if v662 then
													v662:SetAttribute("isVaulting", true)
												end

												local v672 = v659()

												v377("Window/VaultEvent", VaultPoint, v672)
												v377("Window/Vaultbindable", VaultPoint, v672)
												task.delay(1.5, function()
													local v673 = v365()

													if v673 then
														v673:SetAttribute("isVaulting", false)
													end
												end)
											end
										end
									end
								end

								local function v674()
									if not v368() or not v370() then
										return
									end

									local v675 = v363()
									local v676 = v360()

									if not v675 or not v676 then
										return
									end

									if t27.AutoBandage and v675.Health <= 50 and not v676:GetAttribute("Knocked") then
										v377("Items/Bandage/Fire")
									end

									if t27.AutoAdrenaline and v676:GetAttribute("Knocked") then
										v377("Items/Adrenaline Shot/Knocked")
									end
								end
								local function v677(p177, p178)
									local v678 = v361()

									if not v678 then
										return nil, math.huge
									end

									local v679
									local huge = p177 or math.huge

									for _, v in ipairs(v409(false)) do
										local HumanoidRootPart = v:FindFirstChild("HumanoidRootPart")
										local Humanoid = v:FindFirstChildOfClass("Humanoid")

										if HumanoidRootPart and Humanoid and Humanoid.Health > 0 and (not p178 or p178(v)) then
											local Magnitude = (HumanoidRootPart.Position - v678.Position).Magnitude

											if Magnitude < huge then
												v679 = v
												huge = Magnitude
											end
										end
									end

									return v679, huge
								end

								local v686, v687, v688, v689, v690, v691, v692, v693, v694, v695
								local skillCheckStats, liveKillerInfo, u698, t39, t40

								do
									local function v701(p179)
										if p179:GetAttribute("IsCarried") or p179:GetAttribute("IsHooked") then
											return false
										end

										if p179:GetAttribute("Knocked") then
											return false
										end

										if p179:GetAttribute("Iframes") then
											return false
										end

										local RagdollTrigger = p179:FindFirstChild("RagdollTrigger")

										if RagdollTrigger and RagdollTrigger:IsA("ValueBase") and RagdollTrigger.Value == true then
											return false
										end

										local Humanoid = p179:FindFirstChildOfClass("Humanoid")

										if Humanoid and not (Humanoid.Health <= 0) then
											return true
										end

										return false
									end

									v686 = function()
										if t27.KillerAutoAttack then
											if v369() and v370() then
												local v704 = v360()

												if not v704 or v704:GetAttribute("Immobile") or v704:GetAttribute("IsStunned") or v704:GetAttribute("IsCarrying") then
													return
												end

												local v705 = v361()

												if not v705 then
													return
												end

												local v706 = v677(t27.KillerAttackRange, v701)

												if not v706 then
													return
												end

												local HumanoidRootPart = v706:FindFirstChild("HumanoidRootPart")

												if not HumanoidRootPart then
													return
												end

												if t27.KillerFaceOnly then
													if v705.CFrame.LookVector:Dot((HumanoidRootPart.Position - v705.Position).Unit) < 0.55 then
														return
													end
												end

												v432(t27.KillerHoldTime)

												return
											end
										end
									end
									v687 = function()
										if not t27.KillerAutoFace or not v369() then
											return
										end

										local v709 = v361()

										if not v709 then
											return
										end

										local v710 = v360()

										if v710 and (v710:GetAttribute("Immobile") or v710:GetAttribute("IsStunned")) then
											return
										end

										local v711 = v677(t27.KillerAttackRange * 2.5, v701)

										if not v711 then
											return
										end

										local HumanoidRootPart = v711:FindFirstChild("HumanoidRootPart")

										if not HumanoidRootPart then
											return
										end

										v709.CFrame = v709.CFrame:Lerp(v420(v709.Position, HumanoidRootPart.Position), math.clamp(t27.KillerFaceSmooth, 0.05, 1))
									end

									local n9 = 0
									local t41 = {
										carry = 0,
										hook = 0,
										pallet = 0,
										gen = 0,
										vault = 0
									}

									local function v715(p180)
										n9 = os.clock() + p180
									end
									local function v716()
										return os.clock() < n9
									end
									local function v717()
										local v718 = v360()

										if not v718 then
											return true
										end

										if v718:GetAttribute("Immobile") or v718:GetAttribute("IsStunned") or v718:GetAttribute("LakeMist") then
											return true
										end

										local v719 = v365()

										if v719 and v719:GetAttribute("action") == true then
											return true
										end

										return false
									end
									local function v720(p181, p182, p183, p184, p185)
										v715(p185 or 1.4)
										v418(p181)

										if not v519(0.4) then
											return
										end

										v428()

										if not v519(0.6) then
											return
										end

										if p184 and p184() then
											v377(p182, p183)
										end
									end

									v688 = function()
										if not t27.KillerAutoCarry or not v369() or not v370() then
											return
										end

										if v716() or os.clock() < t41.carry or v717() then
											return
										end

										local v721 = v360()

										if v721 then
											if not v721:GetAttribute("IsCarrying") then
												local v722 = v677(t27.KillerActionRadius, function(p186)
													return p186:GetAttribute("Knocked") == true and not p186:GetAttribute("IsCarried") and not p186:GetAttribute("IsHooked")
												end)

												if not v722 then
													return
												end

												local HumanoidRootPart = v722:FindFirstChild("HumanoidRootPart")

												if not HumanoidRootPart then
													return
												end

												t41.carry = os.clock() + 3
												v720(v420(HumanoidRootPart.Position + HumanoidRootPart.CFrame.LookVector * 2, HumanoidRootPart.Position), "Carry/CarrySurvivorEvent", v722, function()
													local v724 = v360()

													return v724 and not v724:GetAttribute("IsCarrying")
												end)

												return
											end
										end
									end
									v689 = function()
										if not t27.KillerAutoHook or not v369() or not v370() then
											return
										end

										if v716() or os.clock() < t41.hook or v717() then
											return
										end

										local v725 = v360()

										if not v725 or not v725:GetAttribute("IsCarrying") then
											return
										end

										local HookPoint = v396("HookPoint", math.huge)

										if not HookPoint then
											return
										end

										t41.hook = os.clock() + 4
										v720(HookPoint.CFrame * CFrame.new(0, 1.5, 0), "Carry/HookEvent", HookPoint, function()
											local v727 = v360()

											return v727 and v727:GetAttribute("IsCarrying") == true
										end, 2)
									end
									v690 = function()
										if t27.KillerAutoBreakPallet then
											if v369() and v370() then
												if v716() or os.clock() < t41.pallet or v717() then
													return
												end

												local v728 = v360()

												if not v728 or v728:GetAttribute("IsCarrying") then
													return
												end

												local PalletPointSlide = v396("PalletPointSlide", t27.KillerActionRadius)

												if not PalletPointSlide then
													return
												end

												t41.pallet = os.clock() + 4
												v720(PalletPointSlide.CFrame * CFrame.new(0, 1.75, 2), "Pallet/Jason/Destroy-Global", PalletPointSlide, function()
													return PalletPointSlide.Parent ~= nil
												end, 2.5)

												return
											end
										end
									end
									v691 = function()
										if t27.KillerAutoBreakGen then
											if v369() and v370() then
												if v716() or os.clock() < t41.gen or v717() then
													return
												end

												local v730 = v360()

												if not v730 or v730:GetAttribute("IsCarrying") then
													return
												end

												local v731 = v361()

												if not v731 then
													return
												end

												local v732
												local KillerActionRadius = t27.KillerActionRadius

												for _, v in ipairs(v387("GeneratorPoint")) do
													if v:IsA("BasePart") and v:IsDescendantOf(Workspace) then
														local Parent = v.Parent
														local attribute = Parent and Parent:GetAttribute("RepairProgress") or 0
														local attribute2 = Parent and Parent:GetAttribute("kickcount") or 0
														local Magnitude = (v.Position - v731.Position).Magnitude

														if attribute > 0 and attribute < 100 and attribute2 <= 8 and Magnitude < KillerActionRadius then
															v732 = v
															KillerActionRadius = Magnitude
														end
													end
												end

												if not v732 then
													return
												end

												local Parent = v732.Parent
												local attribute = Parent and Parent:GetAttribute("kickcount") or 0

												t41.gen = os.clock() + 4
												v720(v732.CFrame * CFrame.new(0, 0.8, 1), "Generator/BreakGenEvent", v732, function()
													local v742 = Parent

													if v742 then
														v742 = (Parent:GetAttribute("kickcount") or 0) == attribute
													end

													return v742
												end, 2.5)

												return
											end
										end
									end
									v692 = function()
										if t27.KillerAutoVault then
											if v369() and v370() then
												if v716() or os.clock() < t41.vault or v717() then
													return
												end

												local v743 = v360()

												if not v743 or v743:GetAttribute("IsCarrying") then
													return
												end

												local VaultPoint = v396("VaultPoint", 8)

												if not VaultPoint then
													return
												end

												if not v677(t27.KillerAttackRange * 2, v701) then
													return
												end

												t41.vault = os.clock() + 3
												v720(VaultPoint.CFrame, "Window/VaultEvent-jason", VaultPoint, function()
													local v745 = v360()

													return v745 and not v745:GetAttribute("Immobile")
												end, 2)

												return
											end
										end
									end

									local function v746()
										if not t27.KillerChase or not v369() or not v370() then
											return
										end

										if v716() then
											return
										end

										local v747 = v361()

										if not v747 then
											return
										end

										local v748 = v677(math.huge, v701)

										if not v748 then
											return
										end

										local HumanoidRootPart = v748:FindFirstChild("HumanoidRootPart")

										if not HumanoidRootPart then
											return
										end

										local v750 = v747.Position - HumanoidRootPart.Position

										if v750.Magnitude < 0.1 then
											return
										end

										local v751 = v750.Unit * t27.KillerChaseDistance

										v747.CFrame = v747.CFrame:Lerp(v420(HumanoidRootPart.Position + Vector3.new(v751.X, t27.KillerChaseHeight, v751.Z), HumanoidRootPart.Position), 0.35)
									end

									v693 = function()
										if not v369() or not v370() then
											return
										end

										local v752 = v360()

										if v752 and not v752:GetAttribute("IsStunned") then
											if not v752:GetAttribute("Immobile") then
												if t27.KillerAutoPower then
													v436(Enum.KeyCode.Q, 0.08)
												end

												if t27.KillerAutoSecondary then
													v438(0.12)
												end

												return
											end
										end
									end
									v694 = function()
										if t27.KillerFastStun then
											if v369() then
												local v753 = v360()

												if not v753 then
													return
												end

												if v753:GetAttribute("IsStunned") then
													v377("Pallet/Jason/Stunover")
													v753:SetAttribute("IsStunned", false)
													v753:SetAttribute("Immobile", false)
												end

												return
											end
										end
									end

									local function v754()
										if t27.HideSkillCheck == HideSkillCheck then
											return
										end

										HideSkillCheck = t27.HideSkillCheck

										local imageTransparency = t27.HideSkillCheck and 1 or 0

										for _, candidate in ipairs(t38.candidates) do
											if candidate.check.Parent then
												for _, descendant in ipairs(candidate.check:GetDescendants()) do
													if descendant:IsA("ImageLabel") and descendant.Name ~= "Line" and descendant.Name ~= "Goal" then
														descendant.ImageTransparency = imageTransparency
													end
												end
											end
										end
									end

									v695 = function()
										local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

										if not PlayerGui then
											return
										end

										for _, v in ipairs({
											"Darkness",
											"Killerblood",
											"effects"
										}) do
											local v763 = PlayerGui:FindFirstChild(v)

											if v763 and v763:IsA("ScreenGui") then
												v763.Enabled = not t27.NoBlind
											end
										end

										if t27.NoBlind then
											for _, child in ipairs(Lighting:GetChildren()) do
												if child:IsA("BlurEffect") or child:IsA("ColorCorrectionEffect") then
													pcall(function()
														child.Enabled = false
													end)
												end
											end
										end
									end

									local t42 = {
										jump = nil,
										usePower = nil
									}

									local function v767()
										local v768 = v363()

										if not v768 then
											return
										end

										if t27.JumpPower > 0 then
											if t42.jump == nil then
												t42.jump = v768.JumpPower
												t42.usePower = v768.UseJumpPower
											end

											v768.UseJumpPower = true

											if math.abs(v768.JumpPower - t27.JumpPower) > 0.01 then
												v768.JumpPower = t27.JumpPower
											end
										elseif t42.jump ~= nil then
											v768.JumpPower = t42.jump
											v768.UseJumpPower = t42.usePower
											t42.jump = nil
										end
									end

									local t43 = {}

									local function v770()
										local v771 = v360()

										if not v771 then
											return
										end

										for _, descendant in ipairs(v771:GetDescendants()) do
											if descendant:IsA("BasePart") then
												if t43[descendant] == nil then
													t43[descendant] = descendant.CanCollide
												end

												if descendant.CanCollide then
													descendant.CanCollide = false
												end
											end
										end
									end
									local function v774()
										for k, v in pairs(t43) do
											if k and k.Parent then
												pcall(function()
													k.CanCollide = v
												end)
											end
										end

										t43 = {}
									end

									v350 = function()
										local Window = NX.Window
										local v778 = NX.alive and not u349 and Window ~= nil

										return v778 and Window.Closed ~= true and Window.Destroyed ~= true
									end

									local t44 = {}

									skillCheckStats = nil
									liveKillerInfo = nil
									u698 = nil
									t39 = {
										atmos = {},
										clouds = nil,
										fpsSet = false,
										warnAt = 0
									}

									local function v780(p187, p188, p189, p190)
										local v781 = p187:AddToggle(p189, t27[p188] == true, function(p191)
											t27[p188] = p191

											if p190 then
												p190(p191)
											end
										end, {
											Flag = "NX_" .. p188
										})

										t44[p188] = v781

										return v781
									end
									local function v782(p192, p193, p194, p195, p196, p197)
										local function v783(p198)
											t27[p193] = p198
										end

										local v784 = p192:AddSlider(p194, p195, p196, t27[p193], v783, {
											Increment = p197,
											Flag = "NX_" .. p193
										})

										t44[p193] = v784

										return v784
									end
									local function v785(p199, p200, p201)
										local u786

										pcall(function()
											u786 = p199.tab:Paragraph({
												Title = p200,
												Desc = p201
											})
										end)

										return u786
									end
									local function v787(p202, p203)
										if p202 then
											pcall(function()
												p202:SetDesc(p203)
											end)
										end
									end
									local function v788(p204)
										p204:AddKeyPicker(nil, {
											Text = true
										})

										return p204
									end
									local function v789()
										local v790 = v361()

										if v790 then
											v790.Anchored = false
										end

										local v791 = v363()

										if v791 then
											v791.AutoRotate = true
										end

										local v792 = v365()

										if v792 then
											for _, v in ipairs({
												"isRepairing",
												"isHealing",
												"isVaulting",
												"isSliding",
												"isUnhooking",
												"isExiting",
												"isDroppingPallet"
											}) do
												v792:SetAttribute(v, false)
											end
										end
									end
									local function v795()
										local HttpService = game:GetService("HttpService")
										local t45 = {}

										pcall(function()
											local response = game:HttpGet("https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=Desc&limit=100&excludeFullGames=true")
											local data = HttpService:JSONDecode(response)
											local data2 = data.data or {}

											for _, v in ipairs(data2) do
												local v803 = tonumber(v.playing)
												local v804 = tonumber(v.maxPlayers)

												if type(v.id) == "string" and v.id ~= game.JobId and v803 and v804 and v803 < v804 then
													table.insert(t45, v.id)
												end
											end
										end)

										if #t45 > 0 then
											v359("Server Hop", "Joining another server...", 3)

											if pcall(function()
												TeleportService:TeleportToPlaceInstance(game.PlaceId, t45[math.random(1, #t45)], LocalPlayer)
											end) then
												return
											end
										end

										v359("Server Hop", "Looking for a random server...", 3)
										pcall(function()
											TeleportService:Teleport(game.PlaceId, LocalPlayer)
										end)
									end
									local function v805()
										v359("Rejoin", "Rejoining this server...", 3)

										if #Players:GetPlayers() <= 1 then
											pcall(function()
												TeleportService:Teleport(game.PlaceId, LocalPlayer)
											end)
										else
											pcall(function()
												TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
											end)
										end
									end
									local function v806(p205)
										if p205 then
											for _, child in ipairs(Lighting:GetChildren()) do
												if child:IsA("Atmosphere") then
													table.insert(t39.atmos, child)
													pcall(function()
														child.Parent = nil
													end)
												end
											end

											pcall(function()
												local Clouds = Workspace.Terrain:FindFirstChildOfClass("Clouds")

												if Clouds and Clouds.Enabled then
													Clouds.Enabled = false
													t39.clouds = Clouds
												end
											end)
										else
											for _, atmo in ipairs(t39.atmos) do
												pcall(function()
													atmo.Parent = Lighting
												end)
											end

											t39.atmos = {}

											if t39.clouds then
												pcall(function()
													t39.clouds.Enabled = true
												end)
											end

											t39.clouds = nil
										end
									end
									local function v812(p206)
										local v813 = v360()
										local CamShake = v813 and v813:FindFirstChild("CamShake")

										if CamShake and CamShake:IsA("BaseScript") then
											pcall(function()
												CamShake.Disabled = p206
											end)
										end
									end

									t40 = {
										early = function()
											local Survivor = NX.card("Survivor", "AFK Autofarm")

											local function v816(p207)
												for _, v in ipairs({
													"AutoRepair",
													"AutoSkillCheck",
													"AutoHealSelf",
													"AutoUnhook",
													"AutoSelfUnhook",
													"AutoLever",
													"AutoEscape",
													"AntiAfk"
												}) do
													t27[v] = p207

													if t44[v] then
														pcall(function()
															t44[v]:SetValue(p207)
														end)
													end
												end

												if p207 then
													v359("AFK Farm", "Repairs, skill checks, healing, rescues and escaping now run on their own.", 5)
												else
													pcall(v515)
													pcall(v618)
													pcall(v646)
												end
											end

											v788(v780(Survivor, "AfkFarm", "AFK Farm (Full Auto)", v816))
											v780(Survivor, "HideSkillCheck", "Hide Skill Check Ring")

											local Survivor2 = NX.card("Survivor", "Auto Generators")

											v788(v780(Survivor2, "AutoRepair", "Auto Generator Repair", function(p208)
												if p208 then
													t27.AutoSkillCheck = true

													if u520 then
														pcall(u520, true)
													end
												else
													v515()
												end
											end))
											v780(Survivor2, "RepairTeleport", "Teleport Between Generators")
											v780(Survivor2, "RepairPreferProgress", "Finish Most Progressed First")
											v780(Survivor2, "RepairResume", "Resume If Interrupted")
											v780(Survivor2, "AutoSafe", "Avoid Killer While Repairing")
											v782(Survivor2, "SafeDistance", "Killer Avoid Distance", 10, 150)
											v780(Survivor2, "SafeFlee", "Walk Away From Killer")
											v782(Survivor2, "RepairRadius", "Walk Search Radius", 10, 400)
											Survivor2:AddButton("Stop Repairing Now", function()
												v515()
												v359("Generators", "Stopped repairing.", 3)
											end)

											local Survivor3 = NX.card("Survivor", "Auto Skill Checks")

											t44.AutoSkillCheck = Survivor3:AddToggle("Auto Hit Skill Checks", false, function(p209)
												if p209 or not t27.AutoRepair then
													t27.AutoSkillCheck = p209

													return
												end

												t27.AutoSkillCheck = true
												task.defer(function()
													pcall(function()
														t44.AutoSkillCheck:SetValue(true)
													end)
												end)
											end, {
												Flag = "NX_AutoSkillCheck"
											})
											v788(t44.AutoSkillCheck)
											u520 = function(p210)
												t44.AutoSkillCheck:SetValue(p210)
											end
											Survivor3:AddDropdown("Hit Zone", {
												"Great",
												"Good"
											}, false, function(p211)
												t27.SkillCheckMode = p211 == "Good" and "Good" or "Great"
											end, {
												Flag = "NX_SkillCheckMode"
											})
											Survivor3:AddDropdown("Hit Method", {
												"Key Press",
												"Instant Remote"
											}, false, function(p212)
												t27.SkillCheckMethod = p212 == "Instant Remote" and "Instant" or "Input"
											end, {
												Flag = "NX_SkillCheckMethod"
											})
											v782(Survivor3, "SkillCheckOffset", "Hit Timing Offset", 0, 12)
											skillCheckStats = v785(Survivor3, "Skill Check Stats", "No skill check yet.")

											local Survivor4 = NX.card("Survivor", "Healing & Rescue")

											v780(Survivor4, "AutoHealSelf", "Heal Myself When Low", function(p213)
												if not p213 then
													if t36.target and t36.target == v361() then
														v618()
													end
												end
											end)
											v780(Survivor4, "AutoHealTeam", "Heal Injured Teammates", function(p214)
												if not p214 then
													if t36.target and t36.target ~= v361() then
														v618()
													end
												end
											end)
											v780(Survivor4, "HealTeleport", "Teleport To Injured Teammate")
											v782(Survivor4, "HealRadius", "Teammate Heal Range", 5, 200)
											Survivor4:AddButton("Cancel Healing", function()
												v618()
											end)
											v780(Survivor4, "AutoUnhook", "Auto Unhook Teammates")
											v780(Survivor4, "UnhookTeleport", "Teleport To Hooked Teammate")
											v782(Survivor4, "UnhookRadius", "Unhook Search Range", 10, 600)
											v780(Survivor4, "AutoSelfUnhook", "Try Self Unhook Automatically")
											v782(Survivor4, "SelfUnhookInterval", "Self Unhook Delay (s)", 0.3, 5, 0.1)

											local Survivor5 = NX.card("Survivor", "Exit Gates")

											v780(Survivor5, "AutoLever", "Auto Pull Exit Lever", function(p215)
												if not p215 then
													v646()
												end
											end)
											v780(Survivor5, "LeverTeleport", "Teleport To Exit Lever")
											v780(Survivor5, "AutoEscape", "Auto Leave Through Exit")

											local Survivor6 = NX.card("Survivor", "Chase Escape")

											v780(Survivor6, "AutoVault", "Auto Vault When Chased")
											v780(Survivor6, "AutoPalletDrop", "Auto Drop Pallet When Chased")
											v780(Survivor6, "AutoPalletSlide", "Auto Slide Pallet When Chased")
											v782(Survivor6, "DangerDistance", "Chase Trigger Distance", 5, 80)
											v782(Survivor6, "LoopRadius", "Obstacle Search Range", 5, 120)

											local Survivor7 = NX.card("Survivor", "Item Automation")

											v780(Survivor7, "AutoBandage", "Auto Use Bandage When Hurt")
											v780(Survivor7, "AutoAdrenaline", "Auto Adrenaline When Down")
											v780(Survivor7, "AutoGun", "Auto Fire Twist Of Fate")
											v782(Survivor7, "GunRange", "Twist Of Fate Range", 20, 300)
											v780(Survivor7, "AutoShield", "Auto Riot Shield Charge")
											v780(Survivor7, "AutoHolyWater", "Auto Throw Holy Water")
											v780(Survivor7, "AutoTracker", "Keep Motion Tracker On")
											Survivor7:AddButton("Turn On Flashlight", function()
												v377("Items/Flashlight/Activate", v443(), true)
											end)
											Survivor7:AddButton("Apply Bandage Now", function()
												v377("Items/Bandage/Fire", true, v443())
											end)
											Survivor7:AddButton("Light Wax Candle", function()
												v377("Items/WaxBound Candle/Fire")
											end)
											Survivor7:AddButton("Spawn Shadow Decoy", function()
												v377("Items/Shadow Clone/clonespawn")
											end)
											Survivor7:AddButton("Clear Heal State", function()
												v377("Healing/Reset", v361())
											end)
											liveKillerInfo = v785(NX.card("Killer", "Killer Status"), "Live Killer Info", "Play as the killer to see live info here.")

											local Killer = NX.card("Killer", "Auto Swing")

											v780(Killer, "KillerAutoAttack", "Auto Swing In Range")
											v782(Killer, "KillerAttackRange", "Swing Range", 4, 40)
											v782(Killer, "KillerHoldTime", "Lunge Hold (s)", 0.02, 0.6, 0.01)
											v780(Killer, "KillerFaceOnly", "Require Facing Target")
											v780(Killer, "KillerAutoFace", "Turn Toward Survivors")
											v782(Killer, "KillerFaceSmooth", "Turn Speed", 0.05, 1, 0.05)
											v788(v780(Killer, "KillerKillAura", "Swing Aura (Any Direction)", function(p216)
												t27.KillerAutoAttack = p216
												t27.KillerFaceOnly = not p216
												pcall(function()
													t44.KillerAutoAttack:SetValue(p216)
												end)
												pcall(function()
													t44.KillerFaceOnly:SetValue(not p216)
												end)
											end))

											local Killer2 = NX.card("Killer", "Auto Actions")

											v780(Killer2, "KillerAutoCarry", "Auto Grab Downed Survivors")
											v780(Killer2, "KillerAutoHook", "Carry To Nearest Hook")
											v780(Killer2, "KillerAutoBreakPallet", "Auto Smash Dropped Pallets")
											v780(Killer2, "KillerAutoBreakGen", "Auto Damage Generators")
											v780(Killer2, "KillerAutoVault", "Killer Window Vault")
											v782(Killer2, "KillerActionRadius", "Auto Action Range", 5, 300)
											Killer2:AddButton("Release Carried Survivor", function()
												v377("Carry/DropSurvivorEvent")
											end)
											Killer2:AddButton("Begin Mori Finisher", function()
												v377("Killers/Startmori")
											end)

											local Killer3 = NX.card("Killer", "Power Automation")

											v780(Killer3, "KillerAutoPower", "Spam Main Power (Q)")
											v780(Killer3, "KillerAutoSecondary", "Spam Alt Power (Right Click)")
											v782(Killer3, "KillerPowerInterval", "Power Delay (s)", 1, 30)
											v780(Killer3, "KillerFastStun", "Instant Stun Recovery")
											Killer3:AddButton("Clear Bloodlust", function()
												v377("Mechanics/resetbloodlustremote")
											end)

											local Killer4 = NX.card("Killer", "Chase Follow")

											v780(Killer4, "KillerChase", "Stick To Closest Survivor")
											v782(Killer4, "KillerChaseDistance", "Follow Distance", 2, 30)
											v782(Killer4, "KillerChaseHeight", "Follow Height", -5, 20)
										end,
										late = function()
											local Movement = NX.card("Movement", "Extra Movement")

											v782(Movement, "JumpPower", "Jump Height (0 = Default)", 0, 200)
											v780(Movement, "InfiniteJump", "Air Jump (Infinite)")
											v788(v780(Movement, "NoClip", "Walk Through Walls", function(p217)
												if not p217 then
													v774()
												end
											end))
											Movement:AddButton("Unstick Character", function()
												v789()
												v359("Character", "Character released.", 3)
											end)

											local Visuals = NX.card("Visuals", "Extra Tags")

											v780(Visuals, "EspExit", "Exit Lever Tags")
											v780(Visuals, "EspEscape", "Escape Zone Tag")
											v780(Visuals, "EspItem", "Dropped Item Tags")
											v780(Visuals, "RevealInvisible", "Show Cloaked Killer")
											v782(Visuals, "EspTextSize", "Tag Text Size", 9, 26)
											Visuals:AddColorPicker("Lever Tag Color", t27.ColorExit, {
												Flag = "NX_ColorExit",
												Callback = function(p218)
													t27.ColorExit = p218
												end
											})
											Visuals:AddColorPicker("Escape Tag Color", t27.ColorEscape, {
												Flag = "NX_ColorEscape",
												Callback = function(p219)
													t27.ColorEscape = p219
												end
											})
											Visuals:AddColorPicker("Item Tag Color", t27.ColorItem, {
												Flag = "NX_ColorItem",
												Callback = function(p220)
													t27.ColorItem = p220
												end
											})

											local Visuals2 = NX.card("Visuals", "Player Vision")

											v780(Visuals2, "KillerWarning", "Killer Close Alert")
											v782(Visuals2, "WarningDistance", "Alert Distance", 10, 120)

											local Visuals3 = NX.card("Visuals", "Lighting & World")

											v780(Visuals3, "NoBlind", "Hide Blind & Blood Effects", function()
												v695()
											end)
											v780(Visuals3, "NoShake", "No Camera Shake", function(p221)
												v812(p221)
											end)
											v780(Visuals3, "NoAtmosphere", "Remove Atmosphere Haze", function(p222)
												v806(p222)
											end)

											local Camera = NX.card("Camera", "Free Roam Camera")

											v788(v780(Camera, "FreeCam", "Detached Camera", function(p223)
												if p223 then
													v464()
												else
													v462()
												end
											end))
											v782(Camera, "FreeCamSpeed", "Detached Camera Speed", 0.5, 15, 0.5)

											local Teleport = NX.card("Teleport", "Quick Teleports")

											Teleport:AddButton("TP: Behind Killer", function()
												local v835 = v404()
												local HumanoidRootPart = v835 and v835 ~= v360() and v835:FindFirstChild("HumanoidRootPart")

												if HumanoidRootPart then
													v418(HumanoidRootPart.CFrame * CFrame.new(0, 0, 6))
												else
													v359("Teleport", "Killer not found.", 3)
												end
											end)
											Teleport:AddButton("TP: Closest Survivor", function()
												local v837 = v677(math.huge)
												local HumanoidRootPart = v837 and v837:FindFirstChild("HumanoidRootPart")

												if HumanoidRootPart then
													v418(v420(HumanoidRootPart.Position + HumanoidRootPart.CFrame.LookVector * -4, HumanoidRootPart.Position))
												else
													v359("Teleport", "No survivor found.", 3)
												end
											end)
											Teleport:AddButton("TP: Escape Zone", function()
												local value = select(1, v396("EscapePart", math.huge))

												if value then
													v418(CFrame.new(value.Position + Vector3.new(0, 3, 0)))
												else
													v359("Teleport", "The escape zone is not open yet.", 3)
												end
											end)

											local Misc = NX.card("Misc", "Server")

											Misc:AddButton("Rejoin This Server", v805)
											Misc:AddButton("Hop To New Server", v795)
											Misc:AddButton("Copy Server ID", function()
												local setclipboard_ = setclipboard or toclipboard

												if type(setclipboard_) == "function" and pcall(setclipboard_, tostring(game.JobId)) then
													v359("Server", "Server ID copied.", 3)
												else
													v359("Server", tostring(game.JobId), 6)
												end
											end)

											local Misc2 = NX.card("Misc", "FPS & AFK")

											t44.FpsCap = Misc2:AddSlider("FPS Limit (0 = Off)", 0, 240, 0, function(p224)
												t27.FpsCap = p224

												if type(setfpscap) ~= "function" then
													return
												end

												if p224 > 0 then
													t39.fpsSet = true
													pcall(setfpscap, p224)
												elseif t39.fpsSet then
													t39.fpsSet = false
													pcall(setfpscap, 0)
												end
											end, {
												Flag = "NX_FpsCap"
											})
											v780(Misc2, "AntiAfk", "Anti Idle Kick")
										end,
										home = function(p225)
											u698 = p225:Paragraph({
												Title = "Round Tracker",
												Desc = "Waiting for a match..."
											})
										end
									}
									table.insert(NX.unloadHooks, function()
										if u349 then
											return
										end

										u349 = true
										pcall(v515)
										pcall(v618)
										pcall(v646)
										pcall(v462)
										pcall(v774)
										pcall(v478)
										pcall(v806, false)
										t27.JumpPower = 0
										t27.NoClip = false
										pcall(v767)
										t27.NoBlind = false
										pcall(v695)
										pcall(function()
											Folder:Destroy()
										end)

										for _, v in ipairs(t28) do
											pcall(function()
												v:Disconnect()
											end)
										end

										for _, v in ipairs(t29) do
											if v ~= coroutine.running() then
												pcall(task.cancel, v)
											end
										end
									end)
									table.insert(NX.panicHooks, function()
										pcall(v515)
										pcall(v618)
										pcall(v646)
										pcall(v462)
										pcall(v774)
										pcall(v789)
									end)
									NX.homeExtra = t40.home
									v351(Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
										if Workspace.CurrentCamera then
											CurrentCamera = Workspace.CurrentCamera
										end
									end))
									v351(RunService.RenderStepped:Connect(function(dt)
										if u349 or not NX.alive then
											return
										end

										if t27.AutoSkillCheck then
											pcall(v567, dt)
										end

										pcall(v754)

										if t27.JumpPower > 0 or t42.jump ~= nil then
											pcall(v767)
										end

										if t27.KillerAutoFace then
											pcall(v687)
										end

										if t27.KillerChase then
											pcall(v746)
										end

										if t27.NoClip then
											pcall(v770)
										end
									end))
									v351(UserInputService.JumpRequest:Connect(function()
										if t27.InfiniteJump then
											if NX.alive then
												local v847 = v363()

												if v847 then
													v847:ChangeState(Enum.HumanoidStateType.Jumping)
												end
											end
										end
									end))
									v351(LocalPlayer.Idled:Connect(function()
										if t27.AntiAfk and VirtualInputManager and NX.alive then
											pcall(function()
												VirtualInputManager:SendMouseMoveEvent(math.random(50, 200), math.random(50, 200), game)
											end)
											pcall(function()
												local VirtualUser = game:GetService("VirtualUser")

												VirtualUser:CaptureController()
												VirtualUser:ClickButton2(Vector2.new())
											end)
										end
									end))
									v351(LocalPlayer.CharacterAdded:Connect(function()
										task.wait(1.5)

										if u349 then
											return
										end

										t35.point = nil
										t36.target = nil
										t37.point = nil
										t43 = {}
										t42.jump = nil
										t32 = nil

										for k in pairs(t30) do
											t30[k] = nil
										end

										v559()
										v767()

										if t27.NoBlind then
											v695()
										end

										if t27.NoShake then
											v812(true)
										end

										if t27.FreeCam then
											v464()
										end
									end))
									v351(LocalPlayer:GetAttributeChangedSignal("platform"):Connect(function()
										u345 = v344()
									end))
									v352(function()
										return 1 / math.clamp(t27.EspRate, 2, 30)
									end, v479)
									v352(0.35, v521)
									v352(0.4, v620)
									v352(0.4, v648)
									v352(0.5, v638)
									v352(0.6, v654)
									v352(0.2, function()
										if t27.AutoVault or t27.AutoPalletDrop or t27.AutoPalletSlide then
											v658()
										end

										if t27.RevealInvisible then
											v472()
										end
									end)
									v352(1, function()
										v674()

										if t27.NoShake then
											v812(true)
										end

										if t27.NoBlind then
											v695()
										end
									end)
									v352(function()
										return t27.SelfUnhookInterval
									end, v644)
									v352(0.15, v686)
									v352(0.3, v688)
									v352(0.3, v689)
									v352(0.35, v690)
									v352(0.35, v691)
									v352(0.4, v692)
									v352(0.25, function()
										v694()
										v452()
									end)
									v352(1.5, function()
										v457()
										v458()

										if t27.AutoTracker and v368() then
											v377("Items/Tracker/active", true)
										end
									end)
									v352(1, function()
										if t27.KillerAutoPower or t27.KillerAutoSecondary then
											v693()
											task.wait(math.max(0, t27.KillerPowerInterval - 1))
										end
									end)
									v352(1.5, function()
										local v850 = v414()

										if u698 then
											local Generator = v387("Generator")
											local n10 = 0
											local v853 = #Generator
											local n11 = 0

											for _, v in ipairs(Generator) do
												local attribute = v:GetAttribute("RepairProgress") or 0

												n11 += attribute

												if attribute >= 100 then
													n10 += 1
												end
											end

											local n12 = 0
											local n13 = 0

											for _, v in ipairs(v409(true)) do
												local Humanoid = v:FindFirstChildOfClass("Humanoid")

												if Humanoid and Humanoid.Health > 0 then
													n12 += 1
												end

												if v:GetAttribute("IsHooked") then
													n13 += 1
												end
											end

											local v863

											if v853 == 0 and n12 == 0 then
												v863 = "Team: " .. v367() .. "\nWaiting for a match..."
											else
												v863 = string.format([[Team: %s
Generators: %d/%d done (avg %.0f%%)
Survivors alive: %d (on hook: %d)
Killer distance: %s]], v367(), n10, v853, v853 > 0 and n11 / v853 or 0, n12, n13, v850 == math.huge and "-" or math.floor(v850) .. " studs")
											end

											v787(u698, v863)
										end

										local v864 = v360()

										if liveKillerInfo and v864 and v369() then
											local v865, v866 = v677(math.huge)

											v787(liveKillerInfo, string.format([[Bloodlust: %s
Terror radius: %s
Hooks used: %s
Carrying: %s
Closest survivor: %s]], tostring(v864:GetAttribute("BloodLust") or 0), tostring(v864:GetAttribute("TerrorRadius") or 0), tostring(v864:GetAttribute("HookCount") or 0), v864:GetAttribute("IsCarrying") == true and "Yes" or "No", v865 and math.floor(v866) .. " studs" or "none"))
										end

										if t27.KillerWarning and v368() and v850 <= t27.WarningDistance and os.clock() - t39.warnAt >= 6 then
											t39.warnAt = os.clock()
											v359("Killer Close", "The killer is " .. math.floor(v850) .. " studs away!", 3)
										end
									end)
									v352(1, function()
										if not skillCheckStats then
											return
										end

										v787(skillCheckStats, string.format([[Seen: %d   Hit: %d   Confirmed: %d
Last method: %s
Last timing: %s]], t38.seen, t38.attempts, t38.validated or 0, t38.lastMethod or "none", t38.lastInfo))
									end)
								end

								v559()
								v611()

								return t40
							end

							do
								spilled.v323.NX.Engine = v332()
							end

							spilled.v323.NX.Engine.early()
							spilled.Players = game:GetService("Players")
							spilled.LocalPlayer = spilled.Players.LocalPlayer
							spilled.RunService = game:GetService("RunService")
							spilled.UserInputService = game:GetService("UserInputService")
							spilled.VirtualInputManager = game:GetService("VirtualInputManager")
							GuiService = game:GetService("GuiService")
							spilled.ReplicatedStorage = game:GetService("ReplicatedStorage")
							spilled.CoreGui = game:GetService("CoreGui")
							spilled.PlayerGui = spilled.LocalPlayer:WaitForChild("PlayerGui")
							spilled.CollectionService = game:GetService("CollectionService")
							spilled.HttpService = game:GetService("HttpService")
							game:GetService("TeleportService")

							do
								local TweenService = game:GetService("TweenService")

								_G.Neox = {}
								_G.Neox.AntiBlindEnabled = false
								_G.Neox.GotBlindedRemote = nil
								_G.Neox.NoSlowdownEnabled = false
								_G.Neox.BypassLeapEnabled = false
								_G.Neox.InfAbyssalEnabled = false
								_G.Neox.KILLER_SilentAimFlask = false
								_G.Neox.KILLER_FlaskLaser = false
								_G.Neox.NEX_CureFlaskLaserThread = nil
								_G.Neox.NEX_CureFlaskLaserPart = nil
								_G.Neox.InfiniteLungeEnabled = false

								local t46 = {
									["122812055447896"] = "Veil lunge",
									["133963973694098"] = "Mayers Basic",
									["117042998468241"] = "Mayers lunge",
									["135002183282873"] = "cure lunge",
									["121216847022485"] = "cure Basic",
									["132817836308238"] = "Jeff Basic",
									["129784271201071"] = "Jeff lunge",
									["82666958311998"] = "Jeff Frenzy",
									["78432063483146"] = "Abyssal Basic",
									["118907603246885"] = "Abyssal lunge",
									["139369275981139"] = "Jason Basic",
									["110355011987939"] = "Jason lunge",
									["111920872708571"] = "Masked Basic",
									["105374834496520"] = "Masked lunge",
									["138720291317243"] = "Masked Tony",
									["106871536134254"] = "Masked Alex",
									["130593238885843"] = "Masked Cobra",
									["115244153053858"] = "Masked Cobra lunge",
									["74968262036854"] = "Hidden Basic",
									["113255068724446"] = "Hidden lunge",
									["98163597193511"] = "Hidden S1",
									["80411309607666"] = "Abyssal S1"
								}

								_G.Neox.ParryConfig = {
									AutoParry = false,
									ParrySafety = false,
									ParryAggressive = false,
									ParryCircle = true,
									ParryRadius = 15,
									ParryFace = 0.7,
									AutoCrouch = false,
									Ignored_Skills = {}
								}
								_G.Neox.ParryV2 = {
									Enabled = false,
									SafetyParry = false,
									Mode = "Legit",
									Trigger = "Remote",
									Range = 12,
									KillerFace = 0.6,
									ShowCircle = true,
									IsOnCooldown = false,
									IsResolving = false,
									CooldownToken = 0,
									CooldownThread = nil,
									Attached = {},
									Gradients = {},
									Icon = nil,
									LockConnection = nil,
									ParryTrack = nil,
									RangeAdornment = nil,
									BtnCache = nil
								}
								_G.Neox.ParryV2Anim = {
									Default = "rbxassetid://109133187196613",
									Shield = "rbxassetid://75939529748815",
									Robot = "rbxassetid://126894569253341",
									Katana = "rbxassetid://127096285501517",
									Fish = "rbxassetid://123307242865945",
									Watcher = "rbxassetid://81793464499285",
									Enten = "rbxassetid://127096285501517",
									BloodShield = "rbxassetid://75939529748815",
									Fih = "rbxassetid://123307242865945",
									Feedbacker = "rbxassetid://126894569253341",
									StopWatch = "rbxassetid://81793464499285"
								}
								_G.Neox.ParryV2AttackAnims = {
									["rbxassetid://78432063483146"] = true,
									["rbxassetid://121216847022485"] = true,
									["rbxassetid://74968262036854"] = true,
									["rbxassetid://132817836308238"] = true,
									["rbxassetid://82666958311998"] = true,
									["rbxassetid://111920872708571"] = true,
									["rbxassetid://106871536134254"] = true,
									["rbxassetid://109402730355822"] = true,
									["rbxassetid://130593238885843"] = true,
									["rbxassetid://138720291317243"] = true,
									["rbxassetid://139369275981139"] = true,
									["rbxassetid://133963973694098"] = true,
									["rbxassetid://78935059863801"] = true,
									["rbxassetid://118907603246885"] = true,
									["rbxassetid://135002183282873"] = true,
									["rbxassetid://113255068724446"] = true,
									["rbxassetid://129784271201071"] = true,
									["rbxassetid://105374834496520"] = true,
									["rbxassetid://117070354890871"] = true,
									["rbxassetid://115244153053858"] = true,
									["rbxassetid://110355011987939"] = true,
									["rbxassetid://117042998468241"] = true,
									["rbxassetid://122812055447896"] = true
								}
								_G.Neox._V2RayParams = RaycastParams.new()
								_G.Neox._V2RayParams.FilterType = Enum.RaycastFilterType.Exclude
								_G.Neox._V2ParryRangeRay = RaycastParams.new()
								_G.Neox._V2ParryRangeRay.FilterType = Enum.RaycastFilterType.Exclude
								_G.Neox._V2ParryLastRadius = -1
								_G.Neox._V2ParryLastRoot = nil
								_G.Neox.AttachedParry = {}

								if not _G.Neox.State then
									_G.Neox.State = {}
								end

								_G.Neox.State.ParryCooldown = false
								_G.Neox.State.ParryCooldownTime = 60
								_G.Neox.State.AutoParryAdornment = nil
								_G.Neox.State.ParryCooldownThread = nil
								_G.Neox.AutoParryCustom = {
									Gui = nil,
									IsActive = false,
									GuiVisible = false
								}

								local ParryHUD_ = _G.Neox.ParryHUD
								local v870 = ParryHUD_

								if not ParryHUD_ then
									local t47 = {}

									v870 = t47
									t47.gradients = {}
									t47.icon = nil
									t47.rescanConn = nil
									t47.cachedIconColor = nil
								end

								_G.Neox.ParryHUD = v870
								ParryHUD = _G.Neox.ParryHUD
								IsDowned = function(p226)
									if p226 then
										return p226:GetAttribute("Knocked") == true or p226:GetAttribute("IsHooked") == true
									end

									return false
								end
								IsKiller = function(p227)
									return p227 and p227.Team and p227.Team.Name == "Killer"
								end
								TriggerCrouch = function()
									pcall(function()
										local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")

										for match in string.gmatch("Survivor-mob.Controls.crouch.icon", "[^%.]+") do
											PlayerGui = PlayerGui and PlayerGui:FindFirstChild(match)
										end

										if not PlayerGui or not PlayerGui:IsA("GuiObject") or not PlayerGui.Visible or not PlayerGui.Parent then
											spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
											task.wait(1.4)
											spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)

											return
										end

										if PlayerGui.Parent:IsA("GuiButton") then
											local Parent = PlayerGui.Parent

											if spilled.UserInputService.TouchEnabled and type(firesignal) == "function" then
												firesignal(Parent.MouseButton1Click)
												task.wait(1.4)
												firesignal(Parent.MouseButton1Click)
											else
												spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
												task.wait(1.4)
												spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
											end
										else
											spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
											task.wait(1.4)
											spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
										end
									end)
								end
								IsSafeToParry = function(p228)
									if not _G.Neox.ParryConfig.ParrySafety then
										return true
									end

									if not p228 then
										return false
									end

									local CheckInterractable = p228:FindFirstChild("CheckInterractable")

									if CheckInterractable then
										if CheckInterractable:GetAttribute("isVaulting") == true then
											return false
										end

										if CheckInterractable:GetAttribute("isRepairing") == true then
											return false
										end

										if CheckInterractable:GetAttribute("isUnhooking") == true then
											return false
										end

										if CheckInterractable:GetAttribute("isHealing") == true then
											return false
										end

										if CheckInterractable:GetAttribute("isSliding") == true then
											return false
										end
									end

									return true
								end
								tapMobileParryButton = function()
									local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")

									if not PlayerGui then
										return
									end

									local SurvivorMob = PlayerGui:FindFirstChild("Survivor-mob")
									local GuiMob = SurvivorMob and SurvivorMob:FindFirstChild("Controls") and SurvivorMob.Controls:FindFirstChild("Gui-mob")

									if GuiMob and GuiMob.Visible then
										if firesignal then
											pcall(function()
												firesignal(GuiMob.MouseButton1Down)
												task.wait(0.01)
												firesignal(GuiMob.MouseButton1Up)
											end)
										end
									else
										pcall(function()
											if mouse2click then
												mouse2click()

												return
											end

											if mouse2press and mouse2release then
												mouse2press()
												task.wait(0.01)
												mouse2release()

												return
											end

											spilled.VirtualInputManager:SendMouseButtonEvent(0, 0, 1, true, game, 0)
											task.wait(0.01)
											spilled.VirtualInputManager:SendMouseButtonEvent(0, 0, 1, false, game, 0)
										end)
									end
								end
								ExecuteParry = function()
									if _G.Neox.State.ParryCooldown then
										return
									end

									local Remotes = spilled.ReplicatedStorage:FindFirstChild("Remotes")
									local Items = Remotes and Remotes:FindFirstChild("Items")
									local ParryingDagger = Items and Items:FindFirstChild("Parrying Dagger")
									local parry = ParryingDagger and ParryingDagger:FindFirstChild("parry")

									if parry then
										for i = 1, 8 do
											parry:FireServer()
										end
									end

									task.spawn(tapMobileParryButton)
								end
								ParryHUD.Scan = function()
									local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")

									if not PlayerGui then
										return false
									end

									table.clear(ParryHUD.gradients)
									ParryHUD.icon = nil

									for _, v in ipairs({
										"Survivor",
										"Survivor-con"
									}) do
										local v887 = PlayerGui:FindFirstChild(v)

										if v887 then
											local Gen = v887:FindFirstChild("Gen")
											local ItemFrame = Gen and Gen:FindFirstChild("ItemFrame")

											if ItemFrame then
												local Gui = ItemFrame:FindFirstChild("Gui")
												local Bar = Gui and Gui:FindFirstChild("Bar")
												local UIGradient = Bar and Bar:FindFirstChild("UIGradient")

												if UIGradient then
													table.insert(ParryHUD.gradients, UIGradient)
												end

												local icon = ItemFrame:FindFirstChild("icon")

												if icon then
													ParryHUD.icon = icon
												end
											end
										end
									end

									local SurvivorMob = PlayerGui:FindFirstChild("Survivor-mob")
									local Controls = SurvivorMob and SurvivorMob:FindFirstChild("Controls")

									if Controls then
										for _, child in ipairs(Controls:GetChildren()) do
											if child:IsA("ImageButton") and child.Name == "Gui-mob" then
												local Bar = child:FindFirstChild("Bar")
												local UIGradient = Bar and Bar:FindFirstChild("UIGradient")

												if UIGradient then
													table.insert(ParryHUD.gradients, UIGradient)
												end
											end
										end
									end

									return #ParryHUD.gradients > 0 or ParryHUD.icon ~= nil
								end
								ParryHUD.SetColor = function(p229)
									if not (#ParryHUD.gradients ~= 0 or ParryHUD.icon) then
										ParryHUD.Scan()
									end

									ParryHUD.cachedIconColor = p229

									for _, gradient in ipairs(ParryHUD.gradients) do
										if gradient and gradient.Parent and gradient.Parent.Parent then
											local icon = gradient.Parent.Parent:FindFirstChild("icon")

											if icon then
												icon.ImageColor3 = p229
											end

											local Gui = gradient.Parent.Parent:FindFirstChild("Gui")

											if Gui then
												Gui.ImageColor3 = p229
											end
										end
									end

									if ParryHUD.icon then
										ParryHUD.icon.ImageColor3 = p229
									end
								end
								ParryHUD.Tween = function(p230)
									if #ParryHUD.gradients == 0 then
										ParryHUD.Scan()
									end

									for _, gradient in ipairs(ParryHUD.gradients) do
										if gradient and gradient.Parent then
											gradient.Offset = Vector2.new(0, 0.75)

											local tween = TweenService:Create(gradient, TweenInfo.new(p230, Enum.EasingStyle.Linear), {
												Offset = Vector2.new(0, 0.25)
											})

											tween:Play()
											tween.Completed:Connect(function()
												if not _G.Neox.State.ParryCooldown then
													ParryHUD.SetColor(Color3.fromRGB(255, 255, 255))
												end
											end)
										end
									end
								end
								ParryHUD.Reset = function()
									ParryHUD.SetColor(Color3.fromRGB(255, 255, 255))

									for _, gradient in ipairs(ParryHUD.gradients) do
										if gradient and gradient.Parent then
											gradient.Offset = Vector2.new(0, 0.25)
										end
									end
								end
								ParryHUD.SetupWatcher = function()
									if ParryHUD.rescanConn then
										ParryHUD.rescanConn:Disconnect()
									end

									local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")

									if not PlayerGui then
										return
									end

									ParryHUD.rescanConn = PlayerGui.ChildAdded:Connect(function(child)
										local Name = child.Name

										if Name == "Survivor" or Name == "Survivor-con" or Name == "Survivor-mob" then
											task.wait(0.3)
											ParryHUD.Scan()

											if _G.Neox.State.ParryCooldown and ParryHUD.cachedIconColor then
												ParryHUD.SetColor(ParryHUD.cachedIconColor)
											end
										end
									end)
									task.spawn(function()
										local n14 = 0

										while n14 < 10 and not ParryHUD.Scan() do
											task.wait(0.5)
											n14 += 0.5
										end
									end)
								end
								ParryHUD.SetupWatcher()
								spilled.LocalPlayer.CharacterAdded:Connect(function()
									task.wait(1.5)
									ParryHUD.Scan()

									if _G.Neox.State.ParryCooldown and ParryHUD.cachedIconColor then
										ParryHUD.SetColor(ParryHUD.cachedIconColor)
									end
								end)
								ListenToParryResult = function()
									task.spawn(function()
										local Remotes = spilled.ReplicatedStorage:WaitForChild("Remotes", 5)
										local ParryingDagger = Remotes and Remotes:WaitForChild("Items", 5):WaitForChild("Parrying Dagger", 5)
										local parryResult = ParryingDagger and ParryingDagger:WaitForChild("parryResult", 5)

										if parryResult then
											parryResult.OnClientEvent:Connect(function(p231, p232)
												local v915 = tonumber(p232) or p231 == true and 90 or 60

												_G.Neox.State.ParryCooldown = true

												if _G.Neox.State.ParryCooldownThread then
													task.cancel(_G.Neox.State.ParryCooldownThread)
												end

												ParryHUD.SetColor(Color3.fromRGB(77, 77, 77))
												ParryHUD.Tween(v915)
												_G.Neox.State.ParryCooldownThread = task.delay(v915, function()
													_G.Neox.State.ParryCooldown = false
													ParryHUD.SetColor(Color3.fromRGB(255, 255, 255))
												end)
											end)
										end
									end)
								end
								ListenToParryResult()
								IsInKillerPOV = function(p233, p234, p235)
									if not p233 or not p234 then
										return false
									end

									local v916 = p234.Position - p233.Position
									local vector3 = Vector3.new(v916.X, 0, v916.Z)

									if vector3.Magnitude < 0.15 then
										return true
									end

									local vector32 = Vector3.new(p233.CFrame.LookVector.X, 0, p233.CFrame.LookVector.Z)

									if vector32.Magnitude < 0.05 then
										return false
									end

									return (p235 or 0.35) <= vector32.Unit:Dot(vector3.Unit)
								end
								AttachParrySensor = function(p236)
									if not p236 or _G.Neox.AttachedParry[p236] then
										return
									end

									_G.Neox.AttachedParry[p236] = true

									local Humanoid = p236:WaitForChild("Humanoid", 5)

									if not Humanoid then
										return
									end

									local Animator = Humanoid:FindFirstChildOfClass("Animator") or Humanoid:WaitForChild("Animator", 5)

									if not Animator then
										return
									end

									Humanoid.ChildAdded:Connect(function(child)
										if child:IsA("Animator") then
											_G.Neox.AttachedParry[p236] = nil
											AttachParrySensor(p236)
										end
									end)
									p236.AncestryChanged:Connect(function(child, parent)
										if not parent then
											_G.Neox.AttachedParry[p236] = nil
										end
									end)
									Animator.AnimationPlayed:Connect(function(p237)
										local match = (p237.Animation and p237.Animation.AnimationId or ""):match("%d+")
										local v922 = t46[match]

										if not v922 then
											return
										end

										if match == "80411309607666" and _G.Neox.ParryConfig.AutoCrouch then
											local Character = spilled.LocalPlayer.Character

											if IsDowned(Character) then
												return
											end

											local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
											local HumanoidRootPart2 = p236:FindFirstChild("HumanoidRootPart")

											if HumanoidRootPart and HumanoidRootPart2 and (HumanoidRootPart.Position - HumanoidRootPart2.Position).Magnitude <= 40 then
												TriggerCrouch()
											end

											return
										end

										if not _G.Neox.ParryConfig.AutoParry then
											return
										end

										if _G.Neox.State.ParryCooldown then
											return
										end

										if _G.Neox.ParryConfig.Ignored_Skills and _G.Neox.ParryConfig.Ignored_Skills[v922] then
											return
										end

										local Character = spilled.LocalPlayer.Character

										if not IsDowned(Character) then
											if IsSafeToParry(Character) then
												local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
												local HumanoidRootPart2 = p236:FindFirstChild("HumanoidRootPart")

												if not HumanoidRootPart or not HumanoidRootPart2 then
													return
												end

												local Magnitude = (HumanoidRootPart.Position - HumanoidRootPart2.Position).Magnitude
												local ParryFace = _G.Neox.ParryConfig.ParryFace

												if ParryFace < 0.2 then
													ParryFace = 0.35
												end

												if _G.Neox.ParryConfig.ParryAggressive then
													if _G.Neox.ParryConfig.ParryRadius + 5 < Magnitude then
														return
													end

													local function v931()
														if _G.Neox.State.ParryCooldown or IsDowned(Character) then
															return true
														end

														if HumanoidRootPart and HumanoidRootPart2 and HumanoidRootPart.Parent then
															if HumanoidRootPart2.Parent then
																if (HumanoidRootPart.Position - HumanoidRootPart2.Position).Magnitude > 12 or not IsInKillerPOV(HumanoidRootPart2, HumanoidRootPart, ParryFace) then
																	return false
																end

																ExecuteParry()

																return true
															end
														end

														return true
													end

													if v931() then
														return
													end

													local connection
													local now = os.clock()

													connection = spilled.RunService.Heartbeat:Connect(function()
														if (os.clock() - now >= 0.85 or v931()) and connection then
															connection:Disconnect()
														end
													end)
												else
													local v934 = _G.Neox.ParryConfig.ParryRadius + 2

													if _G.Neox.ParryConfig.ParryRadius + 6 < Magnitude then
														return
													end

													if Magnitude <= v934 and IsInKillerPOV(HumanoidRootPart2, HumanoidRootPart, ParryFace) then
														ExecuteParry()

														return
													end

													local now = os.clock()
													local connection

													connection = spilled.RunService.Heartbeat:Connect(function()
														if os.clock() - now < 0.28 and not _G.Neox.State.ParryCooldown and HumanoidRootPart and HumanoidRootPart2 and HumanoidRootPart.Parent and HumanoidRootPart2.Parent and not IsDowned(Character) then
															if (HumanoidRootPart.Position - HumanoidRootPart2.Position).Magnitude <= v934 and IsInKillerPOV(HumanoidRootPart2, HumanoidRootPart, ParryFace) then
																ExecuteParry()

																if connection then
																	connection:Disconnect()
																end
															end

															return
														end

														if connection then
															connection:Disconnect()
														end
													end)
												end

												return
											end
										end
									end)
								end
								TryAttachParry = function(p238)
									if p238 ~= spilled.LocalPlayer and IsKiller(p238) and p238.Character then
										AttachParrySensor(p238.Character)
									end
								end
								SetupPlayerParry = function(p239)
									if p239 == spilled.LocalPlayer then
										return
									end

									p239.CharacterAdded:Connect(function()
										TryAttachParry(p239)
									end)
									p239:GetPropertyChangedSignal("Team"):Connect(function()
										TryAttachParry(p239)
									end)

									if p239.Character then
										TryAttachParry(p239)
									end
								end

								for _, player in ipairs(spilled.Players:GetPlayers()) do
									SetupPlayerParry(player)
								end

								spilled.Players.PlayerAdded:Connect(SetupPlayerParry)
								V2_HasParryingDagger = function()
									local Character = spilled.LocalPlayer.Character

									if not Character then
										return false
									end

									if Character:FindFirstChild("Parrying Dagger") then
										return true
									end

									for _, child in ipairs(Character:GetChildren()) do
										if child.Name == "Parrying Dagger" and (child:IsA("Tool") or child:IsA("Accessory") or child:IsA("Model")) then
											return true
										end
									end

									return false
								end
								V2_IsBusy = function()
									local Character = spilled.LocalPlayer.Character

									if not Character then
										return true
									end

									if spilled.LocalPlayer:GetAttribute("IsDead") then
										return true
									end

									if Character:GetAttribute("IsCarried") then
										return true
									end

									if Character:GetAttribute("IsHooked") then
										return true
									end

									local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

									if HumanoidRootPart and spilled.CollectionService:HasTag(HumanoidRootPart, "doing action") then
										return true
									end

									if IsDowned(Character) then
										return true
									end

									local CheckInterractable = Character:FindFirstChild("CheckInterractable")

									if CheckInterractable then
										if CheckInterractable:GetAttribute("isVaulting") then
											return true
										end

										if CheckInterractable:GetAttribute("isSliding") then
											return true
										end

										if CheckInterractable:GetAttribute("isDroppingPallet") then
											return true
										end

										if CheckInterractable:GetAttribute("isRepairing") then
											return true
										end

										if CheckInterractable:GetAttribute("isHealing") then
											return true
										end

										if CheckInterractable:GetAttribute("isUnhooking") then
											return true
										end

										if CheckInterractable:GetAttribute("isExiting") then
											return true
										end
									end

									return false
								end
								V2_IsLowHealth = function()
									local Character = spilled.LocalPlayer.Character
									local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

									if Humanoid then
										return Humanoid.Health < Humanoid.MaxHealth * 0.5
									end

									return true
								end
								V2_CanParry = function()
									local ParryV2 = _G.Neox.ParryV2

									if not ParryV2.Enabled then
										return false
									end

									if not V2_HasParryingDagger() then
										return false
									end

									if ParryV2.IsOnCooldown then
										return false
									end

									if ParryV2.IsResolving then
										return false
									end

									if ParryV2.SafetyParry and V2_IsBusy() then
										return false
									end

									if V2_IsLowHealth() then
										return false
									end

									return true
								end
								V2_HasLOS = function(p240)
									local Character = spilled.LocalPlayer.Character
									local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
									local HumanoidRootPart2 = p240 and p240:FindFirstChild("HumanoidRootPart")

									if not HumanoidRootPart or not HumanoidRootPart2 then
										return false
									end

									local Position = HumanoidRootPart2.Position
									local v952 = HumanoidRootPart.Position - Position
									local Magnitude = v952.Magnitude

									if Magnitude < 0.1 then
										return true
									end

									_G.Neox._V2RayParams.FilterDescendantsInstances = {
										p240,
										Character
									}

									local v954

									if workspace:Raycast(Position, v952.Unit * Magnitude, _G.Neox._V2RayParams) then
										v954 = false
									else
										v954 = true
									end

									return v954
								end
								V2_IsBtnValid = function(p241)
									if not p241 or not p241.Parent then
										return false
									end

									local ok, result = pcall(function()
										if not p241:IsA("GuiButton") and not p241:IsA("ImageButton") and not p241:IsA("TextButton") then
											return false
										end

										if p241.Visible == false then
											return false
										end

										if p241.AbsoluteSize.X < 4 or p241.AbsoluteSize.Y < 4 then
											return false
										end

										local Parent = p241.Parent
										local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")

										while Parent and Parent ~= PlayerGui do
											if Parent:IsA("GuiObject") and Parent.Visible == false then
												return false
											end

											Parent = Parent.Parent
										end

										return true
									end)
									local v959 = ok and result == true

									return v959
								end
								V2_FindParryButton = function()
									local ParryV2 = _G.Neox.ParryV2

									if ParryV2.BtnCache and V2_IsBtnValid(ParryV2.BtnCache) then
										return ParryV2.BtnCache
									end

									local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")

									if not PlayerGui then
										return nil
									end

									local v962, v963, v964 = ipairs({
										{
											"Survivor-mob",
											"Controls",
											"Gui-mob"
										},
										{
											"SurvivorMob",
											"Controls",
											"GuiMob"
										},
										{
											"Survivor-mob",
											"Controls",
											"GuiMob"
										}
									})
									local v965 = v964
									local v966 = v962
									local v967 = v963
									local v968

									repeat
										local v969, v970 = v966(v967, v965)

										if v969 == nil then
											return nil
										end

										v968 = PlayerGui

										for _, v in ipairs(v970) do
											v968 = v968 and v968:FindFirstChild(v)
										end

										v965 = v969
									until v968 and V2_IsBtnValid(v968)

									ParryV2.BtnCache = v968

									return v968
								end
								V2_TriggerByButton = function()
									local v973 = V2_FindParryButton()

									if not v973 then
										pcall(function()
											local mouseLocation = spilled.UserInputService:GetMouseLocation()

											spilled.VirtualInputManager:SendMouseButtonEvent(mouseLocation.X, mouseLocation.Y, 1, true, game, 0)
											task.delay(0.06, function()
												local mouseLocation2 = spilled.UserInputService:GetMouseLocation()

												spilled.VirtualInputManager:SendMouseButtonEvent(mouseLocation2.X, mouseLocation2.Y, 1, false, game, 0)
											end)
										end)

										return false
									end

									pcall(function()
										if type(firesignal) == "function" then
											firesignal(v973.MouseButton1Down)
											task.delay(0.06, function()
												pcall(function()
													firesignal(v973.MouseButton1Up)

													if v973.MouseButton1Click then
														firesignal(v973.MouseButton1Click)
													end
												end)
											end)
										else
											local AbsolutePosition = v973.AbsolutePosition
											local AbsoluteSize = v973.AbsoluteSize
											local guiInset = GuiService:GetGuiInset()
											local v979 = AbsolutePosition.X + AbsoluteSize.X / 2 + guiInset.X
											local v980 = AbsolutePosition.Y + AbsoluteSize.Y / 2 + guiInset.Y
											local v981 = 9901 + math.random(1, 400)

											spilled.VirtualInputManager:SendTouchEvent(v981, 0, v979, v980)
											task.delay(0.06, function()
												pcall(function()
													spilled.VirtualInputManager:SendTouchEvent(v981, 2, v979, v980)
												end)
											end)
										end
									end)

									return true
								end
								V2_SetIconsColor = function(p242)
									local ParryV2 = _G.Neox.ParryV2

									if #ParryV2.Gradients == 0 then
										if ParryHUD and ParryHUD.Scan then
											ParryHUD.Scan()
										end

										ParryV2.Gradients = ParryHUD and ParryHUD.gradients or {}
										ParryV2.Icon = ParryHUD and ParryHUD.icon or nil
									end

									for _, gradient in ipairs(ParryV2.Gradients) do
										if gradient and gradient.Parent and gradient.Parent.Parent then
											local icon = gradient.Parent.Parent:FindFirstChild("icon")

											if icon then
												icon.ImageColor3 = p242
											end

											local Gui = gradient.Parent.Parent:FindFirstChild("Gui")

											if Gui then
												Gui.ImageColor3 = p242
											end
										end
									end

									if ParryV2.Icon then
										ParryV2.Icon.ImageColor3 = p242
									end
								end
								V2_PlayCooldownTween = function(p243)
									local ParryV2 = _G.Neox.ParryV2

									if #ParryV2.Gradients == 0 then
										if ParryHUD and ParryHUD.Scan then
											ParryHUD.Scan()
										end

										ParryV2.Gradients = ParryHUD and ParryHUD.gradients or {}
									end

									for _, gradient in ipairs(ParryV2.Gradients) do
										if gradient and gradient.Parent then
											gradient.Offset = Vector2.new(0, 0.75)

											local tween = TweenService:Create(gradient, TweenInfo.new(p243, Enum.EasingStyle.Linear), {
												Offset = Vector2.new(0, 0.25)
											})

											tween:Play()
											tween.Completed:Connect(function()
												if not ParryV2.IsOnCooldown then
													V2_SetIconsColor(Color3.fromRGB(255, 255, 255))
												end
											end)
										end
									end
								end
								V2_StartCooldown = function(p244)
									local ParryV2 = _G.Neox.ParryV2

									ParryV2.CooldownToken += 1

									local CooldownToken = ParryV2.CooldownToken

									ParryV2.IsResolving = false
									ParryV2.IsOnCooldown = true
									V2_SetIconsColor(Color3.fromRGB(77, 77, 77))
									V2_PlayCooldownTween(p244)

									if ParryV2.CooldownThread then
										task.cancel(ParryV2.CooldownThread)
									end

									ParryV2.CooldownThread = task.delay(p244, function()
										if ParryV2.CooldownToken == CooldownToken then
											ParryV2.IsOnCooldown = false
											V2_SetIconsColor(Color3.fromRGB(255, 255, 255))
											ParryV2.CooldownThread = nil
										end
									end)
								end
								V2_ResetCooldown = function()
									local ParryV2 = _G.Neox.ParryV2

									if ParryV2.CooldownThread then
										task.cancel(ParryV2.CooldownThread)
										ParryV2.CooldownThread = nil
									end

									ParryV2.IsOnCooldown = false
									ParryV2.IsResolving = false
									V2_SetIconsColor(Color3.fromRGB(255, 255, 255))
								end
								V2_FaceLookDirection = function()
									if not workspace.CurrentCamera then
										return
									end

									local HumanoidRootPart = spilled.LocalPlayer.Character and spilled.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

									if not HumanoidRootPart or not HumanoidRootPart.Parent then
										return
									end

									local Humanoid = spilled.LocalPlayer.Character and spilled.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
									local LookVector = workspace.CurrentCamera.CFrame.LookVector
									local vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)

									if vector3.Magnitude <= 0 then
										return
									end

									local cFrame = CFrame.new(HumanoidRootPart.Position, HumanoidRootPart.Position + vector3.Unit)

									TweenService:Create(HumanoidRootPart, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
										CFrame = cFrame
									}):Play()

									if Humanoid then
										Humanoid.AutoRotate = false
									end

									local ParryV2 = _G.Neox.ParryV2

									if ParryV2.LockConnection then
										ParryV2.LockConnection:Disconnect()
									end

									local now = tick()

									ParryV2.LockConnection = spilled.RunService.Heartbeat:Connect(function()
										if tick() - now >= 0.8 then
											if ParryV2.LockConnection then
												ParryV2.LockConnection:Disconnect()
												ParryV2.LockConnection = nil
											end

											if Humanoid then
												Humanoid.AutoRotate = true
											end

											return
										end

										if HumanoidRootPart and HumanoidRootPart.Parent then
											HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position, HumanoidRootPart.Position + vector3.Unit)
										elseif ParryV2.LockConnection then
											ParryV2.LockConnection:Disconnect()
											ParryV2.LockConnection = nil
										end
									end)
								end
							end

							V2_MatchParrySkin = function(p245)
								if type(p245) ~= "string" or p245 == "" then
									return nil
								end

								local ParryV2Anim = _G.Neox.ParryV2Anim

								if not ParryV2Anim then
									return nil
								end

								if ParryV2Anim[p245] then
									return ParryV2Anim[p245]
								end

								local v1002 = string.lower(p245):gsub("^equippedskin[_%-]?", ""):gsub("^skin[_%-]?", ""):gsub("[_%-]?parrying[_%-]?dagger", ""):gsub("[_%-]?dagger", ""):gsub("%s+", "")

								for k, v in pairs(ParryV2Anim) do
									local v1005 = string.lower(k)

									if v1005 == v1002 or string.find(v1002, v1005, 1, true) or string.find(v1005, v1002, 1, true) then
										return v
									end
								end

								return nil
							end
							V2_ScanSkinFromInstance = function(p246)
								if not p246 then
									return nil
								end

								for _, v in ipairs({
									"EquippedSkin_Parrying_Dagger",
									"EquippedSkin_ParryingDagger",
									"EquippedSkin",
									"ParryingDaggerSkin",
									"ParrySkin",
									"Skin",
									"SkinName",
									"CurrentSkin",
									"EquippedSkinName"
								}) do
									local attribute = p246:GetAttribute(v)
									local v1009 = V2_MatchParrySkin(attribute)

									if v1009 then
										return v1009
									end
								end

								local ok, result = pcall(function()
									return p246:GetAttributes()
								end)

								if ok and type(result) == "table" then
									for k, v in pairs(result) do
										if type(k) ~= "string" or type(v) ~= "string" then
											continue
										end

										local v1014 = string.lower(k)

										if not v1014:find("skin") and not v1014:find("parry") then
											continue
										end

										local v1015 = V2_MatchParrySkin(v)

										if v1015 then
											return v1015
										end
									end
								end

								return nil
							end
							V2_ResolveAnimId = function()
								local Character = spilled.LocalPlayer.Character

								if Character then
									local v1017 = V2_ScanSkinFromInstance(Character)

									if v1017 then
										return v1017
									end

									local ParryingDagger = Character:FindFirstChild("Parrying Dagger") or Character:FindFirstChild("ParryingDagger") or Character:FindFirstChild("parrying dagger")

									if ParryingDagger then
										local v1019 = V2_ScanSkinFromInstance(ParryingDagger)

										if v1019 then
											return v1019
										end

										for _, descendant in ipairs(ParryingDagger:GetDescendants()) do
											if not descendant:IsA("StringValue") and (not descendant:IsA("ValueBase") or type(descendant.Value) ~= "string") then
												continue
											end

											local v1022 = V2_MatchParrySkin(tostring(descendant.Value))

											if v1022 then
												return v1022
											end
										end
									end

									local Backpack = spilled.LocalPlayer:FindFirstChild("Backpack")

									if Backpack then
										local ParryingDagger2 = Backpack:FindFirstChild("Parrying Dagger") or Backpack:FindFirstChild("ParryingDagger")

										if ParryingDagger2 then
											local v1025 = V2_ScanSkinFromInstance(ParryingDagger2)

											if v1025 then
												return v1025
											end
										end
									end
								end

								local v1026 = V2_ScanSkinFromInstance(spilled.LocalPlayer)

								if v1026 then
									return v1026
								end

								return _G.Neox.ParryV2Anim.Default
							end
						end

						V2_PlayParryAnim = function()
							local Character = spilled.LocalPlayer.Character

							if Character then
								local Humanoid = Character:FindFirstChildOfClass("Humanoid")
								local Animator = Humanoid and Humanoid:FindFirstChildOfClass("Animator")

								if Animator then
									local ParryV2 = _G.Neox.ParryV2

									if ParryV2.ParryTrack then
										pcall(function()
											ParryV2.ParryTrack:Stop(0.05)
										end)
									end

									pcall(function()
										local Animation = Instance.new("Animation")

										Animation.AnimationId = V2_ResolveAnimId()
										ParryV2.ParryTrack = Animator:LoadAnimation(Animation)
										ParryV2.ParryTrack.Priority = Enum.AnimationPriority.Action4
										ParryV2.ParryTrack:Play()
									end)

									return
								end
							end
						end
						V2_DoParry = function()
							if not V2_CanParry() then
								return
							end

							local ParryV2 = _G.Neox.ParryV2

							ParryV2.IsResolving = true
							V2_SetIconsColor(Color3.fromRGB(77, 77, 77))

							local Trigger = ParryV2.Trigger or "Remote"
							local Remotes = spilled.ReplicatedStorage:FindFirstChild("Remotes")

							if Trigger == "Button" then
								V2_TriggerByButton()
							else
								local ParryingDagger = Remotes and Remotes:FindFirstChild("Items") and Remotes.Items:FindFirstChild("Parrying Dagger")
								local parry = ParryingDagger and ParryingDagger:FindFirstChild("parry")

								if parry then
									pcall(function()
										parry:FireServer()
									end)
								end

								V2_FaceLookDirection()

								local Humanoid = spilled.LocalPlayer.Character and spilled.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")

								if Humanoid then
									Humanoid.AutoRotate = false
								end

								V2_PlayParryAnim()

								local HumanoidRootPart = spilled.LocalPlayer.Character and spilled.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

								if HumanoidRootPart then
									pcall(function()
										spilled.CollectionService:AddTag(HumanoidRootPart, "doing action")
									end)
								end

								local Slow = Remotes and Remotes:FindFirstChild("Mechanics") and Remotes.Mechanics:FindFirstChild("Slow")

								if Slow then
									pcall(function()
										Slow:Fire(0, 1, 0)
									end)
								end
							end

							local function v1040()
								if ParryV2.IsResolving then
									ParryV2.IsResolving = false
									V2_StartCooldown(ParryV2.Trigger == "Button" and 1.2 or 60)

									local HumanoidRootPart = spilled.LocalPlayer.Character and spilled.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

									if HumanoidRootPart then
										pcall(function()
											spilled.CollectionService:RemoveTag(HumanoidRootPart, "doing action")
										end)
									end
								end
							end

							task.delay(2, v1040)
						end
					end
				end

				task.spawn(function()
					local Remotes = spilled.ReplicatedStorage:WaitForChild("Remotes", 8)
					local Items = Remotes and Remotes:WaitForChild("Items", 5)
					local ParryingDagger = Items and Items:WaitForChild("Parrying Dagger", 5)
					local parryResult = ParryingDagger and ParryingDagger:WaitForChild("parryResult", 5)

					if not parryResult then
						return
					end

					parryResult.OnClientEvent:Connect(function(p247, p248)
						local ParryV2 = _G.Neox.ParryV2

						if not ParryV2.IsResolving then
							return
						end

						ParryV2.IsResolving = false

						local v1047 = tonumber(p248)

						if v1047 and v1047 > 0 then
							V2_StartCooldown(v1047)
						elseif p247 == true then
							V2_StartCooldown(90)
						else
							V2_StartCooldown(60)
						end

						local HumanoidRootPart = spilled.LocalPlayer.Character and spilled.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

						if HumanoidRootPart then
							pcall(function()
								spilled.CollectionService:RemoveTag(HumanoidRootPart, "doing action")
							end)
						end
					end)
				end)

				do
					local CylinderHandleAdornment = Instance.new("CylinderHandleAdornment")

					do
						CylinderHandleAdornment.Name = "NEOX_ParryRange_V2"
						CylinderHandleAdornment.Radius = _G.Neox.ParryV2.Range or 12
						CylinderHandleAdornment.InnerRadius = math.max(0.1, (_G.Neox.ParryV2.Range or 12) - 0.15)
						CylinderHandleAdornment.Height = 0.01
						CylinderHandleAdornment.Color3 = Color3.fromRGB(80, 80, 80)
						CylinderHandleAdornment.AlwaysOnTop = false
						CylinderHandleAdornment.Transparency = 1
						CylinderHandleAdornment.Adornee = workspace:FindFirstChildOfClass("Terrain")
						pcall(function()
							CylinderHandleAdornment.Parent = spilled.CoreGui
						end)

						if not CylinderHandleAdornment.Parent then
							pcall(function()
								CylinderHandleAdornment.Parent = spilled.LocalPlayer:WaitForChild("PlayerGui")
							end)
						end

						_G.Neox.ParryV2.RangeAdornment = CylinderHandleAdornment
					end
				end

				V2_UpdateRangeCircle = function()
					local ParryV2 = _G.Neox.ParryV2
					local RangeAdornment = ParryV2.RangeAdornment

					if not RangeAdornment then
						return
					end

					if not ParryV2.Enabled or not ParryV2.ShowCircle then
						if RangeAdornment.Transparency ~= 1 then
							RangeAdornment.Transparency = 1
						end

						return
					end

					local Character = spilled.LocalPlayer.Character
					local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

					if not HumanoidRootPart then
						if RangeAdornment.Transparency ~= 1 then
							RangeAdornment.Transparency = 1
						end

						return
					end

					local Range = ParryV2.Range or 12

					if HumanoidRootPart == _G.Neox._V2ParryLastRoot and Range == _G.Neox._V2ParryLastRadius then
						return
					end

					_G.Neox._V2ParryLastRoot = HumanoidRootPart
					_G.Neox._V2ParryLastRadius = Range
					RangeAdornment.Transparency = 0.4
					RangeAdornment.Radius = Range
					RangeAdornment.InnerRadius = math.max(0.1, Range - 0.15)

					local _V2ParryRangeRay = _G.Neox._V2ParryRangeRay

					_V2ParryRangeRay.FilterDescendantsInstances = { Character }

					local hit = workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -15, 0), _V2ParryRangeRay)
					local Position = hit and hit.Position

					RangeAdornment.CFrame = CFrame.new((Position or HumanoidRootPart.Position - Vector3.new(0, 3, 0)) + Vector3.new(0, 0.05, 0)) * CFrame.Angles(1.5707963267948966, 0, 0)
				end
				V2_AttachParrySensor = function(p249)
					if not p249 or _G.Neox.ParryV2.Attached[p249] then
						return
					end

					_G.Neox.ParryV2.Attached[p249] = true

					local Humanoid = p249:FindFirstChild("Humanoid")
					local v1059 = Humanoid

					if not Humanoid then
						local Humanoid2 = p249:WaitForChild("Humanoid", 5)

						v1059 = Humanoid2

						if not Humanoid2 then
							return
						end
					end

					local Animator = v1059:FindFirstChildOfClass("Animator")
					local v1062 = Animator

					if not Animator then
						local Animator2 = v1059:WaitForChild("Animator", 5)

						v1062 = Animator2

						if not Animator2 then
							return
						end
					end

					v1059.ChildAdded:Connect(function(child)
						if child:IsA("Animator") then
							_G.Neox.ParryV2.Attached[p249] = nil
							V2_AttachParrySensor(p249)
						end
					end)
					p249.AncestryChanged:Connect(function(child, parent)
						if not parent then
							_G.Neox.ParryV2.Attached[p249] = nil
						end
					end)
					v1062.AnimationPlayed:Connect(function(p250)
						if not _G.Neox.ParryV2AttackAnims[p250.Animation and p250.Animation.AnimationId or ""] then
							return
						end

						local ParryV2 = _G.Neox.ParryV2

						if not ParryV2.Enabled then
							return
						end

						if not V2_HasParryingDagger() then
							return
						end

						if ParryV2.IsOnCooldown or ParryV2.IsResolving then
							return
						end

						local Character = spilled.LocalPlayer.Character

						if not Character then
							return
						end

						local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
						local HumanoidRootPart2 = p249:FindFirstChild("HumanoidRootPart")

						if not HumanoidRootPart or not HumanoidRootPart2 then
							return
						end

						local Magnitude = (HumanoidRootPart.Position - HumanoidRootPart2.Position).Magnitude
						local Mode = ParryV2.Mode or "Legit"
						local Range = ParryV2.Range or 12

						if Mode == "Aggressive" then
							if Range + 3 < Magnitude then
								return
							end

							local v1071 = math.clamp(tonumber(ParryV2.KillerFace) or 0.6, -1, 1)

							local function v1072()
								local v1073 = HumanoidRootPart.Position - HumanoidRootPart2.Position
								local vector3 = Vector3.new(v1073.X, 0, v1073.Z)

								if vector3.Magnitude < 0.05 then
									return true
								end

								local vector32 = Vector3.new(HumanoidRootPart2.CFrame.LookVector.X, 0, HumanoidRootPart2.CFrame.LookVector.Z)

								if vector32.Magnitude < 0.05 then
									return false
								end

								return v1071 <= vector32.Unit:Dot(vector3.Unit)
							end
							local function v1076()
								if ParryV2.IsOnCooldown or ParryV2.IsResolving or not HumanoidRootPart or not HumanoidRootPart2 or not HumanoidRootPart.Parent or not HumanoidRootPart2.Parent then
									return true
								end

								if Range < (HumanoidRootPart.Position - HumanoidRootPart2.Position).Magnitude or not v1072() then
									return false
								end

								V2_DoParry()

								return true
							end

							if v1076() then
								return
							end

							local connection
							local now = os.clock()

							connection = spilled.RunService.Heartbeat:Connect(function()
								if (os.clock() - now >= 1.5 or v1076()) and connection then
									connection:Disconnect()
								end
							end)
						else
							if Range < Magnitude then
								return
							end

							if not V2_HasLOS(p249) then
								return
							end

							local v1079 = Vector3.new(HumanoidRootPart.Position.X, 0, HumanoidRootPart.Position.Z) - Vector3.new(HumanoidRootPart2.Position.X, 0, HumanoidRootPart2.Position.Z)

							if v1079.Magnitude > 0 then
								local Unit = v1079.Unit
								local vector3 = Vector3.new(HumanoidRootPart2.CFrame.LookVector.X, 0, HumanoidRootPart2.CFrame.LookVector.Z)

								if vector3.Magnitude > 0 then
									local Unit2 = vector3.Unit
									local v1083 = math.clamp(tonumber(ParryV2.KillerFace) or 0.6, -1, 1)

									if Unit2:Dot(Unit) < v1083 then
										return
									end
								end

								if Mode == "Strict" then
									local CurrentCamera = workspace.CurrentCamera
									local vector32

									if CurrentCamera then
										vector32 = Vector3.new(CurrentCamera.CFrame.LookVector.X, 0, CurrentCamera.CFrame.LookVector.Z)
									end

									if not vector32 or vector32.Magnitude < 0.05 then
										vector32 = Vector3.new(HumanoidRootPart.CFrame.LookVector.X, 0, HumanoidRootPart.CFrame.LookVector.Z)
									end

									if vector32.Magnitude > 0 then
										if vector32.Unit:Dot(-Unit) < 0.5 then
											return
										end
									end
								end
							end

							V2_DoParry()
						end
					end)
				end
				V2_TryAttach = function(p251)
					if p251 ~= spilled.LocalPlayer and p251.Team and p251.Team.Name == "Killer" and p251.Character then
						V2_AttachParrySensor(p251.Character)
					end
				end
				V2_SetupPlayer = function(p252)
					if p252 == spilled.LocalPlayer then
						return
					end

					p252.CharacterAdded:Connect(function()
						V2_TryAttach(p252)
					end)
					p252:GetPropertyChangedSignal("Team"):Connect(function()
						V2_TryAttach(p252)
					end)

					if p252.Character then
						V2_TryAttach(p252)
					end
				end

				for _, player in pairs(spilled.Players:GetPlayers()) do
					V2_SetupPlayer(player)
				end

				spilled.Players.PlayerAdded:Connect(V2_SetupPlayer)
				spilled.RunService.Heartbeat:Connect(function()
					if _G.Neox.ParryV2 and _G.Neox.ParryV2.Enabled and _G.Neox.ParryV2.ShowCircle then
						_G.Neox._V2ParryLastRoot = nil
						V2_UpdateRangeCircle()
					elseif _G.Neox.ParryV2 and _G.Neox.ParryV2.RangeAdornment and _G.Neox.ParryV2.RangeAdornment.Transparency ~= 1 then
						_G.Neox.ParryV2.RangeAdornment.Transparency = 1
					end
				end)
				UpdateCustomParryGUI = function(p253)
					if not _G.Neox.AutoParryCustom.Gui then
						return
					end

					local Frame2 = _G.Neox.AutoParryCustom.Gui:FindFirstChild("Frame")

					if not Frame2 then
						return
					end

					local ActionButton = Frame2:FindFirstChild("ActionButton")
					local UIStroke = Frame2:FindFirstChild("UIStroke")

					if p253 then
						if ActionButton then
							ActionButton.Text = "AUTO PARRY: ON"
							ActionButton.TextColor3 = Color3.fromRGB(180, 255, 180)
							ActionButton.BackgroundColor3 = Color3.fromRGB(59, 47, 110)
						end

						if UIStroke then
							UIStroke.Color = Color3.fromRGB(100, 200, 100)
						end
					else
						if ActionButton then
							ActionButton.Text = "AUTO PARRY: OFF"
							ActionButton.TextColor3 = Color3.fromRGB(240, 238, 255)
							ActionButton.BackgroundColor3 = Color3.fromRGB(22, 22, 36)
						end

						if UIStroke then
							UIStroke.Color = Color3.fromRGB(124, 58, 237)
						end
					end
				end
				ToggleParryStatus = function()
					local ParryConfig = _G.Neox.ParryConfig
					local autoParry

					if _G.Neox.ParryConfig.AutoParry then
						autoParry = false
					else
						autoParry = true
					end

					ParryConfig.AutoParry = autoParry
					_G.Neox.AutoParryCustom.IsActive = _G.Neox.ParryConfig.AutoParry
					UpdateCustomParryGUI(_G.Neox.ParryConfig.AutoParry)
					spilled.v323:Notify({
						Title = "Auto Parry",
						Description = _G.Neox.ParryConfig.AutoParry and "Enabled" or "Disabled",
						Duration = 2
					})
				end
				CreateCustomParryGUI = function()
					if _G.Neox.AutoParryCustom.Gui then
						_G.Neox.AutoParryCustom.Gui:Destroy()
					end

					local ScreenGui = Instance.new("ScreenGui")

					ScreenGui.Name = "AutoParryCustomGui"
					ScreenGui.ResetOnSpawn = false
					ScreenGui.IgnoreGuiInset = true
					ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
					ScreenGui.Parent = spilled.CoreGui
					ScreenGui.Enabled = false
					_G.Neox.AutoParryCustom.Gui = ScreenGui
					_G.Neox.AutoParryCustom.GuiVisible = false

					local Frame2 = Instance.new("Frame", ScreenGui)

					Frame2.Name = "Frame"
					Frame2.Size = UDim2.fromOffset(110, 36)
					Frame2.Position = UDim2.fromScale(0.85, 0.35)
					Frame2.BackgroundColor3 = Color3.fromRGB(15, 15, 26)
					Frame2.BackgroundTransparency = 0.1
					Frame2.Active = true
					Frame2.BorderSizePixel = 0
					Instance.new("UICorner", Frame2).CornerRadius = UDim.new(0, 8)

					local UIStroke = Instance.new("UIStroke", Frame2)

					UIStroke.Name = "UIStroke"
					UIStroke.Color = Color3.fromRGB(124, 58, 237)
					UIStroke.Thickness = 1.5
					UIStroke.Transparency = 0.2

					local TextButton = Instance.new("TextButton", Frame2)

					TextButton.Name = "ActionButton"
					TextButton.Size = UDim2.new(1, 0, 1, 0)
					TextButton.Text = "AUTO PARRY: OFF"
					TextButton.BackgroundColor3 = Color3.fromRGB(22, 22, 36)
					TextButton.Font = Enum.Font.GothamBold
					TextButton.TextSize = 12
					TextButton.TextColor3 = Color3.fromRGB(240, 238, 255)
					TextButton.BorderSizePixel = 0
					TextButton.AutoButtonColor = false
					Instance.new("UICorner", TextButton).CornerRadius = UDim.new(0, 8)

					local u1097 = false
					local u1098 = false
					local u1099 = false
					local Position
					local Position2
					local thread

					update = function(p254)
						if not u1097 or not u1099 or not Position or not Position2 then
							return
						end

						local v1103 = p254.Position - Position

						if not u1098 and (math.abs(v1103.X) > 18 or math.abs(v1103.Y) > 18) then
							u1098 = true
						end

						if u1098 then
							Frame2.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v1103.X, Position2.Y.Scale, Position2.Y.Offset + v1103.Y)
						end
					end
					TextButton.InputBegan:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							u1097 = true
							u1098 = false
							u1099 = false
							Position = input.Position
							Position2 = Frame2.Position

							if thread then
								task.cancel(thread)
							end

							thread = task.delay(0.18, function()
								if u1097 then
									u1099 = true
								end
							end)
						end
					end)
					TextButton.InputEnded:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							if thread then
								task.cancel(thread)
							end

							if u1097 and not u1098 then
								ToggleParryStatus()
							end

							u1097 = false
							u1098 = false
							u1099 = false
							Position = nil
							Position2 = nil
						end
					end)
					spilled.UserInputService.InputChanged:Connect(function(input)
						if u1097 then
							if u1099 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
								update(input)
							end
						end
					end)

					if _G.Neox.AutoParryCustom._statusConn then
						_G.Neox.AutoParryCustom._statusConn:Disconnect()
					end

					_G.Neox.AutoParryCustom._statusConn = spilled.RunService.Heartbeat:Connect(function()
						if _G.Neox.AutoParryCustom.Gui and _G.Neox.AutoParryCustom.Gui.Parent then
							if _G.Neox.AutoParryCustom.IsActive ~= _G.Neox.ParryConfig.AutoParry then
								_G.Neox.AutoParryCustom.IsActive = _G.Neox.ParryConfig.AutoParry
								UpdateCustomParryGUI(_G.Neox.ParryConfig.AutoParry)
							end

							return
						end

						if _G.Neox.AutoParryCustom._statusConn then
							_G.Neox.AutoParryCustom._statusConn:Disconnect()
						end
					end)
				end
				spilled.LocalPlayer.CharacterAdded:Connect(function()
					task.wait(1)

					if _G.Neox.AutoParryCustom.GuiVisible and _G.Neox.AutoParryCustom.Gui then
						_G.Neox.AutoParryCustom.Gui.Enabled = true
						UpdateCustomParryGUI(_G.Neox.ParryConfig.AutoParry)
					end
				end)
				task.spawn(function()
					task.wait(1.5)
					CreateCustomParryGUI()
				end)
				_G.Neox.InstantTPGate = {
					Enabled = false,
					GateClientModule = nil,
					oldGateNew = nil,
					oldGateCanUse = nil
				}
				_G.Neox.KorlessMorph = {
					Enabled = false,
					Connection = nil
				}
				_G.Neox.SelfHeal = {
					Enabled = false
				}
				_G.Neox.FlowstateNoCD = {
					Enabled = false,
					Connection = nil,
					CharAddedConn = nil
				}
				_G.Neox.NoFall = {
					Enabled = false
				}
				_G.Neox.BulletBlockConfig = {
					Enabled = false
				}
				_G.Neox.BypassGate = {
					Enabled = false
				}
				_G.Neox.NextKiller = {
					Enabled = false,
					IndicatorGui = nil
				}
				_G.Neox.CounterParry = {
					Enabled = false,
					Distance = 15,
					Interval = 0.3,
					AnimId = "rbxassetid://117042998468241",
					Thread = nil,
					Track = nil
				}
				_G.Neox.AutoStalk = {
					Enabled = false,
					Range = 150,
					Conn = nil,
					LastFire = 0
				}
				_G.Neox.Crosshair = {
					Enabled = false,
					Size = 8,
					Thickness = 2,
					Color = Color3.fromRGB(255, 255, 255),
					Style = "Dot",
					OffsetX = 0,
					OffsetY = 0
				}
				_G.Neox.Spectator = {
					Enabled = false,
					Gui = nil,
					Label = nil
				}
				_G.Neox.Moonwalk = {
					Enabled = false,
					GuiVisible = false,
					Gui = nil,
					IsActive = false
				}
				_G.Neox.CrosshairGui = nil
				_G.Neox.CrosshairElements = {}
				_G.Neox.CrosshairCreated = false
				_G.Neox.LastCrosshairStyle = nil
				_G.Neox.Config = _G.Neox.Config or {}
				_G.Neox.Config.Surv_PerfectVault = false
				_G.Neox.autoVaultEnabled = false
				_G.Neox.autoPalletSlideEnabled = false
				_G.Neox.lastActionTime = 0
				_G.Neox.COOLDOWN = 1.5
				_G.Neox.StreamerMode = {
					Enabled = false,
					SpooferConns = {}
				}
				_G.Neox.InfinityZoom = {
					Enabled = false
				}
				_G.Neox.StretchRes = {
					Enabled = false,
					Amount = 0.67,
					Conn = nil
				}
				_G.Neox.CameraFOV = {
					Enabled = false,
					Value = 90,
					Connection = nil
				}
				_G.Neox.Auto = {
					SkillCheck = false,
					SkillCheckMode = "Legit"
				}
				_G.Neox.MapPredict = {
					Enabled = false
				}
				_G.Neox.KillerPerks = {
					Enabled = false,
					Gui = nil,
					Minimized = false
				}
				_G.Neox.Stun = {
					Enabled = false,
					Data = {},
					HitSoundEnabled = false,
					HitSoundVolume = 1,
					HitSoundId = "rbxassetid://106225491596534",
					HitSoundCooldown = 0.3,
					HitSoundLastTime = 0
				}
				_G.Neox.GodMode = false
				_G.Neox.BypassGenEnabled = false
				_G.Neox.BypassGenMode = "Manual Repair"
				_G.Neox.RepairAnimTrack = nil
				_G.Neox.ProcessedGens = {}
				_G.Neox.AutoRepairEnabled = false
				_G.Neox.AutoRepairThread = nil
				_G.Neox.AutoCurrentPoint = nil
				_G.Neox.AutoCurrentGenModel = nil
				_G.Neox.LastFireTime = 0
				_G.Neox.AutoFireInterval = 0.5
				_G.Neox.ScriptAlive = true
				_G.Neox.BypassToggleValue = false
				_G.Neox.UnlimitedVaultEnabled = false
				_G.Neox.State = _G.Neox.State or {}
				_G.Neox.State.busy = false
				_G.Neox.State.RandomMode_IsNormal = false
				_G.Neox.Connections = {
					SkillHeartbeat = nil
				}
				_G.Neox.Speed = {
					Enabled = false,
					Value = 0.1,
					Connection = nil,
					Loop = nil
				}
				_G.Neox.AutoRun = {
					PC = false,
					Mobile = false,
					MobileThread = nil
				}
				_G.Neox.Utility = {
					InvisEnabled = false,
					BandageEnabled = false,
					BandageSpeed = 50
				}
				_G.Neox.AntiHook = {
					Enabled = false,
					OffsetY = -250,
					Hz = 44,
					Interval = 0.022727272727272728,
					Remote = nil,
					Connection = nil,
					Accumulator = 0,
					SendCounter = 0,
					LastCounterTime = os.clock()
				}
				_G.Neox.ConfigData = {
					Surv_SkillFrequency = 10,
					Surv_SkillSpeed = 1
				}
				_G.Neox.Teleport = {
					GenIndex = 1,
					HookIndex = 1,
					GateIndex = 1,
					PalletIndex = 1,
					WindowIndex = 1
				}
				spilled.t48 = {
					Generators = {},
					Hooks = {},
					Gates = {},
					Pallets = {},
					Windows = {}
				}
				spilled.t49 = {
					Enabled = false,
					Conn = nil
				}

				if not _G.Neox.State then
					_G.Neox.State = {}
				end

				_G.Neox.State.ThirdPersonConn = nil
				spilled.t50 = {
					["Left Arm"] = true,
					["Right Arm"] = true,
					LeftHand = true,
					RightHand = true,
					LeftLowerArm = true,
					RightLowerArm = true,
					LeftUpperArm = true,
					RightUpperArm = true
				}
				_G.Neox.FakePerks = {
					QuickRecoveryEnabled = false,
					PerfectLandingEnabled = false,
					FlowstateEnabled = false,
					FakeAdrenalineRush = false,
					PerkCooldown = 10,
					boostActive = false,
					perfectLandingBoostActive = false,
					fsOnCooldown = false,
					lastQRTime = 0,
					lastPLTime = 0,
					lastFSTime = 0,
					qrConnection = nil,
					plConnection = nil,
					fsConnection = nil,
					fsAnimConnection = nil,
					adrenalineOn = false,
					adrenalineConns = {},
					lastARTime = 0
				}
				_G.Neox.AutoPallet = {
					Enabled = false,
					Safety = true,
					Distance = 10,
					Cooldown = 2.5,
					LastDrop = 0,
					UsedPallets = {},
					Connection = nil
				}
				_G.Neox.FullBright = false
				_G.Neox.NoFog = false
				_G.Neox.NoShadow = false
				_G.Neox.TimeOfDayValue = 14
				_G.Neox.LowGFX = {
					Enabled = false,
					Textures = true,
					VisualEffects = true,
					Particles = true,
					Parts = true,
					Sky = false,
					Saved = {}
				}
				_G.Neox.AimConfig = {
					Aim_SilentVeilV2 = false,
					Veil_ShowFOV = true,
					SpearSmart_enable = false,
					Veil_FOV = 150,
					SPEAR_Speed = 165,
					SPEAR_Gravity = 103,
					SPEAR_AuraSpeed = 165,
					SPEAR_AuraGravity = 96.5,
					SPEAR_MaxDist = 500,
					Veil_LeadMultiplier = 1.4,
					AIM_TargetPart = "Torso",
					Pistol_BlockKnocked = false,
					LockAim = false,
					Flash_Silent = false,
					Flash_YOffset = 1.5
				}
				_G.Neox.SurvivorFOVFrame = nil
				_G.Neox.SurvivorFOVGui = nil
				_G.Neox.isAimbotHolding = false
				_G.Neox.lockedAimbotTarget = nil
				_G.Neox.survivorAimbotHighlight = nil
				_G.Neox.isKillerAimbotHolding = false
				_G.Neox.lockedKillerAimbotTarget = nil
				_G.Neox.killerAimbotHighlight = nil
				_G.Neox.Config = {
					SpearSmart_enable = false,
					Surv_Aimbot_Enabled = false,
					Surv_Aimbot_ShowFOV = true,
					Surv_Aimbot_Radius = 150,
					Surv_Aimbot_MaxDist = 300,
					Surv_Aimbot_Smoothness = 0.5,
					Surv_Aimbot_Predict = 0.01,
					Killer_Aimbot_Enabled = false,
					Killer_Aimbot_MaxDist = 12,
					Killer_Aimbot_Smoothness = 0.5
				}
				v329 = false
				u330 = false
				spilled.v1104 = false
				_G.Neox.ESPConfig = {
					Master = false,
					Player = false,
					Killer = false,
					Outline = false,
					Name = false,
					Distance = false,
					KillerWarn = false,
					ItemIcon = false,
					Generator = false,
					GeneratorName = true,
					Pallet = false,
					Hook = false,
					Gate = false,
					Window = false,
					SCP = false,
					HookCount = false,
					Status = false,
					MaxDistance = 1000
				}
				_G.Neox.ESPColors = {
					Player = Color3.fromRGB(60, 255, 60),
					Killer = Color3.fromRGB(255, 60, 60),
					Generator = Color3.fromRGB(255, 255, 0),
					GeneratorDone = Color3.fromRGB(0, 255, 0),
					Pallet = Color3.fromRGB(60, 255, 255),
					Hook = Color3.fromRGB(255, 105, 180),
					Gate = Color3.fromRGB(255, 255, 255),
					Window = Color3.fromRGB(60, 255, 255),
					SCP = Color3.fromRGB(255, 0, 255),
					Injured = Color3.fromRGB(255, 140, 0),
					Downed = Color3.fromRGB(255, 40, 40),
					Hooked = Color3.fromRGB(240, 240, 255)
				}
				spilled.t51 = {
					Generators = {},
					Windows = {},
					Pallets = {},
					Hooks = {},
					Gates = {},
					SCPs = {}
				}
				GetRole = function()
					if not spilled.LocalPlayer.Team then
						return "Unknown"
					end

					local Name = spilled.LocalPlayer.Team.Name

					if Name == "Killer" then
						return "Killer"
					end

					if Name == "Survivors" then
						return "Survivor"
					end

					return "Spectator"
				end
				GetDistance = function(p255)
					local HumanoidRootPart = spilled.LocalPlayer.Character and spilled.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

					if HumanoidRootPart then
						return (p255 - HumanoidRootPart.Position).Magnitude
					end

					return math.huge
				end
				spilled.v1105 = function(p256, p257)
					if p256 and type(p256.SetValue) == "function" then
						pcall(function()
							p256:SetValue(p257)
						end)
					end
				end
				ClearCrosshair = function()
					if _G.Neox.CrosshairGui then
						_G.Neox.CrosshairGui:Destroy()
						_G.Neox.CrosshairGui = nil
					end

					_G.Neox.CrosshairElements = {}
					_G.Neox.CrosshairCreated = false
					_G.Neox.LastCrosshairStyle = nil
				end
				DrawCrosshair = function()
					if not _G.Neox.Crosshair.Enabled then
						if _G.Neox.CrosshairGui then
							_G.Neox.CrosshairGui.Enabled = false
						end

						return
					end

					if _G.Neox.CrosshairGui then
						_G.Neox.CrosshairGui.Enabled = true
					end

					if not (_G.Neox.LastCrosshairStyle == _G.Neox.Crosshair.Style and _G.Neox.CrosshairGui) then
						ClearCrosshair()
						_G.Neox.LastCrosshairStyle = _G.Neox.Crosshair.Style
					end

					if not _G.Neox.CrosshairCreated then
						_G.Neox.CrosshairCreated = true
						_G.Neox.CrosshairGui = Instance.new("ScreenGui")
						_G.Neox.CrosshairGui.Name = "CrosshairUI"
						_G.Neox.CrosshairGui.IgnoreGuiInset = true
						_G.Neox.CrosshairGui.ResetOnSpawn = false
						_G.Neox.CrosshairGui.DisplayOrder = 999
						_G.Neox.CrosshairGui.Parent = spilled.CoreGui

						local function createFrame(p258, p259)
							local Frame2 = Instance.new("Frame")

							Frame2.BackgroundColor3 = _G.Neox.Crosshair.Color
							Frame2.BorderSizePixel = 0
							Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
							Frame2.Size = p258
							Frame2.Position = p259
							Frame2.Parent = _G.Neox.CrosshairGui

							return Frame2
						end

						local uDim2 = UDim2.new(0.5, _G.Neox.Crosshair.OffsetX, 0.5, _G.Neox.Crosshair.OffsetY)

						if _G.Neox.Crosshair.Style == "Plus" then
							_G.Neox.CrosshairElements[1] = createFrame(UDim2.new(0, _G.Neox.Crosshair.Size * 2, 0, _G.Neox.Crosshair.Thickness), uDim2)
							_G.Neox.CrosshairElements[2] = createFrame(UDim2.new(0, _G.Neox.Crosshair.Thickness, 0, _G.Neox.Crosshair.Size * 2), uDim2)
						elseif _G.Neox.Crosshair.Style == "Dot" then
							local Frame2 = Instance.new("Frame")

							Frame2.BackgroundColor3 = _G.Neox.Crosshair.Color
							Frame2.BorderSizePixel = 0
							Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
							Frame2.Size = UDim2.new(0, _G.Neox.Crosshair.Size, 0, _G.Neox.Crosshair.Size)
							Frame2.Position = uDim2
							Instance.new("UICorner", Frame2).CornerRadius = UDim.new(1, 0)
							Frame2.Parent = _G.Neox.CrosshairGui
							_G.Neox.CrosshairElements[1] = Frame2
						elseif _G.Neox.Crosshair.Style == "Circle" then
							local Frame2 = Instance.new("Frame")

							Frame2.BackgroundTransparency = 1
							Frame2.BorderSizePixel = 0
							Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
							Frame2.Size = UDim2.new(0, _G.Neox.Crosshair.Size * 2, 0, _G.Neox.Crosshair.Size * 2)
							Frame2.Position = uDim2
							Frame2.Parent = _G.Neox.CrosshairGui

							local UIStroke = Instance.new("UIStroke")

							UIStroke.Color = _G.Neox.Crosshair.Color
							UIStroke.Thickness = _G.Neox.Crosshair.Thickness
							UIStroke.Parent = Frame2
							Instance.new("UICorner", Frame2).CornerRadius = UDim.new(1, 0)
							_G.Neox.CrosshairElements[1] = Frame2
						end
					end

					local uDim2 = UDim2.new(0.5, _G.Neox.Crosshair.OffsetX, 0.5, _G.Neox.Crosshair.OffsetY)

					if _G.Neox.Crosshair.Style == "Plus" then
						if _G.Neox.CrosshairElements[1] then
							_G.Neox.CrosshairElements[1].Size = UDim2.new(0, _G.Neox.Crosshair.Size * 2, 0, _G.Neox.Crosshair.Thickness)
							_G.Neox.CrosshairElements[1].Position = uDim2
							_G.Neox.CrosshairElements[1].BackgroundColor3 = _G.Neox.Crosshair.Color
						end

						if _G.Neox.CrosshairElements[2] then
							_G.Neox.CrosshairElements[2].Size = UDim2.new(0, _G.Neox.Crosshair.Thickness, 0, _G.Neox.Crosshair.Size * 2)
							_G.Neox.CrosshairElements[2].Position = uDim2
							_G.Neox.CrosshairElements[2].BackgroundColor3 = _G.Neox.Crosshair.Color
						end
					elseif _G.Neox.Crosshair.Style ~= "Dot" then
						if _G.Neox.Crosshair.Style == "Circle" and _G.Neox.CrosshairElements[1] then
							_G.Neox.CrosshairElements[1].Size = UDim2.new(0, _G.Neox.Crosshair.Size * 2, 0, _G.Neox.Crosshair.Size * 2)
							_G.Neox.CrosshairElements[1].Position = uDim2

							local UIStroke = _G.Neox.CrosshairElements[1]:FindFirstChildOfClass("UIStroke")

							if UIStroke then
								UIStroke.Color = _G.Neox.Crosshair.Color
								UIStroke.Thickness = _G.Neox.Crosshair.Thickness
							end
						end
					elseif _G.Neox.CrosshairElements[1] then
						_G.Neox.CrosshairElements[1].Size = UDim2.new(0, _G.Neox.Crosshair.Size, 0, _G.Neox.Crosshair.Size)
						_G.Neox.CrosshairElements[1].Position = uDim2
						_G.Neox.CrosshairElements[1].BackgroundColor3 = _G.Neox.Crosshair.Color
					end
				end

				do
					local function v1114()
						for _, player in ipairs(spilled.Players:GetPlayers()) do
							if player == spilled.LocalPlayer or player.Team and player.Team.Name == "Survivors" then
								continue
							end

							local Character = player.Character

							if not Character then
								continue
							end

							local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

							if HumanoidRootPart then
								return HumanoidRootPart
							end
						end

						return nil
					end
					local function v1119(p260)
						if not _G.Neox.AutoPallet.Safety then
							return true
						end

						if not p260 then
							return false
						end

						if p260:GetAttribute("Knocked") == true then
							return false
						end

						if p260:GetAttribute("IsCarried") == true then
							return false
						end

						if p260:GetAttribute("IsHooked") == true then
							return false
						end

						local CheckInterractable = p260:FindFirstChild("CheckInterractable")

						if CheckInterractable then
							if CheckInterractable:GetAttribute("isVaulting") == true then
								return false
							end

							if CheckInterractable:GetAttribute("isRepairing") == true then
								return false
							end

							if CheckInterractable:GetAttribute("isUnhooking") == true then
								return false
							end

							if CheckInterractable:GetAttribute("isHealing") == true then
								return false
							end

							if CheckInterractable:GetAttribute("isSliding") == true then
								return false
							end

							if CheckInterractable:GetAttribute("isCarrying") == true then
								return false
							end
						end

						local Humanoid = p260:FindFirstChildOfClass("Humanoid")

						if Humanoid and Humanoid.Health <= 0 then
							return false
						end

						return true
					end
					local function v1122(p261)
						local v1123
						local Distance = _G.Neox.AutoPallet.Distance
						local Pallets = spilled.t51.Pallets or {}

						for _, Pallet in ipairs(Pallets) do
							if Pallet and Pallet.Parent and not _G.Neox.AutoPallet.UsedPallets[Pallet] then
								local PrimaryPartPallet = Pallet:FindFirstChild("PrimaryPartPallet") or Pallet:FindFirstChild("PalletPoint") or Pallet:FindFirstChild("PalletPointSlide") or Pallet:FindFirstChildWhichIsA("BasePart")

								if PrimaryPartPallet then
									local ok, result = pcall(function()
										return PrimaryPartPallet.Position
									end)

									if ok and result then
										local Magnitude = (p261.Position - result).Magnitude

										if Magnitude < Distance then
											Distance = Magnitude
											v1123 = Pallet
										end
									end
								end
							end
						end

						return v1123
					end
					local function v1132(p262)
						if not p262 then
							return false
						end

						local PalletPointSlide = p262:FindFirstChild("PalletPointSlide") or p262:FindFirstChild("PalletPoint") or p262:FindFirstChildWhichIsA("BasePart")

						if not PalletPointSlide then
							return false
						end

						local Remotes = spilled.ReplicatedStorage:FindFirstChild("Remotes")
						local PalletDropEvent = Remotes and Remotes:FindFirstChild("Pallet") and Remotes.Pallet:FindFirstChild("PalletDropEvent")

						if not PalletDropEvent then
							return false
						end

						pcall(function()
							PalletDropEvent:FireServer(PalletPointSlide)
						end)
						_G.Neox.AutoPallet.UsedPallets[p262] = true
						_G.Neox.AutoPallet.LastDrop = tick()

						return true
					end

					StartAutoPallet = function()
						if _G.Neox.AutoPallet.Connection then
							return
						end

						_G.Neox.AutoPallet.Connection = task.spawn(function()
							while _G.Neox.AutoPallet.Enabled do
								task.wait(0.3)

								if GetRole() == "Survivor" and _G.Neox.AutoPallet.Cooldown <= tick() - _G.Neox.AutoPallet.LastDrop then
									pcall(function()
										local Character = spilled.LocalPlayer.Character
										local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
										local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

										if not HumanoidRootPart or not Humanoid or Humanoid.Health <= 0 then
											return
										end

										if not v1119(Character) then
											return
										end

										local v1139 = v1114()

										if not v1139 then
											return
										end

										if _G.Neox.AutoPallet.Distance < (HumanoidRootPart.Position - v1139.Position).Magnitude then
											return
										end

										local v1140 = v1122(HumanoidRootPart)

										if v1140 then
											v1132(v1140)
										end
									end)
								end
							end
						end)
					end
				end

				StopAutoPallet = function()
					if _G.Neox.AutoPallet.Connection then
						task.cancel(_G.Neox.AutoPallet.Connection)
						_G.Neox.AutoPallet.Connection = nil
					end

					_G.Neox.AutoPallet.UsedPallets = {}
				end
				ToggleAutoPallet = function(p263)
					_G.Neox.AutoPallet.Enabled = p263

					if p263 then
						if GetRole() ~= "Survivor" then
							spilled.v323:Notify({
								Title = "Auto Drop Pallet",
								Description = "You must be a Survivor!",
								Duration = 3
							})
							_G.Neox.AutoPallet.Enabled = false

							if AutoPalletToggle then
								spilled.v1105(AutoPalletToggle, false)
							end

							return
						end

						_G.Neox.AutoPallet.UsedPallets = {}
						StartAutoPallet()
						spilled.v323:Notify({
							Title = "Auto Drop Pallet",
							Description = "Enabled",
							Duration = 2
						})
					else
						StopAutoPallet()
						spilled.v323:Notify({
							Title = "Auto Drop Pallet",
							Description = "Disabled",
							Duration = 2
						})
					end
				end
				spilled.LocalPlayer.CharacterAdded:Connect(function()
					_G.Neox.AutoPallet.UsedPallets = {}
					_G.Neox.AutoPallet.LastDrop = 0
				end)
				DropAllPallets = function()
					local Remotes = spilled.ReplicatedStorage:FindFirstChild("Remotes")
					local PalletDropEvent = Remotes and Remotes:FindFirstChild("Pallet") and Remotes.Pallet:FindFirstChild("PalletDropEvent")

					if not PalletDropEvent then
						spilled.v323:Notify({
							Title = "Drop All Pallet",
							Description = "Remote not found!",
							Duration = 2
						})

						return
					end

					local t52 = {}
					local Map = workspace:FindFirstChild("Map")

					if not Map then
						spilled.v323:Notify({
							Title = "Drop All Pallet",
							Description = "Map not found!",
							Duration = 2
						})

						return
					end

					for _, descendant in ipairs(Map:GetDescendants()) do
						if descendant.Name == "PalletPoint" and descendant:IsA("BasePart") then
							local Model = descendant:FindFirstAncestorWhichIsA("Model")

							if Model then
								if not t52[Model] then
									t52[Model] = {}
								end

								table.insert(t52[Model], descendant)
							end
						end
					end

					local n15 = 0
					local v1149, v1150, v1151 = pairs(t52)

					while true do
						local v1152, v1153 = v1149(v1150, v1151)

						if v1152 == nil then
							break
						end

						for _, v in ipairs(v1153) do
							pcall(function()
								PalletDropEvent:FireServer(v)
								n15 += 1
							end)
						end

						v1151 = v1152
					end

					spilled.v323:Notify({
						Title = "Drop All Pallet",
						Description = string.format("Dropped %d pallets!", n15),
						Duration = 3
					})
				end
			end

			local n16 = 0

			spilled.v1156 = function(p264)
				if not p264 and tick() - n16 < 2 then
					return
				end

				n16 = tick()
				table.clear(spilled.t48.Generators)
				table.clear(spilled.t48.Windows)
				table.clear(spilled.t48.Pallets)
				table.clear(spilled.t48.Hooks)
				table.clear(spilled.t48.Gates)
				table.clear(spilled.t51.Generators)
				table.clear(spilled.t51.Windows)
				table.clear(spilled.t51.Pallets)
				table.clear(spilled.t51.Hooks)
				table.clear(spilled.t51.Gates)
				table.clear(spilled.t51.SCPs)

				local descendants = (workspace:FindFirstChild("Map") or workspace):GetDescendants()

				for i, descendant in ipairs(descendants) do
					if i % 200 == 0 then
						task.wait()
					end

					if descendant:IsA("Model") then
						local v1160 = string.lower(descendant.Name)

						if v1160 == "generator" then
							local GeneratorBody = descendant:FindFirstChild("GeneratorBody") or descendant:FindFirstChildWhichIsA("BasePart")

							if GeneratorBody then
								local t53 = {
									model = descendant,
									part = GeneratorBody
								}

								table.insert(spilled.t48.Generators, t53)
								table.insert(spilled.t51.Generators, t53)
							end
						elseif v1160 == "hook" and descendant:FindFirstChild("HookPoint") then
							table.insert(spilled.t48.Hooks, descendant)
							table.insert(spilled.t51.Hooks, descendant)
						elseif v1160 == "gate" and descendant:FindFirstChild("ExitLever") then
							table.insert(spilled.t48.Gates, descendant)
							table.insert(spilled.t51.Gates, descendant)
						elseif v1160 == "window" then
							table.insert(spilled.t48.Windows, descendant)
							table.insert(spilled.t51.Windows, descendant)
						end
					elseif descendant:IsA("BasePart") and descendant.Name == "PrimaryPartPallet" then
						local Parent = descendant.Parent

						if Parent and not table.find(spilled.t48.Pallets, Parent) then
							table.insert(spilled.t48.Pallets, Parent)
							table.insert(spilled.t51.Pallets, Parent)
						end
					end
				end

				local descendants2 = workspace:GetDescendants()

				for i, v in ipairs(descendants2) do
					if i % 200 == 0 then
						task.wait()
					end

					if v:IsA("Model") and string.match(string.lower(v.Name), "^scp") and not table.find(spilled.t51.SCPs, v) then
						table.insert(spilled.t51.SCPs, v)
					end
				end
			end
			spilled.v1166 = function(p265)
				if not p265 then
					return
				end

				local Character = spilled.LocalPlayer.Character
				local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

				if HumanoidRootPart then
					local vector3 = Vector3.new(0, 3, 0)

					if p265:IsA("BasePart") then
						HumanoidRootPart.CFrame = p265.CFrame + vector3
					elseif p265:IsA("Model") then
						local BasePart = p265:FindFirstChildWhichIsA("BasePart")

						if BasePart then
							HumanoidRootPart.CFrame = BasePart.CFrame + vector3
						end
					end

					spilled.v323:Notify({
						Title = "Teleport",
						Description = "Done!",
						Duration = 1
					})
				end
			end
			ApplyFullBright = function()
				local Lighting = game:GetService("Lighting")

				if not Lighting then
					return
				end

				if _G.Neox.FullBright then
					Lighting.Brightness = 2.8
					Lighting.ClockTime = _G.Neox.TimeOfDayValue
					Lighting.FogEnd = 100000
					Lighting.Ambient = Color3.fromRGB(200, 200, 200)
					Lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
				end
			end
			ApplyNoFog = function()
				local Lighting = game:GetService("Lighting")

				if not Lighting then
					return
				end

				if _G.Neox.NoFog then
					Lighting.FogStart = 0
					Lighting.FogEnd = 100000
					Lighting.FogColor = Color3.fromRGB(255, 255, 255)

					local Atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")

					if Atmosphere then
						Atmosphere.Density = 0
						Atmosphere.Offset = 0
						Atmosphere.Glare = 0
						Atmosphere.Haze = 0
					end
				end
			end
			ApplyNoShadow = function()
				local Lighting = game:GetService("Lighting")

				if not Lighting then
					return
				end

				local globalShadows

				if _G.Neox.NoShadow then
					globalShadows = false
				else
					globalShadows = true
				end

				Lighting.GlobalShadows = globalShadows
			end
			ReapplyPerformance = function()
				ApplyFullBright()
				ApplyNoFog()
				ApplyNoShadow()
			end
			ReapplyPerformanceDelayed = function()
				task.spawn(function()
					ReapplyPerformance()
					task.wait(1.2)
					ReapplyPerformance()
					task.wait(2)
					ReapplyPerformance()
					task.wait(3)
					ReapplyPerformance()
				end)
			end
			StartLightingGuard = function()
				if _G.Neox.LightingGuardConn then
					return
				end

				local n17 = 0

				_G.Neox.LightingGuardConn = spilled.RunService.Heartbeat:Connect(function()
					if not _G.Neox.FullBright then
						if not _G.Neox.NoFog and not _G.Neox.NoShadow then
							return
						end
					end

					local now = tick()

					if now - n17 < 0.4 then
						return
					end

					n17 = now
					ReapplyPerformance()
				end)
			end
			StopLightingGuard = function()
				if _G.Neox.FullBright or _G.Neox.NoFog or _G.Neox.NoShadow then
					return
				end

				if _G.Neox.LightingGuardConn then
					_G.Neox.LightingGuardConn:Disconnect()
					_G.Neox.LightingGuardConn = nil
				end
			end

			if not _G.Neox.LightingChildConn then
				_G.Neox.LightingChildConn = game:GetService("Lighting").ChildAdded:Connect(function(child)
					if not _G.Neox.FullBright and not _G.Neox.NoFog then
						return
					end

					task.defer(function()
						if child:IsA("Atmosphere") and _G.Neox.NoFog then
							child.Density = 0
							child.Offset = 0
							child.Glare = 0
							child.Haze = 0
						end

						ReapplyPerformance()
					end)
				end)
			end
		end

		do
			local function v1178(p266, p267, p268)
				table.insert(_G.Neox.LowGFX.Saved, {
					obj = p266,
					kind = p267,
					extra = p268
				})
			end

			LowGFX_ProcessOne = function(p269)
				if not _G.Neox.LowGFX.Enabled or not p269 then
					return
				end

				local LowGFX = _G.Neox.LowGFX

				if LowGFX.Parts and (p269:IsA("BasePart") or p269:IsA("UnionOperation") or p269:IsA("MeshPart")) and p269.Material ~= Enum.Material.SmoothPlastic then
					v1178(p269, "Part", p269.Material)
					p269.Material = Enum.Material.SmoothPlastic
				end

				if LowGFX.Particles and (p269:IsA("ParticleEmitter") or p269:IsA("Smoke") or p269:IsA("Explosion") or p269:IsA("Sparkles") or p269:IsA("Fire")) and p269.Enabled ~= false then
					v1178(p269, "Particle", true)
					p269.Enabled = false
				end

				if LowGFX.VisualEffects then
					if (p269:IsA("BloomEffect") or p269:IsA("BlurEffect") or p269:IsA("DepthOfFieldEffect") or p269:IsA("SunRaysEffect") or p269:IsA("ColorCorrectionEffect")) and p269.Enabled ~= false then
						v1178(p269, "VFX", true)
						p269.Enabled = false
					end
				end

				if LowGFX.Textures and (p269:IsA("Decal") or p269:IsA("Texture")) and p269.Texture ~= "" then
					v1178(p269, "Texture", p269.Texture)
					p269.Texture = ""
				end

				if LowGFX.Sky and p269:IsA("Sky") then
					v1178(p269, "Sky", p269.Parent)
					p269.Parent = nil
				end
			end
		end

		ApplyLowGFX = function()
			if not _G.Neox.LowGFX.Enabled then
				return
			end

			local v1180, v1181, v1182 = ipairs({
				workspace,
				game:GetService("Lighting")
			})
			local v1183 = v1182
			local v1184 = v1180
			local v1185 = v1181

			while true do
				local v1186, v1187 = v1184(v1185, v1183)

				if v1186 == nil then
					break
				end

				local descendants = v1187:GetDescendants()

				for i, descendant in ipairs(descendants) do
					if i % 250 == 0 then
						task.wait()
					end

					LowGFX_ProcessOne(descendant)
				end

				v1183 = v1186
			end
		end
		RestoreLowGFX = function()
			for _, v in ipairs(_G.Neox.LowGFX.Saved) do
				local obj = v.obj

				if obj and obj.Parent then
					pcall(function()
						if v.kind == "Part" then
							obj.Material = v.extra
						elseif v.kind == "Particle" or v.kind == "VFX" then
							obj.Enabled = v.extra
						elseif v.kind == "Texture" then
							obj.Texture = v.extra
						elseif v.kind == "Sky" and v.extra then
							obj.Parent = v.extra
						end
					end)
				end
			end

			table.clear(_G.Neox.LowGFX.Saved)
		end
		ToggleLowGFX = function(p270)
			_G.Neox.LowGFX.Enabled = p270

			if p270 then
				task.spawn(ApplyLowGFX)
				spilled.v323:Notify({
					Title = "Remove Texture",
					Description = "Enabled - Low graphics",
					Duration = 2
				})
			else
				RestoreLowGFX()
				spilled.v323:Notify({
					Title = "Remove Texture",
					Description = "Disabled - Textures restored",
					Duration = 2
				})
			end
		end

		if not _G.Neox.LowGFX.StreamConn then
			_G.Neox.LowGFX.StreamConn = workspace.DescendantAdded:Connect(function(descendant)
				if not _G.Neox.LowGFX.Enabled then
					return
				end

				task.defer(function()
					LowGFX_ProcessOne(descendant)
				end)
			end)
		end

		CreateSpectatorUI = function()
			if _G.Neox.Spectator.Gui then
				_G.Neox.Spectator.Gui:Destroy()
				_G.Neox.Spectator.Gui = nil
			end

			_G.Neox.Spectator.Gui = Instance.new("ScreenGui")
			_G.Neox.Spectator.Gui.Name = "SpectatorCounter"
			_G.Neox.Spectator.Gui.ResetOnSpawn = false
			_G.Neox.Spectator.Gui.Parent = spilled.LocalPlayer:WaitForChild("PlayerGui")

			local Frame2 = Instance.new("Frame")

			Frame2.Name = "MainBox"
			Frame2.AnchorPoint = Vector2.new(0.5, 1)
			Frame2.Position = UDim2.new(0.5, 0, 0, -10)
			Frame2.Size = UDim2.new(0, 68, 0, 22)
			Frame2.BackgroundColor3 = Color3.fromRGB(16, 16, 18)
			Frame2.BackgroundTransparency = 0.25
			Frame2.BorderSizePixel = 0
			Frame2.Parent = _G.Neox.Spectator.Gui
			Instance.new("UICorner", Frame2).CornerRadius = UDim.new(0, 8)

			local UIGradient = Instance.new("UIGradient")

			UIGradient.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.3, 0.4),
				NumberSequenceKeypoint.new(1, 1)
			})
			UIGradient.Parent = Frame2

			local UIListLayout = Instance.new("UIListLayout", Frame2)

			UIListLayout.FillDirection = Enum.FillDirection.Horizontal
			UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
			UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
			UIListLayout.Padding = UDim.new(0, 6)

			local ImageLabel = Instance.new("ImageLabel", Frame2)

			ImageLabel.Size = UDim2.new(0, 15, 0, 15)
			ImageLabel.BackgroundTransparency = 1
			ImageLabel.Image = "rbxassetid://13321848320"
			ImageLabel.ImageColor3 = Color3.fromRGB(225, 225, 225)
			_G.Neox.Spectator.Label = Instance.new("TextLabel", Frame2)
			_G.Neox.Spectator.Label.BackgroundTransparency = 1
			_G.Neox.Spectator.Label.Font = Enum.Font.GothamMedium
			_G.Neox.Spectator.Label.Text = "0"
			_G.Neox.Spectator.Label.TextColor3 = Color3.fromRGB(240, 240, 240)
			_G.Neox.Spectator.Label.TextSize = 13
			_G.Neox.Spectator.Label.AutomaticSize = Enum.AutomaticSize.X
		end
		UpdateSpectatorCount = function()
			if not _G.Neox.Spectator.Enabled or not _G.Neox.Spectator.Label then
				return
			end

			local n18 = 0

			for _, player in ipairs(spilled.Players:GetPlayers()) do
				if player.Team and player.Team.Name == "Spectator" then
					n18 += 1
				end
			end

			_G.Neox.Spectator.Label.Text = tostring(n18)

			local MainBox = _G.Neox.Spectator.Gui and _G.Neox.Spectator.Gui:FindFirstChild("MainBox")

			if MainBox then
				MainBox.Size = UDim2.new(0, 55 + (n18 >= 10 and 8 or 0) + (n18 >= 100 and 8 or 0), 0, 22)
			end
		end
		StartSpectatorInfo = function()
			if _G.Neox.Spectator.Enabled then
				return
			end

			_G.Neox.Spectator.Enabled = true
			CreateSpectatorUI()
			UpdateSpectatorCount()
			task.spawn(function()
				while _G.Neox.Spectator.Enabled do
					UpdateSpectatorCount()
					task.wait(1.2)
				end
			end)
			spilled.v323:Notify({
				Title = "Spectator Info",
				Description = "Display shown at the top",
				Duration = 3
			})
		end
		StopSpectatorInfo = function()
			_G.Neox.Spectator.Enabled = false

			if _G.Neox.Spectator.Gui then
				_G.Neox.Spectator.Gui:Destroy()
				_G.Neox.Spectator.Gui = nil
				_G.Neox.Spectator.Label = nil
			end

			spilled.v323:Notify({
				Title = "Spectator Info",
				Description = "Display turned off",
				Duration = 2
			})
		end
		spilled.v1201 = function(p271)
			if p271 then
				StartSpectatorInfo()
			else
				StopSpectatorInfo()
			end
		end
		ScanMapESP = function(p272)
			spilled.v1156(p272)
		end
		ForceRefreshMap = function()
			spilled.v1156(true)

			if _G.Neox.ESPConfig.Master then
				ClearAllESP()
				task.wait(0.1)
				UpdatePlayerESP()
				UpdateSCPESP()
				UpdateStaticESP()
			end
		end
		task.spawn(function()
			task.wait(2)
			ScanMapESP()
		end)
		spilled.LocalPlayer.CharacterAdded:Connect(function()
			task.wait(1.5)
			ScanMapESP()

			if _G.Neox.ESPConfig.Master then
				task.spawn(function()
					task.wait(0.5)
					ClearAllESP()
					task.wait(0.2)
					UpdatePlayerESP()
					UpdateSCPESP()
					UpdateStaticESP()
				end)
			end
		end)
		workspace.ChildAdded:Connect(function(child)
			if child.Name == "Map" then
				task.wait(1)
				ScanMapESP(true)

				if _G.Neox.ESPConfig.Master then
					pcall(UpdatePlayerESP)
					pcall(UpdateSCPESP)
					pcall(UpdateStaticESP)
				end

				ReapplyPerformanceDelayed()

				if _G.Neox.LowGFX.Enabled then
					table.clear(_G.Neox.LowGFX.Saved)
					task.wait(1.5)
					ApplyLowGFX()
					task.wait(2.5)

					if _G.Neox.LowGFX.Enabled then
						ApplyLowGFX()
					end
				end
			end
		end)
		task.spawn(function()
			while _G.Neox.ScriptAlive do
				task.wait(40)

				if _G.Neox.ESPConfig.Master then
					ScanMapESP()

					if _G.Neox.ESPConfig.Master then
						pcall(UpdateStaticESP)
						pcall(UpdatePlayerESP)
						pcall(UpdateSCPESP)
					end
				end
			end
		end)
	end

	local function v1202()
		local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")

		if not PlayerGui then
			return nil
		end

		local SurvivorMob = PlayerGui:FindFirstChild("Survivor-mob")

		if not SurvivorMob then
			return nil
		end

		local Controls = SurvivorMob:FindFirstChild("Controls")

		if not Controls then
			return nil
		end

		local sprint = Controls:FindFirstChild("sprint")

		if not sprint then
			return nil
		end

		if sprint:IsA("GuiButton") then
			return sprint
		end

		local icon = sprint:FindFirstChild("icon")

		if icon and icon:IsA("GuiButton") then
			return icon
		end

		if icon and icon.Parent then
			if icon.Parent:IsA("GuiButton") then
				return icon.Parent
			end
		end

		if sprint.Parent then
			if sprint.Parent:IsA("GuiButton") then
				return sprint.Parent
			end
		end

		return sprint
	end

	do
		local function v1208()
			local v1209 = v1202()

			if not v1209 then
				return false
			end

			pcall(function()
				if type(firesignal) == "function" then
					firesignal(v1209.MouseButton1Click)
					firesignal(v1209.MouseButton1Down)
					task.wait(0.04)
					firesignal(v1209.MouseButton1Up)
				else
					local AbsolutePosition = v1209.AbsolutePosition
					local AbsoluteSize = v1209.AbsoluteSize
					local guiInset = GuiService:GetGuiInset()
					local v1213 = AbsolutePosition.X + AbsoluteSize.X / 2 + guiInset.X
					local v1214 = AbsolutePosition.Y + AbsoluteSize.Y / 2 + guiInset.Y

					spilled.VirtualInputManager:SendTouchEvent(9901, 0, v1213, v1214)
					task.wait(0.04)
					spilled.VirtualInputManager:SendTouchEvent(9901, 2, v1213, v1214)
				end
			end)

			return true
		end
		local function v1215()
			local Character = spilled.LocalPlayer.Character

			if not Character then
				return false
			end

			local Humanoid = Character:FindFirstChildOfClass("Humanoid")

			if not Humanoid then
				return false
			end

			if Humanoid.MoveDirection.Magnitude > 0.12 then
				return true
			end

			local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

			if HumanoidRootPart then
				local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity

				if Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude > 1.5 then
					return true
				end
			end

			return false
		end
		local function v1220()
			local Character = spilled.LocalPlayer.Character

			if Character then
				return Character:GetAttribute("Crouching") == true or Character:GetAttribute("Crouchingserver") == true
			end

			return false
		end

		local v1222

		do
			do
				local function v1223()
					local Character = spilled.LocalPlayer.Character

					if Character then
						return Character:GetAttribute("Sprinting") == true or Character:GetAttribute("IsRunning") == true
					end

					return false
				end

				spilled.v1224 = function()
					if _G.Neox.AutoRun.MobileThread then
						return
					end

					_G.Neox.AutoRun.MobileThread = task.spawn(function()
						while _G.Neox.AutoRun.Mobile do
							local v1225 = v1215()
							local v1226 = v1220()
							local v1227 = v1223()

							if v1226 then
								if v1227 then
									v1208()
								end
							elseif v1225 and not v1227 then
								v1208()
							elseif not v1225 and v1227 then
								v1208()
							end

							task.wait(0.12)
						end

						_G.Neox.AutoRun.MobileThread = nil
					end)
				end
				spilled.v1228 = function()
					_G.Neox.AutoRun.Mobile = false

					if _G.Neox.AutoRun.MobileThread then
						task.cancel(_G.Neox.AutoRun.MobileThread)
						_G.Neox.AutoRun.MobileThread = nil
					end

					if v1223() then
						v1208()
					end
				end
				task.spawn(function()
					while _G.Neox.ScriptAlive do
						task.wait(0.1)

						if not _G.Neox.ScriptAlive then
							break
						end

						if not spilled.UserInputService.TouchEnabled and _G.Neox.COOLDOWN <= tick() - _G.Neox.lastActionTime then
							local autoVaultEnabled = _G.Neox.autoVaultEnabled
							local autoPalletSlideEnabled = _G.Neox.autoPalletSlideEnabled

							if autoVaultEnabled or autoPalletSlideEnabled then
								local pcprompts = spilled.PlayerGui:FindFirstChild("pcprompts")
								local Frame2 = pcprompts and pcprompts:FindFirstChild("Frame")

								if Frame2 then
									local VaultPromptGui = Frame2:FindFirstChild("VaultPromptGui")
									local PalletSlidePromptGui = Frame2:FindFirstChild("PalletSlidePromptGui")

									if autoVaultEnabled and VaultPromptGui and VaultPromptGui.Visible or autoPalletSlideEnabled and PalletSlidePromptGui and PalletSlidePromptGui.Visible then
										spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
										task.wait(0.01)
										spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
										_G.Neox.lastActionTime = tick()
									end
								end
							end
						end
					end
				end)

				local function v1234()
					if not spilled.UserInputService.TouchEnabled then
						return
					end

					local SurvivorMob = spilled.PlayerGui:FindFirstChild("Survivor-mob") or spilled.PlayerGui:WaitForChild("Survivor-mob", 8)

					if not SurvivorMob then
						return
					end

					local Controls = SurvivorMob:FindFirstChild("Controls") or SurvivorMob:WaitForChild("Controls", 5)
					local action = Controls

					if Controls then
						action = Controls:FindFirstChild("action") or Controls:WaitForChild("action", 5)
					end

					if not action then
						return
					end

					local t54 = {
						vault = true,
						palletvault = true,
						palletslide = true,
						slide = true
					}

					local function v1239(p273)
						if not p273:IsA("ImageLabel") and not p273:IsA("ImageButton") then
							return
						end

						local v1240 = p273.Name:lower()

						if not t54[v1240] then
							return
						end

						p273:GetPropertyChangedSignal("Visible"):Connect(function()
							if not p273.Visible then
								return
							end

							if tick() - _G.Neox.lastActionTime < _G.Neox.COOLDOWN then
								return
							end

							local pos = v1240:find("vault")
							local v1242 = pos

							if pos then
								if v1240:find("pallet") then
									v1242 = false
								else
									v1242 = true
								end
							end

							local pos2 = v1240:find("pallet") or v1240:find("slide")

							if v1242 and _G.Neox.autoVaultEnabled or pos2 and _G.Neox.autoPalletSlideEnabled then
								pcall(function()
									firesignal(action.MouseButton1Down)
									task.wait(0.01)
									firesignal(action.MouseButton1Up)
								end)
								_G.Neox.lastActionTime = tick()
							end
						end)
					end

					for _, child in pairs(action:GetChildren()) do
						v1239(child)
					end

					action.ChildAdded:Connect(function(child)
						task.wait()
						v1239(child)
					end)
				end

				task.spawn(v1234)
				spilled.LocalPlayer.CharacterAdded:Connect(function()
					task.wait(2)
					v1234()
				end)
				spilled.PlayerGui.ChildAdded:Connect(function(child)
					if child.Name == "Survivor-mob" then
						task.wait(1)
						v1234()
					end
				end)

				local function v1246()
					task.spawn(function()
						local Remotes = spilled.ReplicatedStorage:WaitForChild("Remotes", 10)
						local KillerPerks = Remotes and Remotes:WaitForChild("KillerPerks", 5)
						local kingscourge = KillerPerks and KillerPerks:WaitForChild("kingscourge", 5)
						local KingScourgeStart = kingscourge and kingscourge:WaitForChild("KingScourgeStart", 5)

						if KingScourgeStart then
							KingScourgeStart.OnClientEvent:Connect(function()
								if _G.Neox.Auto.SkillCheckMode == "Random" then
									_G.Neox.State.RandomMode_IsNormal = true
								end
							end)
						end
					end)
				end

				do
					do
						v1246()
					end
				end

				local function v1251()
					if not spilled.PlayerGui then
						return nil
					end

					local SurvivorMob = spilled.PlayerGui:FindFirstChild("Survivor-mob")

					if not SurvivorMob then
						return nil
					end

					local Controls = SurvivorMob:FindFirstChild("Controls")

					if Controls then
						return Controls:FindFirstChild("action") or Controls:FindFirstChild("check")
					end

					return nil
				end
				local function v1254()
					local v1255 = v1251()

					if v1255 and v1255:IsA("GuiObject") and v1255.Visible and type(firesignal) == "function" then
						pcall(function()
							firesignal(v1255.MouseButton1Down)
							task.wait(0.005)
							firesignal(v1255.MouseButton1Up)
						end)

						return true
					end

					if v1255 and v1255:IsA("GuiObject") and v1255.Visible then
						pcall(function()
							local AbsolutePosition = v1255.AbsolutePosition
							local AbsoluteSize = v1255.AbsoluteSize
							local guiInset = GuiService:GetGuiInset()
							local v1259 = 8822 + math.random(1, 9999)

							spilled.VirtualInputManager:SendTouchEvent(v1259, 0, AbsolutePosition.X + AbsoluteSize.X / 2 + guiInset.X, AbsolutePosition.Y + AbsoluteSize.Y / 2 + guiInset.Y)
							task.wait(0.005)
							spilled.VirtualInputManager:SendTouchEvent(v1259, 2, AbsolutePosition.X + AbsoluteSize.X / 2 + guiInset.X, AbsolutePosition.Y + AbsoluteSize.Y / 2 + guiInset.Y)
						end)

						return true
					end

					pcall(function()
						spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
						task.wait(0.005)
						spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
					end)

					return true
				end

				do
					do
						spilled.v1260 = function()
							if _G.Neox.Connections.SkillHeartbeat then
								_G.Neox.Connections.SkillHeartbeat:Disconnect()
								_G.Neox.Connections.SkillHeartbeat = nil
							end

							_G.Neox.Connections.SkillHeartbeat = spilled.RunService.Heartbeat:Connect(function()
								if not _G.Neox.Auto.SkillCheck or _G.Neox.State.busy then
									return
								end

								local SkillCheckPromptGui = spilled.PlayerGui:FindFirstChild("SkillCheckPromptGui")

								if not SkillCheckPromptGui then
									return
								end

								local Check = SkillCheckPromptGui:FindFirstChild("Check")

								if not Check or not Check.Visible then
									_G.Neox.State.RandomMode_IsNormal = false

									return
								end

								local Line = Check:FindFirstChild("Line")
								local Goal = Check:FindFirstChild("Goal")

								if not Line or not Goal then
									return
								end

								local v1264 = _G.Neox.Auto.SkillCheckMode == "Instant"

								if not v1264 then
									v1264 = _G.Neox.Auto.SkillCheckMode == "Random"

									if v1264 then
										if _G.Neox.State.RandomMode_IsNormal then
											v1264 = false
										else
											v1264 = true
										end
									end
								end

								if v1264 then
									Line.Rotation = Goal.Rotation + 109
									_G.Neox.State.busy = true
									task.spawn(function()
										v1254()
										task.wait(0.05)
										_G.Neox.State.busy = false
									end)
								else
									local RandomMode_IsNormal = _G.Neox.Auto.SkillCheckMode == "Normal" or _G.Neox.Auto.SkillCheckMode == "Random" and _G.Neox.State.RandomMode_IsNormal
									local v1266 = Line.Rotation % 360
									local v1267 = Goal.Rotation % 360
									local v1268, v1269

									if RandomMode_IsNormal then
										v1268 = (v1267 + 116) % 360
										v1269 = (v1267 + 140) % 360
									else
										v1268 = (v1267 + 102) % 360
										v1269 = (v1267 + 116) % 360
									end

									local v1270

									if v1269 < v1268 then
										v1270 = v1268 <= v1266 or v1266 <= v1269
									else
										v1270 = v1268 <= v1266 and v1266 <= v1269
									end

									if v1270 then
										_G.Neox.State.busy = true
										task.spawn(function()
											v1254()
											task.wait(0.05)
											_G.Neox.State.busy = false
										end)
									end
								end
							end)
						end
					end
				end

				local RepairEvent = game:GetService("ReplicatedStorage").Remotes.Generator.RepairEvent
				local t55 = {}
				local n19 = 0

				GetAllGenerators = function()
					local now = tick()

					if now - n19 < 5 then
						return t55
					end

					t55 = {}
					n19 = now

					local Map = workspace:FindFirstChild("Map")

					if not Map then
						return t55
					end

					pcall(function()
						for _, descendant in pairs(Map:GetDescendants()) do
							if descendant:IsA("Model") and descendant.Name == "Generator" then
								if descendant:GetAttribute("RepairProgress") ~= nil or descendant:GetAttribute("kickcount") ~= nil or descendant:GetAttribute("ProgressRepair") ~= nil then
									table.insert(t55, descendant)
								end
							end
						end
					end)

					return t55
				end
				_G.Neox.PlayRepairAnim = function()
					local Character = spilled.LocalPlayer.Character

					if not Character then
						return
					end

					local Humanoid = Character:FindFirstChildOfClass("Humanoid")

					if Humanoid then
						local Animator = Humanoid:FindFirstChildOfClass("Animator")

						if Animator then
							if _G.Neox.RepairAnimTrack and _G.Neox.RepairAnimTrack.IsPlaying then
								return
							end

							pcall(function()
								local Animation = Instance.new("Animation")

								Animation.AnimationId = "rbxassetid://92960319113695"
								_G.Neox.RepairAnimTrack = Animator:LoadAnimation(Animation)
								_G.Neox.RepairAnimTrack.Priority = Enum.AnimationPriority.Action
								_G.Neox.RepairAnimTrack:Play()
							end)

							return
						end
					end
				end
				_G.Neox.StopRepairAnim = function()
					if _G.Neox.RepairAnimTrack and _G.Neox.RepairAnimTrack.IsPlaying then
						pcall(function()
							_G.Neox.RepairAnimTrack:Stop()
						end)
					end

					_G.Neox.RepairAnimTrack = nil
				end
				GetGeneratorPoints = function(p274)
					local t56 = {}

					pcall(function()
						for _, child in pairs(p274:GetChildren()) do
							if child.Name:find("GeneratorPoint") and child:IsA("BasePart") then
								table.insert(t56, child)
							end
						end
					end)

					return t56
				end
				_G.Neox.StopAutoRepair = function()
					_G.Neox.StopRepairAnim()

					local AutoCurrentPoint = _G.Neox.AutoCurrentPoint

					_G.Neox.AutoCurrentPoint = nil

					if AutoCurrentPoint then
						pcall(function()
							RepairEvent:FireServer(AutoCurrentPoint, false)
						end)
					end
				end
				_G.Neox.StartAutoRepairLoop = function(p275)
					_G.Neox.AutoCurrentGenModel = p275

					if _G.Neox.AutoRepairThread then
						task.cancel(_G.Neox.AutoRepairThread)
						_G.Neox.AutoRepairThread = nil
					end

					_G.Neox.StopAutoRepair()
					_G.Neox.AutoRepairThread = task.spawn(function()
						while _G.Neox.AutoRepairEnabled and _G.Neox.BypassGenEnabled do
							local Character = spilled.LocalPlayer.Character
							local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

							if HumanoidRootPart then
								local v1288
								local v1289, v1290, v1291 = pairs(GetAllGenerators())

								repeat
									local v1292, v1293 = v1289(v1290, v1291)

									if v1292 == nil then
										break
									end

									for _, v in pairs(GetGeneratorPoints(v1293)) do
										if (HumanoidRootPart.Position - v.Position).Magnitude <= 5 then
											v1288 = v

											break
										end
									end

									v1291 = v1292
								until v1288

								if v1288 then
									_G.Neox.AutoCurrentPoint = v1288

									local now = tick()

									if _G.Neox.AutoFireInterval <= now - _G.Neox.LastFireTime then
										_G.Neox.PlayRepairAnim()
										pcall(function()
											RepairEvent:FireServer(v1288, true)
										end)
										_G.Neox.LastFireTime = now
									end

									task.wait(0.1)
								else
									if _G.Neox.AutoCurrentPoint then
										_G.Neox.StopAutoRepair()
										_G.Neox.AutoRepairEnabled = false

										if _G.Neox.AutoCurrentGenModel then
											_G.Neox.ProcessedGens[_G.Neox.AutoCurrentGenModel] = nil
											_G.Neox.AutoCurrentGenModel = nil
										end

										break
									end

									task.wait(0.1)
								end
							else
								task.wait(0.1)
							end
						end

						_G.Neox.StopAutoRepair()
					end)
				end
				waitForRepairing = function(p276, p277)
					local now = tick()

					while true do
						if (p277 or 1) <= tick() - now then
							return false
						end

						if p276:GetAttribute("IsRepairing") ~= true then
							task.wait(0.05)

							continue
						end

						break
					end

					return true
				end
				RecreateBypassButton = function()
					local BypassGenUI = spilled.CoreGui:FindFirstChild("BypassGenUI")

					if BypassGenUI then
						BypassGenUI:Destroy()
					end

					_G.Neox.BypassUI = Instance.new("ScreenGui")
					_G.Neox.BypassUI.Name = "BypassGenUI"
					_G.Neox.BypassUI.ResetOnSpawn = false
					_G.Neox.BypassUI.IgnoreGuiInset = true
					_G.Neox.BypassUI.Parent = spilled.CoreGui
					_G.Neox.BypassButton = Instance.new("ImageButton")
					_G.Neox.BypassButton.Name = "BypassGenButton"
					_G.Neox.BypassButton.Size = UDim2.new(0, 55, 0, 55)
					_G.Neox.BypassButton.Position = UDim2.new(0.88, 0, 0.55, 0)
					_G.Neox.BypassButton.AnchorPoint = Vector2.new(0.5, 0.5)
					_G.Neox.BypassButton.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
					_G.Neox.BypassButton.BackgroundTransparency = 0.15
					_G.Neox.BypassButton.AutoButtonColor = true
					_G.Neox.BypassButton.Visible = false
					_G.Neox.BypassButton.ZIndex = 10
					_G.Neox.BypassButton.Parent = _G.Neox.BypassUI

					local UICorner = Instance.new("UICorner")

					UICorner.CornerRadius = UDim.new(1, 0)
					UICorner.Parent = _G.Neox.BypassButton

					local UIStroke = Instance.new("UIStroke")

					UIStroke.Color = Color3.fromRGB(255, 255, 255)
					UIStroke.Thickness = 1.5
					UIStroke.Transparency = 0.4
					UIStroke.Parent = _G.Neox.BypassButton

					local TextLabel = Instance.new("TextLabel")

					TextLabel.Size = UDim2.new(1, 0, 1, 0)
					TextLabel.BackgroundTransparency = 1
					TextLabel.Text = "BOOST"
					TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel.TextScaled = true
					TextLabel.Font = Enum.Font.GothamBold
					TextLabel.ZIndex = 11
					TextLabel.Parent = _G.Neox.BypassButton

					local BypassButton = _G.Neox.BypassButton
					local TouchEnabled = _G.Neox.BypassToggleValue and spilled.UserInputService.TouchEnabled

					if TouchEnabled then
						if spilled.UserInputService.KeyboardEnabled then
							TouchEnabled = false
						else
							TouchEnabled = true
						end
					end

					BypassButton.Visible = TouchEnabled
				end
				RecreateBypassButton()
				_G.Neox.DoMultiRepairPlain = function(p278)
					local Parent = p278.Parent

					if _G.Neox.ProcessedGens[Parent] then
						return
					end

					_G.Neox.ProcessedGens[Parent] = true

					local v1305 = GetGeneratorPoints(Parent)
					local Character = spilled.LocalPlayer.Character
					local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

					if not HumanoidRootPart then
						_G.Neox.ProcessedGens[Parent] = nil

						return
					end

					local CFrame_ = HumanoidRootPart.CFrame

					pcall(function()
						for _, v in pairs(v1305) do
							if v ~= p278 and v.Parent then
								HumanoidRootPart.Anchored = true
								HumanoidRootPart.CFrame = v.CFrame
								task.wait(0.15)
								pcall(function()
									RepairEvent:FireServer(v, true)
								end)

								if not waitForRepairing(v, 0.8) then
									pcall(function()
										RepairEvent:FireServer(v, false)
									end)
									task.wait(0.1)
									HumanoidRootPart.CFrame = v.CFrame
									task.wait(0.15)
									pcall(function()
										RepairEvent:FireServer(v, true)
									end)
									waitForRepairing(v, 0.5)
								end

								HumanoidRootPart.Anchored = false
								task.wait(0.05)
							end
						end
					end)
					pcall(function()
						if HumanoidRootPart and HumanoidRootPart.Parent then
							HumanoidRootPart.Anchored = false
							HumanoidRootPart.CFrame = CFrame_
						end
					end)
					task.wait(0.1)

					if _G.Neox.BypassGenMode == "Manual Repair" then
						pcall(function()
							RepairEvent:FireServer(p278, false)
						end)
					elseif _G.Neox.BypassGenMode == "Auto Repair" then
						_G.Neox.AutoRepairEnabled = true
						_G.Neox.StartAutoRepairLoop(Parent)
					end
				end
			end

			_G.Neox.BypassButton.MouseButton1Click:Connect(function()
				if not _G.Neox.BypassGenEnabled then
					return
				end

				local Character = spilled.LocalPlayer.Character
				local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

				if not HumanoidRootPart then
					return
				end

				local v1313
				local huge = math.huge
				local v1315, v1316, v1317 = pairs(GetAllGenerators())
				local v1318 = v1316

				while true do
					local v1319, v1320 = v1315(v1318, v1317)

					if v1319 == nil then
						break
					end

					for _, v in pairs(GetGeneratorPoints(v1320)) do
						local Magnitude = (HumanoidRootPart.Position - v.Position).Magnitude

						if Magnitude < huge then
							huge = Magnitude
							v1313 = v
						end
					end

					v1317 = v1319
				end

				if v1313 and huge <= 8 then
					_G.Neox.DoMultiRepairPlain(v1313)
				else
					spilled.v323:Notify({
						Title = "Gen Boost",
						Description = "You're not near any generator!",
						Duration = 2
					})
				end
			end)
			isGeneratorPromptVisible = function()
				local ok, result = pcall(function()
					return spilled.LocalPlayer.PlayerGui.pcprompts.Frame.GeneratorRepair
				end)
				local Visible = ok and result and result.Visible

				return Visible
			end
			getNearestGenPoint = function()
				local Character = spilled.LocalPlayer.Character
				local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

				if not HumanoidRootPart then
					return nil
				end

				local v1329
				local huge = math.huge
				local v1331, v1332, v1333 = pairs(GetAllGenerators())

				while true do
					local v1334, v1335 = v1331(v1332, v1333)

					if v1334 == nil then
						break
					end

					for _, v in pairs(GetGeneratorPoints(v1335)) do
						local Magnitude = (HumanoidRootPart.Position - v.Position).Magnitude

						if Magnitude < huge then
							huge = Magnitude
							v1329 = v
						end
					end

					v1333 = v1334
				end

				return v1329, huge
			end
			spilled.UserInputService.InputBegan:Connect(function(input, gameProcessed)
				if gameProcessed then
					return
				end

				if input.UserInputType ~= Enum.UserInputType.MouseButton1 then
					return
				end

				if not _G.Neox.BypassGenEnabled then
					return
				end

				if not isGeneratorPromptVisible() then
					return
				end

				local v1339, v1340 = getNearestGenPoint()

				if v1339 and not (v1340 > 8) then
					if _G.Neox.ProcessedGens[v1339.Parent] then
						return
					end

					_G.Neox.DoMultiRepairPlain(v1339)

					return
				end
			end)
			startProcessedGensWatcher = function()
				task.spawn(function()
					local Character
					local HumanoidRootPart
					local v1343
					local v1344
					local v1345
					local v1346
					local v1347
					local v1348
					local v1349
					local v1350
					local v1351
					local v1352
					local v1353
					local v1354
					local n20 = 1

					while true do
						if n20 == 1 then
							if _G.Neox.ScriptAlive then
								n20 = 2
							else
								n20 = 16
							end

							continue
						end

						if n20 == 2 then
							task.wait(2)

							if _G.Neox.ScriptAlive then
								n20 = 3
							else
								n20 = 16
							end

							continue
						end

						if n20 == 3 then
							Character = spilled.LocalPlayer.Character
							HumanoidRootPart = Character

							if Character then
								n20 = 4
							else
								n20 = 5
							end

							continue
						end

						if n20 == 4 then
							HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
							n20 = 5

							continue
						end

						if n20 == 5 then
							if HumanoidRootPart then
								n20 = 6
							else
								n20 = 1
							end

							continue
						end

						if n20 == 6 then
							v1344, v1345, v1343 = pairs(_G.Neox.ProcessedGens)
							n20 = 7

							continue
						end

						if n20 == 7 then
							v1346 = v1344(v1345, v1343)

							if v1346 == nil then
								n20 = 1
							else
								n20 = 8
							end

							continue
						end

						if n20 == 8 then
							v1343 = v1346

							if v1346 and v1346.Parent then
								n20 = 10
							else
								n20 = 9
							end

							continue
						end

						if n20 == 9 then
							_G.Neox.ProcessedGens[v1346] = nil
							n20 = 7

							continue
						end

						if n20 == 10 then
							v1347 = false

							local v1356 = GetGeneratorPoints(v1346)
							local v1357

							v1348, v1349, v1357 = pairs(v1356)
							v1350 = v1344
							v1351 = v1345
							v1352 = v1357
							n20 = 11

							continue
						end

						if n20 == 11 then
							v1353, v1354 = v1348(v1349, v1352)

							if v1353 == nil then
								n20 = 14
							else
								n20 = 12
							end

							continue
						end

						if n20 == 12 then
							v1352 = v1353

							if v1354.Parent and (HumanoidRootPart.Position - v1354.Position).Magnitude <= 10 then
								n20 = 13
							else
								n20 = 11
							end

							continue
						end

						if n20 == 13 then
							v1347 = true
							n20 = 14

							continue
						end

						if n20 == 14 then
							v1343 = v1346
							v1344 = v1350
							v1345 = v1351

							if v1347 then
								n20 = 7
							else
								n20 = 15
							end

							continue
						end

						if n20 == 15 then
							_G.Neox.ProcessedGens[v1346] = nil
							n20 = 7

							continue
						end

						if n20 == 16 then
							break
						end
					end
				end)
			end
			startProcessedGensWatcher()
			INVIS_URL = nil

			do
				local u1358
				local u1359 = false
				local TouchEnabled = spilled.UserInputService.TouchEnabled

				v1222 = TouchEnabled

				do
					if TouchEnabled then
						if spilled.UserInputService.KeyboardEnabled then
							v1222 = false
						else
							v1222 = true
						end
					end

					do
						local function v1361()
							if u1359 then
								return true
							end

							local ok, result = pcall(function()
								return nil
							end)

							if not ok or not result then
								return false
							end

							u1358 = result
							u1359 = true

							return true
						end
						local function v1364(p279)
							if p279 then
								if not u1359 then
									v1361()
								end

								if u1358 then
									u1358.ShowGUI()
								end
							elseif u1358 then
								u1358.HideGUI()
								u1358.Disable()
							end
						end
					end
				end
			end
		end

		local u1365
		local u1366 = false

		local function v1367()
			if u1366 then
				return true
			end

			local function v1368()
				return nil
			end

			local ok, result = pcall(v1368)

			if not ok or not result then
				return false
			end

			u1365 = result
			u1366 = true

			return true
		end

		do
			do
				local function v1371(p280)
					if p280 then
						if not u1366 then
							v1367()
						end

						if u1365 then
							u1365.ShowGUI()
						end
					elseif u1365 then
						u1365.HideGUI()
						u1365.Stop()
					end
				end
			end
		end

		local u1372
		local u1373 = false

		local function v1374()
			if u1373 then
				return true
			end

			local ok, result = pcall(function()
				return nil
			end)

			if not ok or not result then
				return false
			end

			u1372 = result
			u1373 = true

			return true
		end
		local function v1377(p281)
			if p281 then
				if not u1373 then
					v1374()
				end

				if u1372 then
					u1372.ShowGUI()
					spilled.v323:Notify({
						Title = "Dash Lock",
						Description = "Enabled - Right click to lock",
						Duration = 3
					})
				end
			elseif u1372 then
				u1372.HideGUI()
				u1372.Disable()
				spilled.v323:Notify({
					Title = "Dash Lock",
					Description = "Disabled",
					Duration = 2
				})
			end
		end
	end

	local u1378
	local u1379 = false

	do
		local function v1380()
			if u1379 then
				return true
			end

			local ok, result = pcall(function()
				return nil
			end)

			if not ok or not result then
				return false
			end

			u1378 = result
			u1379 = true

			return true
		end

		do
			local function v1383(p282)
				if p282 then
					if not v1380() then
						spilled.v323:Notify({
							Title = "Mask GUI",
							Description = "Failed to load!",
							Duration = 3
						})

						return
					end

					local v1384, v1385 = u1378.Toggle(true)

					if v1384 then
						spilled.v323:Notify({
							Title = "Mask GUI",
							Description = v1385 or "Loaded! (M key)",
							Duration = 3
						})
					else
						spilled.v323:Notify({
							Title = "Mask GUI",
							Description = v1385 or "You are not The Masked!",
							Duration = 3
						})
					end
				elseif u1379 and u1378 then
					u1378.Toggle(false)
					spilled.v323:Notify({
						Title = "Mask GUI",
						Description = "Hidden",
						Duration = 2
					})
				end
			end

			getTargetPartObject = function(p283)
				if _G.Neox.AimConfig.AIM_TargetPart == "Head" then
					return p283:FindFirstChild("Head")
				end

				if _G.Neox.AimConfig.AIM_TargetPart == "Root" or _G.Neox.AimConfig.AIM_TargetPart == "HumanoidRootPart" then
					return p283:FindFirstChild("HumanoidRootPart")
				end

				return p283:FindFirstChild("Torso") or p283:FindFirstChild("UpperTorso") or p283:FindFirstChild("HumanoidRootPart")
			end
			getClosestSurvivor = function()
				local Character = spilled.LocalPlayer.Character
				local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

				if not HumanoidRootPart then
					return nil
				end

				local Veil_FOV = _G.Neox.AimConfig.Veil_FOV
				local v1389
				local vector2 = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2)

				for _, player in ipairs(spilled.Players:GetPlayers()) do
					if player ~= spilled.LocalPlayer and player.Team and player.Team.Name == "Survivors" and player.Character then
						local Character2 = player.Character
						local Humanoid = Character2:FindFirstChildOfClass("Humanoid")
						local v1395 = getTargetPartObject(Character2)

						if Humanoid and Humanoid.Health > 0 and v1395 and (v1395.Position - HumanoidRootPart.Position).Magnitude <= _G.Neox.AimConfig.SPEAR_MaxDist then
							local v1396, v1397 = workspace.CurrentCamera:WorldToViewportPoint(v1395.Position)

							if v1397 then
								local Magnitude = (Vector2.new(v1396.X, v1396.Y) - vector2).Magnitude

								if Magnitude <= Veil_FOV then
									Veil_FOV = Magnitude
									v1389 = v1395
								end
							end
						end
					end
				end

				return v1389
			end
			getBestAimbotTarget = function()
				local v1399
				local v1400 = GetRole()
				local Surv_Aimbot_Radius = _G.Neox.Config.Surv_Aimbot_Radius
				local huge = math.huge
				local vector2 = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2)

				for _, player in ipairs(spilled.Players:GetPlayers()) do
					if player ~= spilled.LocalPlayer and player.Character then
						if player.Character:FindFirstChild("HumanoidRootPart") then
							local v1406 = false

							if v1400 == "Survivor" and _G.Neox.Config.Surv_Aimbot_Enabled and IsKiller(player) then
								v1406 = true
							elseif v1400 == "Killer" and _G.Neox.Config.Killer_Aimbot_Enabled and not IsKiller(player) then
								local Humanoid = player.Character:FindFirstChild("Humanoid")

								if Humanoid and Humanoid.Health > 0 and not IsDowned(player.Character) then
									v1406 = true
								end
							end

							if v1406 then
								local HumanoidRootPart = player.Character.HumanoidRootPart
								local v1409 = GetDistance(HumanoidRootPart.Position)

								if v1400 == "Survivor" then
									if v1409 <= _G.Neox.Config.Surv_Aimbot_MaxDist then
										local v1410, v1411 = workspace.CurrentCamera:WorldToViewportPoint(HumanoidRootPart.Position)

										if not v1411 then
											continue
										end

										local Magnitude = (Vector2.new(v1410.X, v1410.Y) - vector2).Magnitude

										if not (Magnitude < Surv_Aimbot_Radius) then
											continue
										end

										Surv_Aimbot_Radius = Magnitude
										v1399 = HumanoidRootPart

										continue
									end
								end

								if v1400 == "Killer" and v1409 <= _G.Neox.Config.Killer_Aimbot_MaxDist and v1409 < huge then
									huge = v1409
									v1399 = HumanoidRootPart
								end
							end
						end
					end
				end

				return v1399
			end
			getBestKillerAimbotTarget = function()
				local v1413
				local huge = math.huge
				local Character = spilled.LocalPlayer.Character
				local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

				if not HumanoidRootPart then
					return nil
				end

				for _, player in ipairs(spilled.Players:GetPlayers()) do
					if player ~= spilled.LocalPlayer and player.Team and player.Team.Name == "Survivors" and player.Character then
						local Humanoid = player.Character:FindFirstChildOfClass("Humanoid")
						local HumanoidRootPart2 = player.Character:FindFirstChild("HumanoidRootPart")

						if Humanoid and Humanoid.Health > 0 and HumanoidRootPart2 and not IsDowned(player.Character) then
							local Magnitude = (HumanoidRootPart2.Position - HumanoidRootPart.Position).Magnitude

							if Magnitude < huge and Magnitude <= _G.Neox.Config.Killer_Aimbot_MaxDist then
								huge = Magnitude
								v1413 = HumanoidRootPart2
							end
						end
					end
				end

				return v1413
			end
			getKillerTargetForFlash = function()
				local v1422
				local huge = math.huge
				local Character = spilled.LocalPlayer.Character

				if Character then
					local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

					if HumanoidRootPart then
						for _, player in ipairs(spilled.Players:GetPlayers()) do
							if player ~= spilled.LocalPlayer and player.Team and player.Team.Name == "Killer" and player.Character then
								local Humanoid = player.Character:FindFirstChildOfClass("Humanoid")
								local HumanoidRootPart2 = player.Character:FindFirstChild("HumanoidRootPart")

								if Humanoid and Humanoid.Health > 0 and HumanoidRootPart2 and not IsDowned(player.Character) then
									local Magnitude = (HumanoidRootPart2.Position - HumanoidRootPart.Position).Magnitude

									if Magnitude < huge then
										huge = Magnitude
										v1422 = HumanoidRootPart2
									end
								end
							end
						end

						return v1422
					end
				end

				return nil
			end
			NEX_UpdateCureFlaskLaser = function()
				local Character = spilled.LocalPlayer.Character

				if not Character then
					return
				end

				local Position
				local Position2
				local v1434
				local huge = math.huge
				local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

				if HumanoidRootPart then
					local LeftHand = Character:FindFirstChild("LeftHand") or Character:FindFirstChild("Left Arm")

					Position2 = LeftHand and LeftHand.Position or HumanoidRootPart.Position

					for _, player in pairs(spilled.Players:GetPlayers()) do
						if player ~= spilled.LocalPlayer and player.Character then
							if player.Character:FindFirstChild("HumanoidRootPart") and not IsKiller(player) then
								local Magnitude = (player.Character.HumanoidRootPart.Position - HumanoidRootPart.Position).Magnitude

								if Magnitude < huge then
									huge = Magnitude
									v1434 = player
								end
							end
						end
					end
				end

				if v1434 then
					Position = v1434.Character.HumanoidRootPart.Position
				end

				local v1441 = false

				for _, child in pairs(Character:GetChildren()) do
					if child:IsA("LocalScript") and child:GetAttribute("action") == true then
						v1441 = true

						break
					end
				end

				if Position2 and Position and v1441 then
					if not _G.Neox.NEX_CureFlaskLaserPart then
						local Part = Instance.new("Part")

						Part.Name = "FlaskSilentAimLaser"
						Part.Anchored = true
						Part.CanCollide = false
						Part.CanTouch = false
						Part.CastShadow = false
						Part.Material = Enum.Material.Neon
						Part.Color = Color3.fromRGB(255, 50, 50)
						Part.Transparency = 0
						Part.Parent = workspace
						_G.Neox.NEX_CureFlaskLaserPart = Part
					end

					local Magnitude = (Position - Position2).Magnitude

					if Magnitude > 0.1 then
						local NEX_CureFlaskLaserPart = _G.Neox.NEX_CureFlaskLaserPart

						NEX_CureFlaskLaserPart.Size = Vector3.new(0.16, 0.16, Magnitude)
						NEX_CureFlaskLaserPart.CFrame = CFrame.new((Position2 + Position) / 2, Position)
						NEX_CureFlaskLaserPart.Transparency = 0
					end
				elseif _G.Neox.NEX_CureFlaskLaserPart then
					_G.Neox.NEX_CureFlaskLaserPart.Transparency = 1
				end
			end
			NEX_StartCureFlaskLaser = function()
				if _G.Neox.NEX_CureFlaskLaserThread then
					return
				end

				_G.Neox.NEX_CureFlaskLaserThread = spilled.RunService.RenderStepped:Connect(function()
					if _G.Neox.KILLER_FlaskLaser then
						pcall(NEX_UpdateCureFlaskLaser)

						return
					end

					if _G.Neox.NEX_CureFlaskLaserPart then
						pcall(function()
							_G.Neox.NEX_CureFlaskLaserPart:Destroy()
						end)
						_G.Neox.NEX_CureFlaskLaserPart = nil
					end

					if _G.Neox.NEX_CureFlaskLaserThread then
						_G.Neox.NEX_CureFlaskLaserThread:Disconnect()
						_G.Neox.NEX_CureFlaskLaserThread = nil
					end
				end)
			end
			setupSpearInterceptor = function()
				if u330 then
					return
				end

				if not getrawmetatable or not setreadonly then
					return
				end

				local Spearthrow

				pcall(function()
					Spearthrow = spilled.ReplicatedStorage.Remotes.Killers.Veil.Spearthrow
				end)

				local Fall = spilled.ReplicatedStorage:FindFirstChild("Remotes") and spilled.ReplicatedStorage.Remotes:FindFirstChild("Mechanics") and spilled.ReplicatedStorage.Remotes.Mechanics:FindFirstChild("Fall")

				local function v1449(p284, p285, p286, p287)
					local v1450 = math.max(p286, 0.1)
					local v1451 = p284 * p284
					local v1452 = v1451 * v1451 - p285 * (p285 * v1450 * v1450 + 2 * p287 * v1451)
					local v1453 = v1452

					if v1452 < 0 then
						v1453 = 0
					end

					local v1454 = math.atan((v1451 - math.sqrt(v1453)) / (p285 * v1450))

					return v1454, v1450 / (p284 * math.cos(v1454))
				end

				local v1455 = getrawmetatable(game)

				setreadonly(v1455, false)

				local __namecall = v1455.__namecall

				local function v1457(p288, ...)
					local v1458 = getnamecallmethod()

					if (v1458 == "FireServer" or v1458 == "fireServer" or v1458 == "InvokeServer") and not checkcaller() and typeof(p288) == "Instance" then
						if _G.Neox.NoFall.Enabled and Fall and p288 == Fall then
							return __namecall(p288, unpack({
								0,
								...
							}))
						end

						if _G.Neox.AntiBlindEnabled and _G.Neox.GotBlindedRemote and p288 == _G.Neox.GotBlindedRemote and spilled.LocalPlayer.Team and spilled.LocalPlayer.Team.Name == "Killer" then
							return nil
						end

						if _G.Neox.BulletBlockConfig.Enabled and p288.Name == "Fire" then
							local Parent = p288.Parent

							if Parent and Parent.Name == "Twist of Fate" then
								return nil
							end
						end

						if _G.Neox.KILLER_SilentAimFlask and p288.Name == "ThrowFlask" then
							local t57 = { ... }
							local v1461
							local huge = math.huge
							local Position = spilled.LocalPlayer.Character and spilled.LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and spilled.LocalPlayer.Character.HumanoidRootPart.Position

							if Position then
								for _, player in pairs(spilled.Players:GetPlayers()) do
									if player ~= spilled.LocalPlayer and player.Character then
										if player.Character:FindFirstChild("HumanoidRootPart") and not IsKiller(player) then
											local Magnitude = (player.Character.HumanoidRootPart.Position - Position).Magnitude

											if Magnitude < huge then
												huge = Magnitude
												v1461 = player
											end
										end
									end
								end
							end

							if v1461 and t57[2] and typeof(t57[2]) == "Vector3" then
								t57[1] = (v1461.Character.HumanoidRootPart.Position - t57[2]).Unit
								setnamecallmethod(v1458)

								return __namecall(p288, unpack(t57))
							end
						end

						if v1458 == "FireServer" and typeof(p288) == "Instance" and string.lower(tostring(p288.Name)) == "updatecharacterlook" then
							if _G.Neox and _G.Neox.Utility and _G.Neox.Utility.InvisEnabled then
								local t58 = {}

								for i, v in ipairs({ ... }) do
									if typeof(v) == "CFrame" then
										t58[i] = v * CFrame.new(0, 5000, 0)
									else
										t58[i] = v
									end
								end

								return __namecall(p288, unpack(t58))
							end
						end

						if p288.ClassName == "RemoteEvent" and p288.Name == "Spearthrow" and _G.Neox.AimConfig.Aim_SilentVeilV2 then
						end
					end

					return __namecall(p288, ...)
				end

				v1455.__namecall = newcclosure(v1457)
				setreadonly(v1455, true)
				u330 = true
			end

			do
				local function v1470()
					local Items = spilled.ReplicatedStorage:FindFirstChild("Remotes") and spilled.ReplicatedStorage.Remotes:FindFirstChild("Items")
					local Flashlight = Items and Items:FindFirstChild("Flashlight")

					if Flashlight then
						_G.Neox.GotBlindedRemote = Flashlight:FindFirstChild("GotBlinded")
					end
				end

				do
					task.spawn(function()
						task.wait(1)
						v1470()
						setupSpearInterceptor()
					end)
					spilled.LocalPlayer.CharacterAdded:Connect(function()
						task.wait(1)
						v1470()
					end)
				end
			end

			do
				Connections_ = Connections or {}
				v325 = function()
					if Connections_.LeapBypass then
						task.cancel(Connections_.LeapBypass)
						Connections_.LeapBypass = nil
					end

					Connections_.LeapBypass = task.spawn(function()
						local v1473
						local v1474
						local v1475
						local v1476
						local v1477
						local v1478
						local v1479
						local v1480
						local v1481
						local v1482
						local v1483
						local v1484
						local v1485
						local v1486
						local v1487
						local v1488
						local v1489
						local v1490
						local v1491
						local v1492
						local n21 = 1

						while true do
							if n21 == 1 then
								v1473 = nil
								v1474 = nil
								v1475, v1476, v1477 = pairs(getgc(true))
								n21 = 2

								continue
							end

							if n21 == 2 then
								v1478, v1479 = v1475(v1476, v1477)

								if v1478 == nil then
									n21 = 9
								else
									n21 = 3
								end

								continue
							end

							if n21 == 3 then
								v1477 = v1478

								if type(v1479) == "function" and islclosure(v1479) then
									n21 = 4
								else
									n21 = 2
								end

								continue
							end

							if n21 == 4 then
								v1480 = debug.getinfo(v1479)

								if v1480.name == "tryActivate" then
									n21 = 5
								else
									n21 = 6
								end

								continue
							end

							if n21 == 5 then
								v1473 = v1479
								n21 = 6

								continue
							end

							if n21 == 6 then
								if v1480.name == "playM2Animation" then
									n21 = 7
								else
									n21 = 8
								end

								continue
							end

							if n21 == 7 then
								v1474 = v1479
								n21 = 8

								continue
							end

							if n21 == 8 then
								if v1473 then
									if v1474 then
										n21 = 9

										continue
									end
								end

								n21 = 2

								continue
							end

							if n21 == 9 then
								if v1473 or v1474 then
									n21 = 10
								else
									n21 = 20
								end

								continue
							end

							if n21 == 10 then
								if task.wait(0.1) and _G.Neox.BypassLeapEnabled then
									n21 = 12
								else
									n21 = 11
								end

								continue
							end

							if n21 == 11 then
								break
							end

							if n21 == 12 then
								v1482, v1483, v1481 = pairs({
									v1473,
									v1474
								})
								n21 = 13

								continue
							end

							if n21 == 13 then
								v1484, v1485 = v1482(v1483, v1481)

								if v1484 == nil then
									n21 = 10
								else
									n21 = 14
								end

								continue
							end

							if n21 == 14 then
								v1481 = v1484

								if v1485 then
									n21 = 15
								else
									n21 = 13
								end

								continue
							end

							if n21 == 15 then
								local v1494

								v1486, v1487, v1494 = pairs(debug.getupvalues(v1485))
								v1488 = v1482
								v1489 = v1483
								v1490 = v1494
								n21 = 16

								continue
							end

							if n21 == 16 then
								v1491, v1492 = v1486(v1487, v1490)

								if v1491 == nil then
									n21 = 19
								else
									n21 = 17
								end

								continue
							end

							if n21 == 17 then
								v1490 = v1491

								if type(v1492) == "boolean" and v1492 == true then
									n21 = 18
								else
									n21 = 16
								end

								continue
							end

							if n21 == 18 then
								debug.setupvalue(v1485, v1491, false)
								n21 = 16

								continue
							end

							if n21 ~= 19 then
								if n21 ~= 20 then
									continue
								end

								warn("[NEOX HUB] Hidden skill function not found.")

								return
							end

							v1481 = v1484
							v1482 = v1488
							v1483 = v1489
							n21 = 13
						end
					end)
				end
			end
		end
	end

	local u1495 = false

	local function v1496()
		if GetRole() ~= "Killer" then
			return
		end

		local SelectedKiller = spilled.LocalPlayer:FindFirstChild("SelectedKiller")
		local Value = SelectedKiller and SelectedKiller.Value or spilled.LocalPlayer:GetAttribute("SelectedKiller")

		if Value and string.find(string.lower(tostring(Value)), "abyss") then
			pcall(function()
				local corrupt = spilled.ReplicatedStorage:FindFirstChild("Remotes"):FindFirstChild("Killers"):FindFirstChild("Abysswalker"):FindFirstChild("corrupt")

				if corrupt then
					corrupt:FireServer()
				end
			end)
		end
	end
	local function v1500()
		if u1495 then
			return
		end

		u1495 = true
		task.spawn(function()
			while u1495 and _G.Neox.InfAbyssalEnabled do
				if GetRole() ~= "Killer" then
					break
				end

				v1496()
				task.wait(0.5)
			end
		end)
	end

	do
		do
			v326 = function()
				u1495 = false
			end
			spilled.UserInputService.InputBegan:Connect(function(input, gameProcessed)
				if gameProcessed then
					return
				end

				if _G.Neox.InfAbyssalEnabled and input.KeyCode == Enum.KeyCode.Q then
					v1500()
				end
			end)
			spilled.UserInputService.InputEnded:Connect(function(input)
				if input.KeyCode == Enum.KeyCode.Q then
					v326()
				end
			end)
			task.spawn(function()
				while _G.Neox.ScriptAlive do
					task.wait(0.5)

					if not _G.Neox.ScriptAlive then
						break
					end

					if _G.Neox.InfAbyssalEnabled and GetRole() == "Killer" then
						local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")

						if PlayerGui then
							local v1502

							for _, child in pairs(PlayerGui:GetChildren()) do
								if string.sub(child.Name, -4) == "-mob" and child.Name ~= "Survivor-mob" then
									v1502 = child

									break
								end
							end

							if v1502 then
								local Controls = v1502:FindFirstChild("Controls")

								if Controls then
									local move2 = Controls:FindFirstChild("move2")

									if move2 and move2.Visible then
										v1500()
									else
										v326()
									end
								end
							end
						end
					else
						v326()
					end
				end
			end)
		end
	end

	EnableInfiniteLunge = function()
		_G.Neox.InfiniteLungeEnabled = true

		local Character = spilled.LocalPlayer.Character

		if Character then
			Character:SetAttribute("lungeboost", 999)

			if _G.Neox.InfLungeAttrConn then
				_G.Neox.InfLungeAttrConn:Disconnect()
			end

			_G.Neox.InfLungeAttrConn = Character:GetAttributeChangedSignal("lungeboost"):Connect(function()
				if _G.Neox.InfiniteLungeEnabled and Character:GetAttribute("lungeboost") ~= 999 then
					Character:SetAttribute("lungeboost", 999)
				end
			end)
		end

		spilled.v323:Notify({
			Title = "Infinite Lunge",
			Description = "Enabled (999x)",
			Duration = 3
		})
	end
	DisableInfiniteLunge = function()
		_G.Neox.InfiniteLungeEnabled = false

		if _G.Neox.InfLungeAttrConn then
			_G.Neox.InfLungeAttrConn:Disconnect()
			_G.Neox.InfLungeAttrConn = nil
		end

		local Character = spilled.LocalPlayer.Character

		if Character then
			Character:SetAttribute("lungeboost", 1)
		end

		spilled.v323:Notify({
			Title = "Infinite Lunge",
			Description = "Disabled",
			Duration = 2
		})
	end
	spilled.LocalPlayer.CharacterAdded:Connect(function(character)
		task.wait(0.8)

		if _G.Neox.InfiniteLungeEnabled and character then
			character:SetAttribute("lungeboost", 999)
		end
	end)
	StopCounterParry = function()
		_G.Neox.CounterParry.Enabled = false

		if _G.Neox.CounterParry.Thread then
			task.cancel(_G.Neox.CounterParry.Thread)
			_G.Neox.CounterParry.Thread = nil
		end

		if _G.Neox.CounterParry.Track then
			pcall(function()
				_G.Neox.CounterParry.Track:Stop()
			end)
			_G.Neox.CounterParry.Track = nil
		end
	end
	StartCounterParry = function()
		if _G.Neox.CounterParry.Thread then
			return
		end

		_G.Neox.CounterParry.Thread = task.spawn(function()
			local state = 1
			local Character, Humanoid, Animator, HumanoidRootPart, track, v1515, Distance, v1517, v1518, v1519, v1520, v1521, HumanoidRootPart2, n22, n23, n24

			while true do
				if state <= 3 then
					if state == 1 then
						Character = nil
						Humanoid = nil
						Animator = nil
						HumanoidRootPart = nil
						track = nil
						v1515 = nil
						Distance = nil
						v1517 = nil
						v1518 = nil
						v1519 = nil
						v1520 = nil
						v1521 = nil
						HumanoidRootPart2 = nil
						n22 = 1
						state = 2
					elseif state == 2 then
						if n22 == 1 then
							state = 3
						else
							state = 6
						end
					elseif state == 3 then
						if _G.Neox.CounterParry.Enabled and _G.Neox.ScriptAlive then
							state = 5
						else
							state = 4
						end
					end
				elseif state <= 6 then
					if state == 4 then
						n22 = 2
						state = 2
					elseif state == 5 then
						n22 = 3
						state = 2
					elseif state == 6 then
						if n22 == 2 then
							state = 7
						else
							state = 8
						end
					end
				elseif state <= 9 then
					if state == 7 then
						_G.Neox.CounterParry.Thread = nil

						return
					end

					if state == 8 then
						if n22 == 3 then
							state = 9
						else
							state = 12
						end
					elseif state == 9 then
						Character = spilled.LocalPlayer.Character

						if Character and Character.Parent and GetRole() == "Killer" then
							state = 11
						else
							state = 10
						end
					end
				elseif state <= 12 then
					if state == 10 then
						n22 = 4
						state = 2
					elseif state == 11 then
						n22 = 5
						state = 2
					elseif state == 12 then
						if n22 == 4 then
							state = 13
						else
							state = 14
						end
					end
				elseif state <= 15 then
					if state == 13 then
						task.wait(0.4)
						n22 = 1
						state = 2
					elseif state == 14 then
						if n22 == 5 then
							state = 53
						else
							state = 15
						end
					elseif state == 15 then
						if n22 == 6 then
							state = 57
						else
							state = 16
						end
					end
				elseif state <= 18 then
					if state == 16 then
						if n22 == 7 then
							state = 59
						else
							state = 17
						end
					elseif state == 17 then
						if n22 == 8 then
							state = 18
						else
							state = 19
						end
					elseif state == 18 then
						task.wait(0.3)
						n22 = 1
						state = 2
					end
				elseif state <= 21 then
					if state == 19 then
						if n22 == 9 then
							state = 20
						else
							state = 23
						end
					elseif state == 20 then
						if _G.Neox.CounterParry.Track and _G.Neox.CounterParry.Track.Parent ~= nil then
							state = 22
						else
							state = 21
						end
					elseif state == 21 then
						n22 = 10
						state = 2
					end
				elseif state <= 24 then
					if state == 22 then
						n22 = 13
						state = 2
					elseif state == 23 then
						if n22 == 10 then
							state = 139
						else
							state = 24
						end
					elseif state == 24 then
						if n22 == 11 then
							state = 25
						else
							state = 26
						end
					end
				elseif state <= 27 then
					if state == 25 then
						task.wait(0.5)
						n22 = 1
						state = 2
					elseif state == 26 then
						if n22 == 12 then
							state = 27
						else
							state = 28
						end
					elseif state == 27 then
						_G.Neox.CounterParry.Track = track
						n22 = 13
						state = 2
					end
				elseif state <= 30 then
					if state == 28 then
						if n22 == 13 then
							state = 147
						else
							state = 29
						end
					elseif state == 29 then
						if n22 == 14 then
							state = 149
						else
							state = 30
						end
					elseif state == 30 then
						if n22 == 15 then
							state = 31
						else
							state = 34
						end
					end
				elseif state <= 33 then
					if state == 31 then
						v1519 = v1520

						if v1521 ~= spilled.LocalPlayer and v1521.Team and v1521.Team.Name == "Survivors" then
							state = 32
						else
							state = 33
						end
					elseif state == 32 then
						n22 = 16
						state = 2
					elseif state == 33 then
						n22 = 14
						state = 2
					end
				elseif state <= 36 then
					if state == 34 then
						if n22 == 16 then
							state = 35
						else
							state = 38
						end
					elseif state == 35 then
						local Character2 = v1521.Character

						HumanoidRootPart2 = Character2

						if Character2 then
							state = 37
						else
							state = 36
						end
					elseif state == 36 then
						n22 = 18
						state = 2
					end
				elseif state <= 39 then
					if state == 37 then
						n22 = 17
						state = 2
					elseif state == 38 then
						if n22 == 17 then
							state = 39
						else
							state = 98
						end
					elseif state == 39 then
						HumanoidRootPart2 = v1521.Character:FindFirstChild("HumanoidRootPart")
						n23 = 18
						state = 40
					end
				elseif state <= 42 then
					if state == 40 then
						if n23 == 1 then
							state = 41
						else
							state = 44
						end
					elseif state == 41 then
						if _G.Neox.CounterParry.Enabled and _G.Neox.ScriptAlive then
							state = 43
						else
							state = 42
						end
					elseif state == 42 then
						n23 = 2
						state = 40
					end
				elseif state <= 45 then
					if state == 43 then
						n23 = 3
						state = 40
					elseif state == 44 then
						if n23 == 2 then
							state = 45
						else
							state = 46
						end
					elseif state == 45 then
						_G.Neox.CounterParry.Thread = nil

						return
					end
				elseif state <= 48 then
					if state == 46 then
						if n23 == 3 then
							state = 47
						else
							state = 50
						end
					elseif state == 47 then
						Character = spilled.LocalPlayer.Character

						if Character and Character.Parent and GetRole() == "Killer" then
							state = 49
						else
							state = 48
						end
					elseif state == 48 then
						n23 = 4
						state = 40
					end
				elseif state <= 51 then
					if state == 49 then
						n23 = 5
						state = 40
					elseif state == 50 then
						if n23 == 4 then
							state = 51
						else
							state = 52
						end
					elseif state == 51 then
						task.wait(0.4)
						n23 = 1
						state = 40
					end
				elseif state <= 54 then
					if state == 52 then
						if n23 == 5 then
							state = 53
						else
							state = 56
						end
					elseif state == 53 then
						Humanoid = Character:FindFirstChildOfClass("Humanoid")
						Animator = Humanoid

						if Humanoid then
							state = 55
						else
							state = 54
						end
					elseif state == 54 then
						n23 = 7
						state = 40
					end
				elseif state <= 57 then
					if state == 55 then
						n23 = 6
						state = 40
					elseif state == 56 then
						if n23 == 6 then
							state = 57
						else
							state = 58
						end
					elseif state == 57 then
						Animator = Humanoid:FindFirstChildOfClass("Animator")
						n23 = 7
						state = 40
					end
				elseif state <= 60 then
					if state == 58 then
						if n23 == 7 then
							state = 59
						else
							state = 62
						end
					elseif state == 59 then
						HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

						if Animator and HumanoidRootPart then
							state = 61
						else
							state = 60
						end
					elseif state == 60 then
						n23 = 8
						state = 40
					end
				elseif state <= 63 then
					if state == 61 then
						n23 = 9
						state = 40
					elseif state == 62 then
						if n23 == 8 then
							state = 63
						else
							state = 64
						end
					elseif state == 63 then
						task.wait(0.3)
						n23 = 1
						state = 40
					end
				elseif state <= 66 then
					if state == 64 then
						if n23 == 9 then
							state = 65
						else
							state = 68
						end
					elseif state == 65 then
						if _G.Neox.CounterParry.Track and _G.Neox.CounterParry.Track.Parent ~= nil then
							state = 67
						else
							state = 66
						end
					elseif state == 66 then
						n23 = 10
						state = 40
					end
				elseif state <= 69 then
					if state == 67 then
						n23 = 13
						state = 40
					elseif state == 68 then
						if n23 == 10 then
							state = 139
						else
							state = 69
						end
					elseif state == 69 then
						if n23 == 11 then
							state = 70
						else
							state = 71
						end
					end
				elseif state <= 72 then
					if state == 70 then
						task.wait(0.5)
						n23 = 1
						state = 40
					elseif state == 71 then
						if n23 == 12 then
							state = 72
						else
							state = 73
						end
					elseif state == 72 then
						_G.Neox.CounterParry.Track = track
						n23 = 13
						state = 40
					end
				elseif state <= 75 then
					if state == 73 then
						if n23 == 13 then
							state = 147
						else
							state = 74
						end
					elseif state == 74 then
						if n23 == 14 then
							state = 149
						else
							state = 75
						end
					elseif state == 75 then
						if n23 == 15 then
							state = 76
						else
							state = 79
						end
					end
				elseif state <= 78 then
					if state == 76 then
						v1519 = v1520

						if v1521 ~= spilled.LocalPlayer and v1521.Team and v1521.Team.Name == "Survivors" then
							state = 77
						else
							state = 78
						end
					elseif state == 77 then
						n23 = 16
						state = 40
					elseif state == 78 then
						n23 = 14
						state = 40
					end
				elseif state <= 81 then
					if state == 79 then
						if n23 == 16 then
							state = 80
						else
							state = 83
						end
					elseif state == 80 then
						local Character2 = v1521.Character

						HumanoidRootPart2 = Character2

						if Character2 then
							state = 82
						else
							state = 81
						end
					elseif state == 81 then
						n23 = 18
						state = 40
					end
				elseif state <= 84 then
					if state == 82 then
						n23 = 17
						state = 40
					elseif state == 83 then
						if n23 == 17 then
							state = 39
						else
							state = 84
						end
					elseif state == 84 then
						if n23 == 18 then
							state = 85
						else
							state = 89
						end
					end
				elseif state <= 87 then
					if state == 85 then
						if HumanoidRootPart2 then
							state = 86
						else
							state = 87
						end
					elseif state == 86 then
						if (HumanoidRootPart.Position - HumanoidRootPart2.Position).Magnitude <= Distance then
							state = 88
						else
							state = 87
						end
					elseif state == 87 then
						n23 = 14
						state = 40
					end
				elseif state <= 90 then
					if state == 88 then
						n23 = 19
						state = 40
					elseif state == 89 then
						if n23 == 19 then
							state = 90
						else
							state = 91
						end
					elseif state == 90 then
						v1515 = true
						n23 = 20
						state = 40
					end
				elseif state <= 93 then
					if state == 91 then
						if n23 == 20 then
							state = 92
						else
							state = 95
						end
					elseif state == 92 then
						if v1515 and _G.Neox.CounterParry.Track then
							state = 94
						else
							state = 93
						end
					elseif state == 93 then
						n23 = 22
						state = 40
					end
				elseif state <= 96 then
					if state == 94 then
						n23 = 21
						state = 40
					elseif state == 95 then
						if n23 == 21 then
							state = 109
						else
							state = 96
						end
					elseif state == 96 then
						if n23 == 22 then
							state = 97
						else
							state = 40
						end
					end
				elseif state <= 99 then
					if state == 97 then
						task.wait(_G.Neox.CounterParry.Interval)
						n23 = 1
						state = 40
					elseif state == 98 then
						if n22 == 18 then
							state = 99
						else
							state = 102
						end
					elseif state == 99 then
						if HumanoidRootPart2 and (HumanoidRootPart.Position - HumanoidRootPart2.Position).Magnitude <= Distance then
							state = 101
						else
							state = 100
						end
					end
				elseif state <= 102 then
					if state == 100 then
						n22 = 14
						state = 2
					elseif state == 101 then
						n22 = 19
						state = 2
					elseif state == 102 then
						if n22 == 19 then
							state = 103
						else
							state = 104
						end
					end
				elseif state <= 105 then
					if state == 103 then
						v1515 = true
						n22 = 20
						state = 2
					elseif state == 104 then
						if n22 == 20 then
							state = 105
						else
							state = 108
						end
					elseif state == 105 then
						if v1515 and _G.Neox.CounterParry.Track then
							state = 107
						else
							state = 106
						end
					end
				elseif state <= 108 then
					if state == 106 then
						n22 = 22
						state = 2
					elseif state == 107 then
						n22 = 21
						state = 2
					elseif state == 108 then
						if n22 == 21 then
							state = 109
						else
							state = 175
						end
					end
				elseif state <= 111 then
					if state == 109 then
						pcall(function()
							_G.Neox.CounterParry.Track:Play()
							_G.Neox.CounterParry.Track:AdjustWeight(0)
						end)
						task.wait(0.05)
						pcall(function()
							_G.Neox.CounterParry.Track:Stop()
						end)
						n24 = 22
						state = 110
					elseif state == 110 then
						if n24 == 1 then
							state = 111
						else
							state = 114
						end
					elseif state == 111 then
						if _G.Neox.CounterParry.Enabled and _G.Neox.ScriptAlive then
							state = 113
						else
							state = 112
						end
					end
				elseif state <= 114 then
					if state == 112 then
						n24 = 2
						state = 110
					elseif state == 113 then
						n24 = 3
						state = 110
					elseif state == 114 then
						if n24 == 2 then
							state = 115
						else
							state = 116
						end
					end
				elseif state <= 117 then
					if state == 115 then
						_G.Neox.CounterParry.Thread = nil

						return
					end

					if state == 116 then
						if n24 == 3 then
							state = 117
						else
							state = 120
						end
					elseif state == 117 then
						Character = spilled.LocalPlayer.Character

						if Character and Character.Parent and GetRole() == "Killer" then
							state = 119
						else
							state = 118
						end
					end
				elseif state <= 120 then
					if state == 118 then
						n24 = 4
						state = 110
					elseif state == 119 then
						n24 = 5
						state = 110
					elseif state == 120 then
						if n24 == 4 then
							state = 121
						else
							state = 122
						end
					end
				elseif state <= 123 then
					if state == 121 then
						task.wait(0.4)
						n24 = 1
						state = 110
					elseif state == 122 then
						if n24 == 5 then
							state = 123
						else
							state = 126
						end
					elseif state == 123 then
						Humanoid = Character:FindFirstChildOfClass("Humanoid")
						Animator = Humanoid

						if Humanoid then
							state = 125
						else
							state = 124
						end
					end
				elseif state <= 126 then
					if state == 124 then
						n24 = 7
						state = 110
					elseif state == 125 then
						n24 = 6
						state = 110
					elseif state == 126 then
						if n24 == 6 then
							state = 127
						else
							state = 128
						end
					end
				elseif state <= 129 then
					if state == 127 then
						Animator = Humanoid:FindFirstChildOfClass("Animator")
						n24 = 7
						state = 110
					elseif state == 128 then
						if n24 == 7 then
							state = 129
						else
							state = 132
						end
					elseif state == 129 then
						HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

						if Animator and HumanoidRootPart then
							state = 131
						else
							state = 130
						end
					end
				elseif state <= 132 then
					if state == 130 then
						n24 = 8
						state = 110
					elseif state == 131 then
						n24 = 9
						state = 110
					elseif state == 132 then
						if n24 == 8 then
							state = 133
						else
							state = 134
						end
					end
				elseif state <= 135 then
					if state == 133 then
						task.wait(0.3)
						n24 = 1
						state = 110
					elseif state == 134 then
						if n24 == 9 then
							state = 135
						else
							state = 138
						end
					elseif state == 135 then
						if _G.Neox.CounterParry.Track and _G.Neox.CounterParry.Track.Parent ~= nil then
							state = 137
						else
							state = 136
						end
					end
				elseif state <= 138 then
					if state == 136 then
						n24 = 10
						state = 110
					elseif state == 137 then
						n24 = 13
						state = 110
					elseif state == 138 then
						if n24 == 10 then
							state = 139
						else
							state = 142
						end
					end
				elseif state <= 141 then
					if state == 139 then
						local Animation = Instance.new("Animation")

						Animation.AnimationId = _G.Neox.CounterParry.AnimId

						local ok

						ok, track = pcall(function()
							return Animator:LoadAnimation(Animation)
						end)

						if ok and track then
							state = 141
						else
							state = 140
						end
					elseif state == 140 then
						n24 = 11
						state = 110
					elseif state == 141 then
						n24 = 12
						state = 110
					end
				elseif state <= 144 then
					if state == 142 then
						if n24 == 11 then
							state = 143
						else
							state = 144
						end
					elseif state == 143 then
						task.wait(0.5)
						n24 = 1
						state = 110
					elseif state == 144 then
						if n24 == 12 then
							state = 145
						else
							state = 146
						end
					end
				elseif state <= 147 then
					if state == 145 then
						_G.Neox.CounterParry.Track = track
						n24 = 13
						state = 110
					elseif state == 146 then
						if n24 == 13 then
							state = 147
						else
							state = 148
						end
					elseif state == 147 then
						v1515 = false
						Distance = _G.Neox.CounterParry.Distance
						v1517, v1518, v1519 = ipairs(spilled.Players:GetPlayers())
						state = 149
					end
				elseif state <= 150 then
					if state == 148 then
						if n24 == 14 then
							state = 149
						else
							state = 152
						end
					elseif state == 149 then
						v1520, v1521 = v1517(v1518, v1519)

						if v1520 == nil then
							state = 151
						else
							state = 150
						end
					elseif state == 150 then
						n24 = 15
						state = 110
					end
				elseif state <= 153 then
					if state == 151 then
						n24 = 20
						state = 110
					elseif state == 152 then
						if n24 == 15 then
							state = 153
						else
							state = 156
						end
					elseif state == 153 then
						v1519 = v1520

						if v1521 ~= spilled.LocalPlayer and v1521.Team and v1521.Team.Name == "Survivors" then
							state = 154
						else
							state = 155
						end
					end
				elseif state <= 156 then
					if state == 154 then
						n24 = 16
						state = 110
					elseif state == 155 then
						n24 = 14
						state = 110
					elseif state == 156 then
						if n24 == 16 then
							state = 157
						else
							state = 160
						end
					end
				elseif state <= 159 then
					if state == 157 then
						local Character2 = v1521.Character

						HumanoidRootPart2 = Character2

						if Character2 then
							state = 159
						else
							state = 158
						end
					elseif state == 158 then
						n24 = 18
						state = 110
					elseif state == 159 then
						n24 = 17
						state = 110
					end
				elseif state <= 162 then
					if state == 160 then
						if n24 == 17 then
							state = 161
						else
							state = 162
						end
					elseif state == 161 then
						HumanoidRootPart2 = v1521.Character:FindFirstChild("HumanoidRootPart")
						n24 = 18
						state = 110
					elseif state == 162 then
						if n24 == 18 then
							state = 163
						else
							state = 166
						end
					end
				elseif state <= 165 then
					if state == 163 then
						if HumanoidRootPart2 and (HumanoidRootPart.Position - HumanoidRootPart2.Position).Magnitude <= Distance then
							state = 165
						else
							state = 164
						end
					elseif state == 164 then
						n24 = 14
						state = 110
					elseif state == 165 then
						n24 = 19
						state = 110
					end
				elseif state <= 168 then
					if state == 166 then
						if n24 == 19 then
							state = 167
						else
							state = 168
						end
					elseif state == 167 then
						v1515 = true
						n24 = 20
						state = 110
					elseif state == 168 then
						if n24 == 20 then
							state = 169
						else
							state = 172
						end
					end
				elseif state <= 171 then
					if state == 169 then
						if v1515 and _G.Neox.CounterParry.Track then
							state = 171
						else
							state = 170
						end
					elseif state == 170 then
						n24 = 22
						state = 110
					elseif state == 171 then
						n24 = 21
						state = 110
					end
				elseif state <= 174 then
					if state == 172 then
						if n24 == 21 then
							state = 109
						else
							state = 173
						end
					elseif state == 173 then
						if n24 == 22 then
							state = 174
						else
							state = 110
						end
					elseif state == 174 then
						task.wait(_G.Neox.CounterParry.Interval)
						n24 = 1
						state = 110
					end
				elseif state == 175 then
					if n22 == 22 then
						state = 176
					else
						state = 2
					end
				elseif state == 176 then
					task.wait(_G.Neox.CounterParry.Interval)
					n22 = 1
					state = 2
				end
			end
		end)
	end
	ToggleCounterParry = function(p289)
		if p289 then
			if GetRole() ~= "Killer" then
				spilled.v323:Notify({
					Title = "Counter Auto Parry",
					Description = "Killer only!",
					Duration = 3
				})
				_G.Neox.CounterParry.Enabled = false

				if CounterParryToggle then
					spilled.v1105(CounterParryToggle, false)
				end

				return
			end

			_G.Neox.CounterParry.Enabled = true
			StartCounterParry()
			spilled.v323:Notify({
				Title = "Counter Auto Parry",
				Description = "Enabled",
				Duration = 2
			})
		else
			StopCounterParry()
			spilled.v323:Notify({
				Title = "Counter Auto Parry",
				Description = "Disabled",
				Duration = 2
			})
		end
	end
	spilled.LocalPlayer.CharacterAdded:Connect(function()
		_G.Neox.CounterParry.Track = nil
		task.wait(1)

		if _G.Neox.CounterParry.Enabled then
			StartCounterParry()
		end
	end)

	local function v1531()
		local Remotes = spilled.ReplicatedStorage:FindFirstChild("Remotes")
		local Killers = Remotes and Remotes:FindFirstChild("Killers")
		local Stalker = Killers and Killers:FindFirstChild("Stalker")

		return Stalker and Stalker:FindFirstChild("StartStalking")
	end
	local function v1535()
		local HumanoidRootPart = spilled.LocalPlayer.Character and spilled.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

		if not HumanoidRootPart then
			return nil
		end

		local v1537
		local huge = math.huge
		local Range = _G.Neox.AutoStalk.Range

		for _, player in ipairs(spilled.Players:GetPlayers()) do
			if player ~= spilled.LocalPlayer and player.Character then
				local Humanoid = player.Character:FindFirstChildOfClass("Humanoid")
				local HumanoidRootPart2 = player.Character:FindFirstChild("HumanoidRootPart")

				if Humanoid and HumanoidRootPart2 and Humanoid.Health > 30 then
					local Magnitude = (HumanoidRootPart2.Position - HumanoidRootPart.Position).Magnitude

					if Magnitude <= Range and Magnitude < huge then
						huge = Magnitude
						v1537 = player
					end
				end
			end
		end

		return v1537
	end

	do
		do
			StopAutoStalk = function()
				_G.Neox.AutoStalk.Enabled = false

				if _G.Neox.AutoStalk.Conn then
					_G.Neox.AutoStalk.Conn:Disconnect()
					_G.Neox.AutoStalk.Conn = nil
				end
			end
			StartAutoStalk = function()
				if _G.Neox.AutoStalk.Conn then
					return
				end

				_G.Neox.AutoStalk.Conn = spilled.RunService.Heartbeat:Connect(function()
					if not _G.Neox.AutoStalk.Enabled or not _G.Neox.ScriptAlive then
						return
					end

					if GetRole() ~= "Killer" then
						return
					end

					local now = tick()

					if now - (_G.Neox.AutoStalk.LastFire or 0) < 0.35 then
						return
					end

					local v1546 = v1535()

					if not v1546 or not v1546.Character then
						return
					end

					local v1547 = v1531()

					if v1547 then
						_G.Neox.AutoStalk.LastFire = now
						pcall(function()
							v1547:FireServer(v1546)
						end)
					end
				end)
			end
		end
	end

	ToggleAutoStalk = function(p290)
		if p290 then
			if GetRole() ~= "Killer" then
				spilled.v323:Notify({
					Title = "Auto Stalk",
					Description = "Killer only!",
					Duration = 3
				})
				_G.Neox.AutoStalk.Enabled = false

				if AutoStalkToggle then
					spilled.v1105(AutoStalkToggle, false)
				end

				return
			end

			_G.Neox.AutoStalk.Enabled = true
			StartAutoStalk()
			spilled.v323:Notify({
				Title = "Auto Stalk",
				Description = "Enabled",
				Duration = 2
			})
		else
			StopAutoStalk()
			spilled.v323:Notify({
				Title = "Auto Stalk",
				Description = "Disabled",
				Duration = 2
			})
		end
	end

	do
		local ScreenGui = Instance.new("ScreenGui")

		do
			ScreenGui.Name = "FOVCircleGui_Standalone"
			ScreenGui.ResetOnSpawn = false
			ScreenGui.IgnoreGuiInset = true
			ScreenGui.Parent = spilled.CoreGui
			Frame = Instance.new("Frame")
			Frame.BackgroundTransparency = 1
			Frame.AnchorPoint = Vector2.new(0.5, 0.5)
			Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
			Frame.Visible = false
			Frame.Parent = ScreenGui
		end
	end

	Instance.new("UICorner", Frame).CornerRadius = UDim.new(1, 0)

	do
		local UIStroke = Instance.new("UIStroke", Frame)

		UIStroke.Color = Color3.fromRGB(255, 255, 255)
		UIStroke.Thickness = 1.5
	end
end

local Highlight = Instance.new("Highlight")

Highlight.Name = "NX_VeilTarget"
Highlight.FillColor = Color3.fromRGB(255, 0, 0)
Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
Highlight.FillTransparency = 0.5
Highlight.OutlineTransparency = 0

local u1551

local function v1552()
	if u1551 then
		pcall(function()
			u1551:Destroy()
		end)
		u1551 = nil
	end
end

local v1553, v1554, v1555, v1556, v1557

do
	local function v1558(p291, p292)
		if not p291 or not p292 then
			if u1551 then
				u1551.Transparency = 1
			end

			return
		end

		local Magnitude = (p292 - p291).Magnitude

		if Magnitude < 0.2 then
			if u1551 then
				u1551.Transparency = 1
			end

			return
		end

		if not u1551 then
			local Part = Instance.new("Part")

			Part.Name = "VeilTrackerLine"
			Part.Anchored = true
			Part.CanCollide = false
			Part.CanTouch = false
			Part.CanQuery = false
			Part.CastShadow = false
			Part.Material = Enum.Material.Neon
			Part.Color = Color3.fromRGB(255, 255, 255)
			Part.Parent = workspace
			u1551 = Part
		end

		u1551.Size = Vector3.new(0.08, 0.08, Magnitude)
		u1551.CFrame = CFrame.new((p291 + p292) / 2, p292)
		u1551.Transparency = 0.15
	end

	_G.Neox.SurvivorFOVGui = Instance.new("ScreenGui")
	_G.Neox.SurvivorFOVGui.Name = "SurvivorAimbotFOV"
	_G.Neox.SurvivorFOVGui.ResetOnSpawn = false
	_G.Neox.SurvivorFOVGui.IgnoreGuiInset = true
	_G.Neox.SurvivorFOVGui.Parent = spilled.CoreGui
	_G.Neox.SurvivorFOVFrame = Instance.new("Frame")
	_G.Neox.SurvivorFOVFrame.BackgroundTransparency = 1
	_G.Neox.SurvivorFOVFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	_G.Neox.SurvivorFOVFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	_G.Neox.SurvivorFOVFrame.Visible = false
	_G.Neox.SurvivorFOVFrame.Parent = _G.Neox.SurvivorFOVGui
	Instance.new("UICorner", _G.Neox.SurvivorFOVFrame).CornerRadius = UDim.new(1, 0)

	local UIStroke = Instance.new("UIStroke", _G.Neox.SurvivorFOVFrame)

	UIStroke.Color = Color3.fromRGB(255, 255, 255)
	UIStroke.Thickness = 1.5
	UIStroke.Transparency = 0.5
	_G.Neox.survivorAimbotHighlight = Instance.new("Highlight")
	_G.Neox.survivorAimbotHighlight.Name = "SurvivorAimbotTarget"
	_G.Neox.survivorAimbotHighlight.FillColor = Color3.fromRGB(255, 0, 0)
	_G.Neox.survivorAimbotHighlight.OutlineColor = Color3.fromRGB(255, 255, 0)
	_G.Neox.survivorAimbotHighlight.FillTransparency = 0.4
	_G.Neox.survivorAimbotHighlight.OutlineTransparency = 0.2
	_G.Neox.killerAimbotHighlight = Instance.new("Highlight")
	_G.Neox.killerAimbotHighlight.Name = "KillerAimbotTarget"
	_G.Neox.killerAimbotHighlight.FillColor = Color3.fromRGB(255, 0, 0)
	_G.Neox.killerAimbotHighlight.OutlineColor = Color3.fromRGB(255, 255, 0)
	_G.Neox.killerAimbotHighlight.FillTransparency = 0.4
	_G.Neox.killerAimbotHighlight.OutlineTransparency = 0.2
	StopMoonwalk = function()
		_G.Neox.Moonwalk.Enabled = false

		local Character = spilled.LocalPlayer.Character
		local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

		if Humanoid then
			Humanoid.AutoRotate = true
		end
	end
	StartMoonwalk = function()
		local Character = spilled.LocalPlayer.Character
		local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
		local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

		if not HumanoidRootPart or not Humanoid then
			return
		end

		Humanoid.AutoRotate = false
		_G.Neox.Moonwalk.Enabled = true
	end
	UpdateMoonwalkGUI = function(p293)
		if not _G.Neox.Moonwalk.Gui then
			return
		end

		local Frame2 = _G.Neox.Moonwalk.Gui:FindFirstChild("Frame")

		if not Frame2 then
			return
		end

		local ActionButton = Frame2:FindFirstChild("ActionButton")
		local UIStroke2 = Frame2:FindFirstChild("UIStroke")

		if p293 then
			if ActionButton then
				ActionButton.Text = "MOONWALK: ON"
				ActionButton.TextColor3 = Color3.fromRGB(180, 255, 180)
				ActionButton.BackgroundColor3 = Color3.fromRGB(59, 47, 110)
			end

			if UIStroke2 then
				UIStroke2.Color = Color3.fromRGB(100, 200, 100)
			end
		else
			if ActionButton then
				ActionButton.Text = "MOONWALK: OFF"
				ActionButton.TextColor3 = Color3.fromRGB(240, 238, 255)
				ActionButton.BackgroundColor3 = Color3.fromRGB(22, 22, 36)
			end

			if UIStroke2 then
				UIStroke2.Color = Color3.fromRGB(124, 58, 237)
			end
		end
	end
	ToggleMoonwalkStatus = function()
		if _G.Neox.Moonwalk.Enabled then
			StopMoonwalk()
		else
			StartMoonwalk()
		end

		_G.Neox.Moonwalk.IsActive = _G.Neox.Moonwalk.Enabled
		UpdateMoonwalkGUI(_G.Neox.Moonwalk.Enabled)

		if MoonwalkPCToggle then
			spilled.v1105(MoonwalkPCToggle, _G.Neox.Moonwalk.Enabled)
		end

		spilled.v323:Notify({
			Title = "Moonwalk",
			Description = _G.Neox.Moonwalk.Enabled and "Enabled" or "Disabled",
			Duration = 2
		})
	end
	CreateMoonwalkGUI = function()
		if _G.Neox.Moonwalk.Gui then
			_G.Neox.Moonwalk.Gui:Destroy()
		end

		local ScreenGui = Instance.new("ScreenGui")

		ScreenGui.Name = "MoonwalkCustomGui"
		ScreenGui.ResetOnSpawn = false
		ScreenGui.IgnoreGuiInset = true
		ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		ScreenGui.Parent = spilled.CoreGui
		ScreenGui.Enabled = false
		_G.Neox.Moonwalk.Gui = ScreenGui
		_G.Neox.Moonwalk.GuiVisible = false

		local Frame2 = Instance.new("Frame", ScreenGui)

		Frame2.Name = "Frame"
		Frame2.Size = UDim2.fromOffset(110, 36)
		Frame2.Position = UDim2.fromScale(0.85, 0.45)
		Frame2.BackgroundColor3 = Color3.fromRGB(15, 15, 26)
		Frame2.BackgroundTransparency = 0.1
		Frame2.Active = true
		Frame2.BorderSizePixel = 0
		Instance.new("UICorner", Frame2).CornerRadius = UDim.new(0, 8)

		local UIStroke2 = Instance.new("UIStroke", Frame2)

		UIStroke2.Name = "UIStroke"
		UIStroke2.Color = Color3.fromRGB(124, 58, 237)
		UIStroke2.Thickness = 1.5
		UIStroke2.Transparency = 0.2

		local TextButton = Instance.new("TextButton", Frame2)

		TextButton.Name = "ActionButton"
		TextButton.Size = UDim2.new(1, 0, 1, 0)
		TextButton.Text = "MOONWALK: OFF"
		TextButton.BackgroundColor3 = Color3.fromRGB(22, 22, 36)
		TextButton.Font = Enum.Font.GothamBold
		TextButton.TextSize = 12
		TextButton.TextColor3 = Color3.fromRGB(240, 238, 255)
		TextButton.BorderSizePixel = 0
		TextButton.AutoButtonColor = false
		Instance.new("UICorner", TextButton).CornerRadius = UDim.new(0, 8)

		local u1574 = false
		local u1575 = false
		local u1576 = false
		local Position
		local Position2
		local thread

		local function v1580(p294)
			if not u1574 or not u1576 or not Position or not Position2 then
				return
			end

			local v1581 = p294.Position - Position

			if not u1575 then
				if math.abs(v1581.X) > 18 then
					u1575 = true
					Frame2.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v1581.X, Position2.Y.Scale, Position2.Y.Offset + v1581.Y)
				elseif math.abs(v1581.Y) > 18 then
					u1575 = true

					if u1575 then
						Frame2.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v1581.X, Position2.Y.Scale, Position2.Y.Offset + v1581.Y)

						return
					end
				elseif u1575 then
					Frame2.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v1581.X, Position2.Y.Scale, Position2.Y.Offset + v1581.Y)

					return
				end
			elseif u1575 then
				Frame2.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v1581.X, Position2.Y.Scale, Position2.Y.Offset + v1581.Y)

				return
			end
		end

		TextButton.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				u1574 = true
				u1575 = false
				u1576 = false
				Position = input.Position
				Position2 = Frame2.Position

				if thread then
					task.cancel(thread)
				end

				thread = task.delay(0.18, function()
					if u1574 then
						u1576 = true
					end
				end)
			end
		end)
		TextButton.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				if thread then
					task.cancel(thread)
				end

				if u1574 and not u1575 then
					ToggleMoonwalkStatus()
				end

				u1574 = false
				u1575 = false
				u1576 = false
				Position = nil
				Position2 = nil
			end
		end)
		spilled.UserInputService.InputChanged:Connect(function(input)
			if u1574 then
				if u1576 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
					v1580(input)
				end
			end
		end)

		if _G.Neox.Moonwalk._statusConn then
			_G.Neox.Moonwalk._statusConn:Disconnect()
		end

		_G.Neox.Moonwalk._statusConn = spilled.RunService.Heartbeat:Connect(function()
			if _G.Neox.Moonwalk.Gui and _G.Neox.Moonwalk.Gui.Parent then
				if _G.Neox.Moonwalk.IsActive ~= _G.Neox.Moonwalk.Enabled then
					_G.Neox.Moonwalk.IsActive = _G.Neox.Moonwalk.Enabled
					UpdateMoonwalkGUI(_G.Neox.Moonwalk.Enabled)
				end

				return
			end

			if _G.Neox.Moonwalk._statusConn then
				_G.Neox.Moonwalk._statusConn:Disconnect()
			end
		end)
	end
	spilled.LocalPlayer.CharacterAdded:Connect(function()
		task.wait(1)

		if _G.Neox.Moonwalk.Enabled then
			StartMoonwalk()
		end

		if _G.Neox.Moonwalk.GuiVisible and _G.Neox.Moonwalk.Gui then
			_G.Neox.Moonwalk.Gui.Enabled = true
			UpdateMoonwalkGUI(_G.Neox.Moonwalk.Enabled)
		end
	end)
	task.spawn(function()
		task.wait(1.5)
		CreateMoonwalkGUI()
	end)
	spilled.RunService.RenderStepped:Connect(function(dt)
		if not _G.Neox.Speed.Enabled and not _G.Neox.Moonwalk.Enabled and not _G.Neox.Crosshair.Enabled and not _G.Neox.StretchRes.Enabled and not _G.Neox.Config.Surv_Aimbot_Enabled and (not _G.Neox.Config.Killer_Aimbot_Enabled or not _G.Neox.isKillerAimbotHolding) and not _G.Neox.AimConfig.Aim_SilentVeilV2 and (not spilled.v1104 or not _G.Neox.AimConfig.Flash_Silent) then
			return
		end

		if _G.Neox.Crosshair.Enabled then
			DrawCrosshair()
		end

		if _G.Neox.Speed.Enabled then
			local Character = spilled.LocalPlayer.Character

			if Character then
				local Humanoid = Character:FindFirstChildOfClass("Humanoid")

				if Humanoid then
					local MoveDirection = Humanoid.MoveDirection

					if MoveDirection.Magnitude > 0 then
						local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

						if HumanoidRootPart then
							local v1586 = (_G.Neox.Speed.Value - 0.1) * 10

							if v1586 > 0 then
								HumanoidRootPart.CFrame += MoveDirection * v1586 * dt
							end
						end
					end
				end
			end
		end

		if _G.Neox.Moonwalk.Enabled then
			local Character = spilled.LocalPlayer.Character
			local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
			local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
			local CurrentCamera = workspace.CurrentCamera

			if HumanoidRootPart and Humanoid and CurrentCamera then
				if Humanoid.AutoRotate ~= false then
					Humanoid.AutoRotate = false
				end

				local vector3 = Vector3.new(CurrentCamera.CFrame.LookVector.X, 0, CurrentCamera.CFrame.LookVector.Z)
				local Unit = vector3
				local vector32 = Vector3.new(CurrentCamera.CFrame.RightVector.X, 0, CurrentCamera.CFrame.RightVector.Z)
				local Unit2 = vector32

				if vector3.Magnitude > 0.001 then
					Unit = vector3.Unit
				end

				if vector32.Magnitude > 0.001 then
					Unit2 = vector32.Unit
				end

				local v1595 = math.sin(tick() * 35)

				HumanoidRootPart.CFrame = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart.Position + CFrame.Angles(0, math.rad(30 * v1595), 0) * Unit)
				Humanoid:Move(-Unit * 1.2 + Unit2 * (v1595 * 1.05), false)
			end
		end

		if _G.Neox.StretchRes.Enabled and workspace.CurrentCamera then
			workspace.CurrentCamera.CFrame *= CFrame.new(0, 0, 0, 1, 0, 0, 0, _G.Neox.StretchRes.Amount, 0, 0, 0, 1)
		end

		if spilled.v1104 and _G.Neox.AimConfig.Flash_Silent then
			local v1596 = getKillerTargetForFlash()

			if v1596 then
				local Character = spilled.LocalPlayer.Character
				local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
				local v1599 = v1596.Position + Vector3.new(0, _G.Neox.AimConfig.Flash_YOffset, 0)
				local CurrentCamera = workspace.CurrentCamera

				CurrentCamera.CFrame = CurrentCamera.CFrame:Lerp(CFrame.lookAt(CurrentCamera.CFrame.Position, v1599), 0.5)

				if HumanoidRootPart then
					HumanoidRootPart.CFrame = HumanoidRootPart.CFrame:Lerp(CFrame.lookAt(HumanoidRootPart.Position, Vector3.new(v1599.X, HumanoidRootPart.Position.Y, v1599.Z)), 0.5)
				end
			end
		end

		if _G.Neox.Config.Surv_Aimbot_Enabled then
			if GetRole() == "Survivor" then
				if _G.Neox.Config.Surv_Aimbot_ShowFOV then
					_G.Neox.SurvivorFOVFrame.Visible = true
					_G.Neox.SurvivorFOVFrame.Size = UDim2.new(0, _G.Neox.Config.Surv_Aimbot_Radius * 2, 0, _G.Neox.Config.Surv_Aimbot_Radius * 2)
				else
					_G.Neox.SurvivorFOVFrame.Visible = false
				end

				local v1601 = getBestAimbotTarget()

				if v1601 then
					_G.Neox.survivorAimbotHighlight.Parent = v1601.Parent

					local Position = v1601.Position
					local v1603 = Position
					local v1604 = GetDistance(Position)

					if v1604 < 100 then
						v1603 = Position + workspace.CurrentCamera.CFrame.RightVector * ((100 - v1604) * _G.Neox.Config.Surv_Aimbot_Predict)
					end

					workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame:Lerp(CFrame.new(workspace.CurrentCamera.CFrame.Position, v1603), _G.Neox.Config.Surv_Aimbot_Smoothness)

					local Character = spilled.LocalPlayer.Character
					local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

					if HumanoidRootPart then
						HumanoidRootPart.CFrame = HumanoidRootPart.CFrame:Lerp(CFrame.new(HumanoidRootPart.Position, Vector3.new(v1603.X, HumanoidRootPart.Position.Y, v1603.Z)), _G.Neox.Config.Surv_Aimbot_Smoothness)
					end
				else
					_G.Neox.survivorAimbotHighlight.Parent = nil
				end
			end
		else
			_G.Neox.SurvivorFOVFrame.Visible = false
			_G.Neox.survivorAimbotHighlight.Parent = nil
		end

		if _G.Neox.Config.Killer_Aimbot_Enabled and _G.Neox.isKillerAimbotHolding then
			if GetRole() == "Killer" then
				if _G.Neox.lockedKillerAimbotTarget then
					local Parent = _G.Neox.lockedKillerAimbotTarget.Parent
					local Humanoid = Parent and Parent:FindFirstChild("Humanoid")

					if not Humanoid or Humanoid.Health <= 0 or IsDowned(Parent) then
						_G.Neox.lockedKillerAimbotTarget = getBestKillerAimbotTarget()
					end

					if _G.Neox.lockedKillerAimbotTarget then
						local Position = _G.Neox.lockedKillerAimbotTarget.Position

						if _G.Neox.Config.Killer_Aimbot_MaxDist < GetDistance(Position) then
							_G.Neox.lockedKillerAimbotTarget = getBestKillerAimbotTarget()
						else
							_G.Neox.killerAimbotHighlight.Parent = Parent
							workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame:Lerp(CFrame.new(workspace.CurrentCamera.CFrame.Position, Position), _G.Neox.Config.Killer_Aimbot_Smoothness)

							local Character = spilled.LocalPlayer.Character
							local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

							if HumanoidRootPart then
								HumanoidRootPart.CFrame = HumanoidRootPart.CFrame:Lerp(CFrame.new(HumanoidRootPart.Position, Vector3.new(Position.X, HumanoidRootPart.Position.Y, Position.Z)), _G.Neox.Config.Killer_Aimbot_Smoothness)
							end
						end
					end
				else
					_G.Neox.lockedKillerAimbotTarget = getBestKillerAimbotTarget()
				end
			end
		elseif _G.Neox.killerAimbotHighlight then
			_G.Neox.killerAimbotHighlight.Parent = nil
		end

		local Character = spilled.LocalPlayer.Character
		local v1613 = Character and Character:GetAttribute("spearmode") == true
		local Aim_SilentVeilV2 = _G.Neox.AimConfig.Aim_SilentVeilV2 and v1613
		local Veil_ShowFOV = Aim_SilentVeilV2 and _G.Neox.AimConfig.Veil_ShowFOV

		if Veil_ShowFOV then
			Frame.Visible = true
			Frame.Size = UDim2.new(0, _G.Neox.AimConfig.Veil_FOV * 2, 0, _G.Neox.AimConfig.Veil_FOV * 2)
		else
			Frame.Visible = false
		end

		if Veil_ShowFOV then
			local v1616 = getClosestSurvivor()

			if v1616 and v1616.Parent then
				Highlight.Parent = v1616.Parent

				local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
				local Head = Character

				if Character then
					Head = Character:FindFirstChild("Head") or HumanoidRootPart
				end

				v1558(Head and Head.Position, v1616.Position)
			else
				Highlight.Parent = nil
				v1558(nil, nil)
			end
		else
			Highlight.Parent = nil
			v1558(nil, nil)

			if not Aim_SilentVeilV2 then
				v1552()
			end
		end
	end)

	local n25 = 0
	local v1620, v1621, v1622, v1623, v1624

	do
		local v1625, v1626, v1627, v1628, v1629, v1630

		do
			spilled.RunService.Heartbeat:Connect(function()
				if _G.Neox.ParryConfig.ParryCircle and _G.Neox.ParryConfig.AutoParry then
					local Character = spilled.LocalPlayer.Character
					local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

					if HumanoidRootPart then
						if not _G.Neox.State.AutoParryAdornment or _G.Neox.State.AutoParryAdornment.Parent ~= HumanoidRootPart then
							if _G.Neox.State.AutoParryAdornment then
								_G.Neox.State.AutoParryAdornment:Destroy()
							end

							_G.Neox.State.AutoParryAdornment = Instance.new("CylinderHandleAdornment")
							_G.Neox.State.AutoParryAdornment.Name = "AutoParryCircleESP"
							_G.Neox.State.AutoParryAdornment.Height = 0.05
							_G.Neox.State.AutoParryAdornment.Transparency = 0.3
							_G.Neox.State.AutoParryAdornment.Adornee = HumanoidRootPart
							_G.Neox.State.AutoParryAdornment.Parent = HumanoidRootPart
							_G.Neox.State.AutoParryAdornment.ZIndex = 0
							_G.Neox.State.AutoParryAdornment.AlwaysOnTop = false
						end

						local ParryRadius = _G.Neox.ParryConfig.ParryRadius

						_G.Neox.State.AutoParryAdornment.Radius = ParryRadius
						_G.Neox.State.AutoParryAdornment.InnerRadius = math.max(0.1, ParryRadius - 0.15)
						_G.Neox.State.AutoParryAdornment.CFrame = CFrame.new(0, -3, 0) * CFrame.Angles(math.rad(90), 0, 0)

						if _G.Neox.State.ParryCooldown then
							_G.Neox.State.AutoParryAdornment.Color3 = Color3.fromRGB(255, 128, 0)
						elseif _G.Neox.ParryConfig.ParryAggressive then
							_G.Neox.State.AutoParryAdornment.Color3 = Color3.fromRGB(255, 0, 0)
						else
							_G.Neox.State.AutoParryAdornment.Color3 = Color3.fromRGB(255, 255, 255)
						end
					elseif _G.Neox.State.AutoParryAdornment then
						_G.Neox.State.AutoParryAdornment:Destroy()
						_G.Neox.State.AutoParryAdornment = nil
					end
				elseif _G.Neox.State.AutoParryAdornment then
					_G.Neox.State.AutoParryAdornment:Destroy()
					_G.Neox.State.AutoParryAdornment = nil
				end

				if _G.Neox.GodMode then
					local Character = spilled.LocalPlayer.Character

					if Character then
						local Humanoid = Character:FindFirstChildOfClass("Humanoid")

						if Humanoid and Humanoid.Health < Humanoid.MaxHealth then
							Humanoid.Health = Humanoid.MaxHealth
						end
					end
				end

				if _G.Neox.AutoPallet.Enabled then
					for k in pairs(_G.Neox.AutoPallet.UsedPallets) do
						if not k or not k.Parent then
							_G.Neox.AutoPallet.UsedPallets[k] = nil
						end
					end
				end

				if _G.Neox.CameraFOV.Enabled then
					workspace.CurrentCamera.FieldOfView = _G.Neox.CameraFOV.Value
				end

				if _G.Neox.NoSlowdownEnabled then
					local Character = spilled.LocalPlayer.Character

					if Character then
						local Humanoid = Character:FindFirstChildOfClass("Humanoid")

						if Humanoid and GetRole() == "Killer" and Humanoid.WalkSpeed < 16 then
							Humanoid.WalkSpeed = 16
						end
					end
				end

				if _G.Neox.ESPConfig.Master then
					if tick() - n25 >= 2 then
						n25 = tick()
						UpdatePlayerESP()
						UpdateSCPESP()
						UpdateStaticESP()
					end
				end
			end)

			local Items = spilled.ReplicatedStorage:WaitForChild("Items", 5)

			extractAssetId = function(p295)
				return tostring(p295):match("%d+")
			end
			getItemIcon = function(p296)
				if not Items then
					return nil
				end

				local v1640 = Items:FindFirstChild(p296)

				if not v1640 then
					return nil
				end

				local Texture

				pcall(function()
					Texture = v1640.Texture or v1640.Image
				end)

				if Texture and Texture ~= "" then
					local v1642 = extractAssetId(Texture)

					if v1642 then
						return string.format("rbxthumb://type=Asset&id=%s&w=420&h=420", v1642)
					end
				end

				return nil
			end
			CreateModernESP = function(p297, p298, p299)
				if not p297 then
					return
				end

				local name = p299.name or ""
				local v1644 = name ~= ""
				local v1645 = p298 ~= "PE_Text"

				if not v1645 then
					if v1644 then
						v1645 = false
					else
						v1645 = true
					end
				end

				local v1646 = v1645 and "single" or "multi"
				local infoRich = p299.infoRich or ""
				local v1648, v1649, BillboardGui, Frame2, UIScale, UIListLayout, ImageLabel, TextLabel, UIListLayout2, Frame3, UIListLayout3, ImageLabel2, TextLabel2, TextLabel3, Box, Text, Icon, s4, s5, v1667, text, v1669, Row1, Name, Icon2, Info, color

				if infoRich == "" then
					local t59 = {}

					if p299.subtext and p299.subtext ~= "" then
						table.insert(t59, tostring(p299.subtext))

						if p299.distance then
							table.insert(t59, tostring(p299.distance) .. "m")
						end

						infoRich = table.concat(t59, " <font color=\"#888888\">·</font> ")

						local v1676 = p297:FindFirstChild(p298)
						local v1677 = v1676

						if v1676 and v1676:GetAttribute("Layout") ~= v1646 then
							v1676:Destroy()
							v1677 = nil
						end

						if not v1677 then
							local BillboardGui2 = Instance.new("BillboardGui")

							v1677 = BillboardGui2
							BillboardGui2.Name = p298
							BillboardGui2.AlwaysOnTop = true
							BillboardGui2:SetAttribute("Layout", v1646)
							BillboardGui2.Size = v1645 and UDim2.new(0, 220, 0, 22) or UDim2.new(0, 220, 0, 34)
							BillboardGui2.StudsOffset = Vector3.new(0, p299.offsetY or 4, 0)
							BillboardGui2.Parent = p297

							local Frame4 = Instance.new("Frame")

							Frame4.Name = "Box"
							Frame4.BackgroundTransparency = 1
							Frame4.Size = UDim2.new(1, 0, 1, 0)
							Frame4.AnchorPoint = Vector2.new(0.5, 0.5)
							Frame4.Position = UDim2.new(0.5, 0, 0.5, 0)
							Frame4.Parent = BillboardGui2

							if p299.noDistScale then
								BillboardGui2:SetAttribute("NoDistScale", true)
							else
								local UIScale2 = Instance.new("UIScale")

								UIScale2.Name = "DistScale"
								UIScale2.Scale = 1
								UIScale2.Parent = Frame4
							end

							if v1645 then
								local UIListLayout4 = Instance.new("UIListLayout", Frame4)

								UIListLayout4.FillDirection = Enum.FillDirection.Horizontal
								UIListLayout4.HorizontalAlignment = Enum.HorizontalAlignment.Center
								UIListLayout4.VerticalAlignment = Enum.VerticalAlignment.Center
								UIListLayout4.Padding = UDim.new(0, 4)

								local ImageLabel3 = Instance.new("ImageLabel")

								ImageLabel3.Name = "Icon"
								ImageLabel3.BackgroundTransparency = 1
								ImageLabel3.Size = UDim2.new(0, 14, 0, 14)
								ImageLabel3.Visible = false
								ImageLabel3.Parent = Frame4

								local TextLabel4 = Instance.new("TextLabel")

								TextLabel4.Name = "Text"
								TextLabel4.BackgroundTransparency = 1
								TextLabel4.AutomaticSize = Enum.AutomaticSize.XY
								TextLabel4.Font = Enum.Font.GothamBold
								TextLabel4.TextSize = 12
								TextLabel4.TextWrapped = false
								TextLabel4.TextYAlignment = Enum.TextYAlignment.Center
								TextLabel4.RichText = true
								TextLabel4.TextStrokeTransparency = 0
								TextLabel4.TextStrokeColor3 = Color3.new(0, 0, 0)
								TextLabel4.Parent = Frame4
							else
								local UIListLayout4 = Instance.new("UIListLayout", Frame4)

								UIListLayout4.FillDirection = Enum.FillDirection.Vertical
								UIListLayout4.HorizontalAlignment = Enum.HorizontalAlignment.Center
								UIListLayout4.VerticalAlignment = Enum.VerticalAlignment.Center
								UIListLayout4.Padding = UDim.new(0, 0)

								local Frame5 = Instance.new("Frame")

								Frame5.Name = "Row1"
								Frame5.BackgroundTransparency = 1
								Frame5.AutomaticSize = Enum.AutomaticSize.XY
								Frame5.Size = UDim2.new(0, 0, 0, 16)
								Frame5.Parent = Frame4

								local UIListLayout5 = Instance.new("UIListLayout", Frame5)

								UIListLayout5.FillDirection = Enum.FillDirection.Horizontal
								UIListLayout5.HorizontalAlignment = Enum.HorizontalAlignment.Center
								UIListLayout5.VerticalAlignment = Enum.VerticalAlignment.Center
								UIListLayout5.Padding = UDim.new(0, 4)

								local ImageLabel3 = Instance.new("ImageLabel")

								ImageLabel3.Name = "Icon"
								ImageLabel3.BackgroundTransparency = 1
								ImageLabel3.Size = UDim2.new(0, 14, 0, 14)
								ImageLabel3.Visible = false
								ImageLabel3.Parent = Frame5

								local TextLabel4 = Instance.new("TextLabel")

								TextLabel4.Name = "Name"
								TextLabel4.BackgroundTransparency = 1
								TextLabel4.AutomaticSize = Enum.AutomaticSize.XY
								TextLabel4.Font = Enum.Font.GothamBold
								TextLabel4.TextSize = 12
								TextLabel4.TextWrapped = false
								TextLabel4.TextYAlignment = Enum.TextYAlignment.Center
								TextLabel4.TextStrokeTransparency = 0
								TextLabel4.TextStrokeColor3 = Color3.new(0, 0, 0)
								TextLabel4.Parent = Frame5

								local TextLabel5 = Instance.new("TextLabel")

								TextLabel5.Name = "Info"
								TextLabel5.BackgroundTransparency = 1
								TextLabel5.AutomaticSize = Enum.AutomaticSize.XY
								TextLabel5.Font = Enum.Font.GothamBold
								TextLabel5.TextSize = 11
								TextLabel5.TextWrapped = false
								TextLabel5.TextYAlignment = Enum.TextYAlignment.Center
								TextLabel5.RichText = true
								TextLabel5.TextStrokeTransparency = 0
								TextLabel5.TextStrokeColor3 = Color3.new(0, 0, 0)
								TextLabel5.Parent = Frame4
							end
						end

						Box = v1677:FindFirstChild("Box")

						if v1645 then
							Text = Box and Box:FindFirstChild("Text")
							Icon = Box and Box:FindFirstChild("Icon")

							if Text then
								s5 = "#FFFFFF"

								if p299.color then
									s5 = string.format("#%02X%02X%02X", math.floor(p299.color.R * 255), math.floor(p299.color.G * 255), math.floor(p299.color.B * 255))
									v1667 = tostring(name):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
									text = ""

									if v1644 then
										text = string.format("<font color=\"%s\">%s</font>", s5, v1667)
									end

									if infoRich == "" then
										Text.Text = text

										if Icon then
											if p299.icon and p299.icon ~= "" then
												Icon.Image = p299.icon
												Icon.Visible = true
											else
												Icon.Visible = false
											end
										end
									elseif text == "" then
										text = infoRich
										Text.Text = text

										if Icon then
											if p299.icon and p299.icon ~= "" then
												Icon.Image = p299.icon
												Icon.Visible = true
											else
												Icon.Visible = false
											end
										end
									elseif p299.noSeparator then
										text ..= " " .. infoRich
										Text.Text = text

										if Icon then
											if p299.icon and p299.icon ~= "" then
												Icon.Image = p299.icon
												Icon.Visible = true
											else
												Icon.Visible = false
											end
										end
									else
										text ..= " <font color=\"#888888\">·</font> " .. infoRich
										Text.Text = text

										if Icon then
											if p299.icon and p299.icon ~= "" then
												Icon.Image = p299.icon
												Icon.Visible = true
											else
												Icon.Visible = false
											end
										end
									end
								else
									v1667 = tostring(name):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
									text = ""

									if v1644 then
										text = string.format("<font color=\"%s\">%s</font>", s5, v1667)
									end

									if infoRich == "" then
										Text.Text = text

										if Icon then
											if p299.icon and p299.icon ~= "" then
												Icon.Image = p299.icon
												Icon.Visible = true
											else
												Icon.Visible = false
											end
										end
									elseif text == "" then
										text = infoRich
										Text.Text = text

										if Icon then
											if p299.icon and p299.icon ~= "" then
												Icon.Image = p299.icon
												Icon.Visible = true
											else
												Icon.Visible = false
											end
										end
									elseif p299.noSeparator then
										text ..= " " .. infoRich
										Text.Text = text

										if Icon then
											if p299.icon and p299.icon ~= "" then
												Icon.Image = p299.icon
												Icon.Visible = true
											else
												Icon.Visible = false
											end
										end
									else
										text ..= " <font color=\"#888888\">·</font> " .. infoRich
										Text.Text = text

										if Icon then
											if p299.icon and p299.icon ~= "" then
												Icon.Image = p299.icon
												Icon.Visible = true
											else
												Icon.Visible = false
											end
										end
									end
								end
							elseif Icon then
								if p299.icon and p299.icon ~= "" then
									Icon.Image = p299.icon
									Icon.Visible = true
								else
									Icon.Visible = false
								end
							end
						else
							Row1 = Box and Box:FindFirstChild("Row1")
							Name = Row1 and Row1:FindFirstChild("Name")
							Icon2 = Row1 and Row1:FindFirstChild("Icon")
							Info = Box and Box:FindFirstChild("Info")

							if Name then
								Name.Text = tostring(name):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
								color = p299.color or Color3.new(1, 1, 1)
								Name.TextColor3 = color
							end

							if Icon2 then
								if p299.icon and p299.icon ~= "" then
									Icon2.Image = p299.icon
									Icon2.Visible = true
								else
									Icon2.Visible = false
								end
							end

							if Info then
								if infoRich == "" then
									Info.Visible = false
								else
									Info.Visible = true
									Info.Text = infoRich
								end
							end
						end
					else
						if p299.distance then
							table.insert(t59, tostring(p299.distance) .. "m")
						end

						infoRich = table.concat(t59, " <font color=\"#888888\">·</font> ")
						v1648 = p297:FindFirstChild(p298)
						v1649 = v1648

						if v1648 and v1648:GetAttribute("Layout") ~= v1646 then
							v1648:Destroy()
							v1649 = nil
						end

						if not v1649 then
							BillboardGui = Instance.new("BillboardGui")
							v1649 = BillboardGui
							BillboardGui.Name = p298
							BillboardGui.AlwaysOnTop = true
							BillboardGui:SetAttribute("Layout", v1646)
							BillboardGui.Size = v1645 and UDim2.new(0, 220, 0, 22) or UDim2.new(0, 220, 0, 34)
							BillboardGui.StudsOffset = Vector3.new(0, p299.offsetY or 4, 0)
							BillboardGui.Parent = p297
							Frame2 = Instance.new("Frame")
							Frame2.Name = "Box"
							Frame2.BackgroundTransparency = 1
							Frame2.Size = UDim2.new(1, 0, 1, 0)
							Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
							Frame2.Position = UDim2.new(0.5, 0, 0.5, 0)
							Frame2.Parent = BillboardGui

							if p299.noDistScale then
								BillboardGui:SetAttribute("NoDistScale", true)
							else
								UIScale = Instance.new("UIScale")
								UIScale.Name = "DistScale"
								UIScale.Scale = 1
								UIScale.Parent = Frame2
							end

							if v1645 then
								UIListLayout = Instance.new("UIListLayout", Frame2)
								UIListLayout.FillDirection = Enum.FillDirection.Horizontal
								UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
								UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
								UIListLayout.Padding = UDim.new(0, 4)
								ImageLabel = Instance.new("ImageLabel")
								ImageLabel.Name = "Icon"
								ImageLabel.BackgroundTransparency = 1
								ImageLabel.Size = UDim2.new(0, 14, 0, 14)
								ImageLabel.Visible = false
								ImageLabel.Parent = Frame2
								TextLabel = Instance.new("TextLabel")
								TextLabel.Name = "Text"
								TextLabel.BackgroundTransparency = 1
								TextLabel.AutomaticSize = Enum.AutomaticSize.XY
								TextLabel.Font = Enum.Font.GothamBold
								TextLabel.TextSize = 12
								TextLabel.TextWrapped = false
								TextLabel.TextYAlignment = Enum.TextYAlignment.Center
								TextLabel.RichText = true
								TextLabel.TextStrokeTransparency = 0
								TextLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
								TextLabel.Parent = Frame2
							else
								UIListLayout2 = Instance.new("UIListLayout", Frame2)
								UIListLayout2.FillDirection = Enum.FillDirection.Vertical
								UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Center
								UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center
								UIListLayout2.Padding = UDim.new(0, 0)
								Frame3 = Instance.new("Frame")
								Frame3.Name = "Row1"
								Frame3.BackgroundTransparency = 1
								Frame3.AutomaticSize = Enum.AutomaticSize.XY
								Frame3.Size = UDim2.new(0, 0, 0, 16)
								Frame3.Parent = Frame2
								UIListLayout3 = Instance.new("UIListLayout", Frame3)
								UIListLayout3.FillDirection = Enum.FillDirection.Horizontal
								UIListLayout3.HorizontalAlignment = Enum.HorizontalAlignment.Center
								UIListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center
								UIListLayout3.Padding = UDim.new(0, 4)
								ImageLabel2 = Instance.new("ImageLabel")
								ImageLabel2.Name = "Icon"
								ImageLabel2.BackgroundTransparency = 1
								ImageLabel2.Size = UDim2.new(0, 14, 0, 14)
								ImageLabel2.Visible = false
								ImageLabel2.Parent = Frame3
								TextLabel2 = Instance.new("TextLabel")
								TextLabel2.Name = "Name"
								TextLabel2.BackgroundTransparency = 1
								TextLabel2.AutomaticSize = Enum.AutomaticSize.XY
								TextLabel2.Font = Enum.Font.GothamBold
								TextLabel2.TextSize = 12
								TextLabel2.TextWrapped = false
								TextLabel2.TextYAlignment = Enum.TextYAlignment.Center
								TextLabel2.TextStrokeTransparency = 0
								TextLabel2.TextStrokeColor3 = Color3.new(0, 0, 0)
								TextLabel2.Parent = Frame3
								TextLabel3 = Instance.new("TextLabel")
								TextLabel3.Name = "Info"
								TextLabel3.BackgroundTransparency = 1
								TextLabel3.AutomaticSize = Enum.AutomaticSize.XY
								TextLabel3.Font = Enum.Font.GothamBold
								TextLabel3.TextSize = 11
								TextLabel3.TextWrapped = false
								TextLabel3.TextYAlignment = Enum.TextYAlignment.Center
								TextLabel3.RichText = true
								TextLabel3.TextStrokeTransparency = 0
								TextLabel3.TextStrokeColor3 = Color3.new(0, 0, 0)
								TextLabel3.Parent = Frame2
							end
						end

						Box = v1649:FindFirstChild("Box")

						if v1645 then
							Text = Box and Box:FindFirstChild("Text")
							Icon = Box and Box:FindFirstChild("Icon")

							if Text then
								s4 = "#FFFFFF"

								if p299.color then
									s5 = string.format("#%02X%02X%02X", math.floor(p299.color.R * 255), math.floor(p299.color.G * 255), math.floor(p299.color.B * 255))
									v1667 = tostring(name):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
									text = ""

									if v1644 then
										text = string.format("<font color=\"%s\">%s</font>", s5, v1667)
									end

									if infoRich == "" then
										Text.Text = text

										if Icon then
											if p299.icon and p299.icon ~= "" then
												Icon.Image = p299.icon
												Icon.Visible = true
											else
												Icon.Visible = false
											end
										end
									elseif text == "" then
										text = infoRich
										Text.Text = text

										if Icon then
											if p299.icon and p299.icon ~= "" then
												Icon.Image = p299.icon
												Icon.Visible = true
											else
												Icon.Visible = false
											end
										end
									elseif p299.noSeparator then
										text ..= " " .. infoRich
										Text.Text = text

										if Icon then
											if p299.icon and p299.icon ~= "" then
												Icon.Image = p299.icon
												Icon.Visible = true
											else
												Icon.Visible = false
											end
										end
									else
										text ..= " <font color=\"#888888\">·</font> " .. infoRich
										Text.Text = text

										if Icon then
											if p299.icon and p299.icon ~= "" then
												Icon.Image = p299.icon
												Icon.Visible = true
											else
												Icon.Visible = false
											end
										end
									end
								else
									v1669 = tostring(name):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
									text = ""

									if v1644 then
										text = string.format("<font color=\"%s\">%s</font>", s4, v1669)
									end

									if infoRich == "" then
										Text.Text = text

										if Icon then
											if p299.icon and p299.icon ~= "" then
												Icon.Image = p299.icon
												Icon.Visible = true
											else
												Icon.Visible = false
											end
										end
									elseif text == "" then
										text = infoRich
										Text.Text = text

										if Icon then
											if p299.icon and p299.icon ~= "" then
												Icon.Image = p299.icon
												Icon.Visible = true
											else
												Icon.Visible = false
											end
										end
									elseif p299.noSeparator then
										text ..= " " .. infoRich
										Text.Text = text

										if Icon then
											if p299.icon and p299.icon ~= "" then
												Icon.Image = p299.icon
												Icon.Visible = true
											else
												Icon.Visible = false
											end
										end
									else
										text ..= " <font color=\"#888888\">·</font> " .. infoRich
										Text.Text = text

										if Icon then
											if p299.icon and p299.icon ~= "" then
												Icon.Image = p299.icon
												Icon.Visible = true
											else
												Icon.Visible = false
											end
										end
									end
								end
							elseif Icon then
								if p299.icon and p299.icon ~= "" then
									Icon.Image = p299.icon
									Icon.Visible = true
								else
									Icon.Visible = false
								end
							end
						else
							Row1 = Box and Box:FindFirstChild("Row1")
							Name = Row1 and Row1:FindFirstChild("Name")
							Icon2 = Row1 and Row1:FindFirstChild("Icon")
							Info = Box and Box:FindFirstChild("Info")

							if Name then
								Name.Text = tostring(name):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
								Name.TextColor3 = p299.color or Color3.new(1, 1, 1)
							end

							if Icon2 then
								if p299.icon and p299.icon ~= "" then
									Icon2.Image = p299.icon
									Icon2.Visible = true
								else
									Icon2.Visible = false
								end
							end

							if Info then
								if infoRich == "" then
									Info.Visible = false
								else
									Info.Visible = true
									Info.Text = infoRich
								end
							end
						end
					end
				else
					v1648 = p297:FindFirstChild(p298)
					v1649 = v1648

					if v1648 and v1648:GetAttribute("Layout") ~= v1646 then
						v1648:Destroy()
						v1649 = nil
					end

					if not v1649 then
						BillboardGui = Instance.new("BillboardGui")
						v1649 = BillboardGui
						BillboardGui.Name = p298
						BillboardGui.AlwaysOnTop = true
						BillboardGui:SetAttribute("Layout", v1646)

						local uDim2 = v1645 and UDim2.new(0, 220, 0, 22) or UDim2.new(0, 220, 0, 34)

						BillboardGui.Size = uDim2

						local vector3New = Vector3.new
						local offsetY = p299.offsetY or 4

						BillboardGui.StudsOffset = vector3New(0, offsetY, 0)
						BillboardGui.Parent = p297
						Frame2 = Instance.new("Frame")
						Frame2.Name = "Box"
						Frame2.BackgroundTransparency = 1
						Frame2.Size = UDim2.new(1, 0, 1, 0)
						Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
						Frame2.Position = UDim2.new(0.5, 0, 0.5, 0)
						Frame2.Parent = BillboardGui

						if p299.noDistScale then
							BillboardGui:SetAttribute("NoDistScale", true)
						else
							UIScale = Instance.new("UIScale")
							UIScale.Name = "DistScale"
							UIScale.Scale = 1
							UIScale.Parent = Frame2
						end

						if v1645 then
							UIListLayout = Instance.new("UIListLayout", Frame2)
							UIListLayout.FillDirection = Enum.FillDirection.Horizontal
							UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
							UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
							UIListLayout.Padding = UDim.new(0, 4)
							ImageLabel = Instance.new("ImageLabel")
							ImageLabel.Name = "Icon"
							ImageLabel.BackgroundTransparency = 1
							ImageLabel.Size = UDim2.new(0, 14, 0, 14)
							ImageLabel.Visible = false
							ImageLabel.Parent = Frame2
							TextLabel = Instance.new("TextLabel")
							TextLabel.Name = "Text"
							TextLabel.BackgroundTransparency = 1
							TextLabel.AutomaticSize = Enum.AutomaticSize.XY
							TextLabel.Font = Enum.Font.GothamBold
							TextLabel.TextSize = 12
							TextLabel.TextWrapped = false
							TextLabel.TextYAlignment = Enum.TextYAlignment.Center
							TextLabel.RichText = true
							TextLabel.TextStrokeTransparency = 0
							TextLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
							TextLabel.Parent = Frame2
						else
							UIListLayout2 = Instance.new("UIListLayout", Frame2)
							UIListLayout2.FillDirection = Enum.FillDirection.Vertical
							UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Center
							UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center
							UIListLayout2.Padding = UDim.new(0, 0)
							Frame3 = Instance.new("Frame")
							Frame3.Name = "Row1"
							Frame3.BackgroundTransparency = 1
							Frame3.AutomaticSize = Enum.AutomaticSize.XY
							Frame3.Size = UDim2.new(0, 0, 0, 16)
							Frame3.Parent = Frame2
							UIListLayout3 = Instance.new("UIListLayout", Frame3)
							UIListLayout3.FillDirection = Enum.FillDirection.Horizontal
							UIListLayout3.HorizontalAlignment = Enum.HorizontalAlignment.Center
							UIListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center
							UIListLayout3.Padding = UDim.new(0, 4)
							ImageLabel2 = Instance.new("ImageLabel")
							ImageLabel2.Name = "Icon"
							ImageLabel2.BackgroundTransparency = 1
							ImageLabel2.Size = UDim2.new(0, 14, 0, 14)
							ImageLabel2.Visible = false
							ImageLabel2.Parent = Frame3
							TextLabel2 = Instance.new("TextLabel")
							TextLabel2.Name = "Name"
							TextLabel2.BackgroundTransparency = 1
							TextLabel2.AutomaticSize = Enum.AutomaticSize.XY
							TextLabel2.Font = Enum.Font.GothamBold
							TextLabel2.TextSize = 12
							TextLabel2.TextWrapped = false
							TextLabel2.TextYAlignment = Enum.TextYAlignment.Center
							TextLabel2.TextStrokeTransparency = 0
							TextLabel2.TextStrokeColor3 = Color3.new(0, 0, 0)
							TextLabel2.Parent = Frame3
							TextLabel3 = Instance.new("TextLabel")
							TextLabel3.Name = "Info"
							TextLabel3.BackgroundTransparency = 1
							TextLabel3.AutomaticSize = Enum.AutomaticSize.XY
							TextLabel3.Font = Enum.Font.GothamBold
							TextLabel3.TextSize = 11
							TextLabel3.TextWrapped = false
							TextLabel3.TextYAlignment = Enum.TextYAlignment.Center
							TextLabel3.RichText = true
							TextLabel3.TextStrokeTransparency = 0
							TextLabel3.TextStrokeColor3 = Color3.new(0, 0, 0)
							TextLabel3.Parent = Frame2
						end
					end

					Box = v1649:FindFirstChild("Box")

					if v1645 then
						Text = Box and Box:FindFirstChild("Text")
						Icon = Box and Box:FindFirstChild("Icon")

						if Text then
							s4 = "#FFFFFF"

							if p299.color then
								s5 = string.format("#%02X%02X%02X", math.floor(p299.color.R * 255), math.floor(p299.color.G * 255), math.floor(p299.color.B * 255))
								v1667 = tostring(name):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
								text = ""

								if v1644 then
									text = string.format("<font color=\"%s\">%s</font>", s5, v1667)
								end

								if infoRich == "" then
									Text.Text = text

									if Icon then
										if p299.icon and p299.icon ~= "" then
											Icon.Image = p299.icon
											Icon.Visible = true
										else
											Icon.Visible = false
										end
									end
								elseif text == "" then
									text = infoRich
									Text.Text = text

									if Icon then
										if p299.icon and p299.icon ~= "" then
											Icon.Image = p299.icon
											Icon.Visible = true
										else
											Icon.Visible = false
										end
									end
								elseif p299.noSeparator then
									text ..= " " .. infoRich
									Text.Text = text

									if Icon then
										if p299.icon and p299.icon ~= "" then
											Icon.Image = p299.icon
											Icon.Visible = true
										else
											Icon.Visible = false
										end
									end
								else
									text ..= " <font color=\"#888888\">·</font> " .. infoRich
									Text.Text = text

									if Icon then
										if p299.icon and p299.icon ~= "" then
											Icon.Image = p299.icon
											Icon.Visible = true
										else
											Icon.Visible = false
										end
									end
								end
							else
								v1669 = tostring(name):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
								text = ""

								if v1644 then
									text = string.format("<font color=\"%s\">%s</font>", s4, v1669)
								end

								if infoRich == "" then
									Text.Text = text

									if Icon then
										if p299.icon and p299.icon ~= "" then
											Icon.Image = p299.icon
											Icon.Visible = true
										else
											Icon.Visible = false
										end
									end
								elseif text == "" then
									text = infoRich
									Text.Text = text

									if Icon then
										if p299.icon and p299.icon ~= "" then
											Icon.Image = p299.icon
											Icon.Visible = true
										else
											Icon.Visible = false
										end
									end
								elseif p299.noSeparator then
									text ..= " " .. infoRich
									Text.Text = text

									if Icon then
										if p299.icon and p299.icon ~= "" then
											Icon.Image = p299.icon
											Icon.Visible = true
										else
											Icon.Visible = false
										end
									end
								else
									text ..= " <font color=\"#888888\">·</font> " .. infoRich
									Text.Text = text

									if Icon then
										if p299.icon and p299.icon ~= "" then
											Icon.Image = p299.icon
											Icon.Visible = true
										else
											Icon.Visible = false
										end
									end
								end
							end
						elseif Icon then
							if p299.icon and p299.icon ~= "" then
								Icon.Image = p299.icon
								Icon.Visible = true
							else
								Icon.Visible = false
							end
						end
					else
						Row1 = Box and Box:FindFirstChild("Row1")
						Name = Row1 and Row1:FindFirstChild("Name")
						Icon2 = Row1 and Row1:FindFirstChild("Icon")
						Info = Box and Box:FindFirstChild("Info")

						if Name then
							Name.Text = tostring(name):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
							color = p299.color or Color3.new(1, 1, 1)
							Name.TextColor3 = color
						end

						if Icon2 then
							if p299.icon and p299.icon ~= "" then
								Icon2.Image = p299.icon
								Icon2.Visible = true
							else
								Icon2.Visible = false
							end
						end

						if Info then
							if infoRich == "" then
								Info.Visible = false
							else
								Info.Visible = true
								Info.Text = infoRich
							end
						end
					end
				end
			end

			local function v1693()
				return spilled.LocalPlayer.Team and spilled.LocalPlayer.Team.Name == "Survivors"
			end
			local function v1694(p300)
				local Humanoid = p300:FindFirstChildOfClass("Humanoid")

				if not Humanoid then
					return false
				end

				local Animator = Humanoid:FindFirstChildOfClass("Animator")

				if not Animator then
					return false
				end

				for _, v in ipairs(Animator:GetPlayingAnimationTracks()) do
					if v.Animation and string.find(tostring(v.Animation.AnimationId), "126081405469607") then
						return true
					end
				end

				return false
			end

			do
				do
					local function v1699(p301)
						if not _G.Neox.FakePerks.QuickRecoveryEnabled then
							return
						end

						if not v1693() then
							return
						end

						if _G.Neox.FakePerks.boostActive then
							return
						end

						if tick() - _G.Neox.FakePerks.lastQRTime < _G.Neox.FakePerks.PerkCooldown then
							return
						end

						_G.Neox.FakePerks.boostActive = true
						_G.Neox.FakePerks.lastQRTime = tick()

						local now = tick()

						task.spawn(function()
							while _G.Neox.FakePerks.QuickRecoveryEnabled and tick() - now < 3 do
								if p301 and p301.Parent then
									p301:SetAttribute("speedboost", 1.4)
								end

								task.wait()
							end

							if p301 and p301.Parent then
								p301:SetAttribute("speedboost", 1)
							end

							_G.Neox.FakePerks.boostActive = false
						end)
					end
					local function v1701(p302)
						if _G.Neox.FakePerks.qrConnection then
							_G.Neox.FakePerks.qrConnection:Disconnect()
							_G.Neox.FakePerks.qrConnection = nil
						end

						if not p302 then
							return
						end

						_G.Neox.FakePerks.qrConnection = p302:GetAttributeChangedSignal("isvaulting"):Connect(function()
							if p302:GetAttribute("isvaulting") == true then
								task.spawn(function()
									task.wait(0.05)

									local v1702 = v1694(p302)
									local v1703 = v1702

									if not v1702 then
										task.wait(0.05)
										v1703 = v1694(p302)
									end

									if not v1703 and p302:GetAttribute("isvaulting") == true then
										v1699(p302)
									end
								end)
							end
						end)
					end

					ToggleQuickRecovery = function(p303)
						_G.Neox.FakePerks.QuickRecoveryEnabled = p303

						if p303 and spilled.LocalPlayer.Character then
							v1701(spilled.LocalPlayer.Character)
						elseif not p303 and _G.Neox.FakePerks.qrConnection then
							_G.Neox.FakePerks.qrConnection:Disconnect()
							_G.Neox.FakePerks.qrConnection = nil
						end

						local Notify = spilled.v323.Notify
						local t60 = {
							Title = "Fake Quick Recovery"
						}

						t60.Description = p303 and "Enabled" or "Disabled"
						t60.Duration = 2
						Notify(spilled.v323, t60)
					end

					local function v1706(p304)
						if not _G.Neox.FakePerks.PerfectLandingEnabled then
							return
						end

						if not v1693() then
							return
						end

						if _G.Neox.FakePerks.perfectLandingBoostActive then
							return
						end

						if tick() - _G.Neox.FakePerks.lastPLTime < _G.Neox.FakePerks.PerkCooldown then
							return
						end

						_G.Neox.FakePerks.perfectLandingBoostActive = true
						_G.Neox.FakePerks.lastPLTime = tick()

						local now = tick()

						task.spawn(function()
							while _G.Neox.FakePerks.perfectLandingBoostActive and tick() - now < 3 do
								if p304 and p304.Parent then
									p304:SetAttribute("speedboost", 1.4)
								end

								task.wait()
							end

							if p304 and p304.Parent then
								p304:SetAttribute("speedboost", 1)
							end

							_G.Neox.FakePerks.perfectLandingBoostActive = false
						end)
					end

					do
						do
							local function v1708(p305)
								if _G.Neox.FakePerks.plConnection then
									_G.Neox.FakePerks.plConnection:Disconnect()
									_G.Neox.FakePerks.plConnection = nil
								end

								if not p305 then
									return
								end

								_G.Neox.FakePerks.plConnection = p305:GetAttributeChangedSignal("speedboost"):Connect(function()
									if not v1693() then
										return
									end

									if p305:GetAttribute("speedboost") == 0.625 then
										v1706(p305)
									end
								end)
							end

							TogglePerfectLanding = function(p306)
								_G.Neox.FakePerks.PerfectLandingEnabled = p306

								if p306 then
									if spilled.LocalPlayer.Character then
										v1708(spilled.LocalPlayer.Character)
									end
								else
									if _G.Neox.FakePerks.plConnection then
										_G.Neox.FakePerks.plConnection:Disconnect()
										_G.Neox.FakePerks.plConnection = nil
									end

									if _G.Neox.FakePerks.perfectLandingBoostActive and spilled.LocalPlayer.Character then
										spilled.LocalPlayer.Character:SetAttribute("speedboost", 1)
										_G.Neox.FakePerks.perfectLandingBoostActive = false
									end
								end

								local Notify = spilled.v323.Notify
								local t61 = {
									Title = "Fake Perfect Landing"
								}

								t61.Description = p306 and "Enabled" or "Disabled"
								t61.Duration = 2
								Notify(spilled.v323, t61)
							end

							local function v1711(p307)
								if _G.Neox.FakePerks.fsConnection then
									_G.Neox.FakePerks.fsConnection:Disconnect()
									_G.Neox.FakePerks.fsConnection = nil
								end

								if _G.Neox.FakePerks.fsAnimConnection then
									_G.Neox.FakePerks.fsAnimConnection:Disconnect()
									_G.Neox.FakePerks.fsAnimConnection = nil
								end

								if not p307 then
									return
								end

								local Humanoid = p307:WaitForChild("Humanoid", 3)

								if not Humanoid then
									return
								end

								local Animator = Humanoid:WaitForChild("Animator", 3)

								if not Animator then
									return
								end

								_G.Neox.FakePerks.fsAnimConnection = Animator.AnimationPlayed:Connect(function(p308)
									if not p308.Animation then
										return
									end

									if p308.Animation.AnimationId ~= "rbxassetid://136962284480779" then
										return
									end

									local connection

									connection = p308.Stopped:Connect(function()
										if connection then
											connection:Disconnect()
										end

										_G.Neox.FakePerks.lastFSTime = tick()
										_G.Neox.FakePerks.fsOnCooldown = true

										if p307 and p307.Parent then
											p307:SetAttribute("Flowstate", false)
										end

										task.delay(_G.Neox.FakePerks.PerkCooldown, function()
											_G.Neox.FakePerks.fsOnCooldown = false

											if _G.Neox.FakePerks.FlowstateEnabled and p307 and p307.Parent then
												p307:SetAttribute("Flowstate", true)
											end
										end)
									end)
								end)
								_G.Neox.FakePerks.fsConnection = p307:GetAttributeChangedSignal("Flowstate"):Connect(function()
									if not _G.Neox.FakePerks.FlowstateEnabled then
										return
									end

									if not v1693() then
										return
									end

									local attribute = p307:GetAttribute("Flowstate")

									if attribute ~= true then
										if attribute == false and not _G.Neox.FakePerks.fsOnCooldown and _G.Neox.FakePerks.PerkCooldown <= tick() - _G.Neox.FakePerks.lastFSTime then
											p307:SetAttribute("Flowstate", true)
										end
									elseif _G.Neox.FakePerks.fsOnCooldown or tick() - _G.Neox.FakePerks.lastFSTime < _G.Neox.FakePerks.PerkCooldown then
										p307:SetAttribute("Flowstate", false)
									end
								end)
								task.wait(0.5)

								if _G.Neox.FakePerks.FlowstateEnabled and p307.Parent then
									p307:SetAttribute("Flowstate", true)
								end
							end

							ToggleFlowstate = function(p309)
								_G.Neox.FakePerks.FlowstateEnabled = p309

								if p309 then
									if spilled.LocalPlayer.Character then
										v1711(spilled.LocalPlayer.Character)
									end
								else
									if _G.Neox.FakePerks.fsConnection then
										_G.Neox.FakePerks.fsConnection:Disconnect()
										_G.Neox.FakePerks.fsConnection = nil
									end

									if _G.Neox.FakePerks.fsAnimConnection then
										_G.Neox.FakePerks.fsAnimConnection:Disconnect()
										_G.Neox.FakePerks.fsAnimConnection = nil
									end

									if spilled.LocalPlayer.Character then
										spilled.LocalPlayer.Character:SetAttribute("Flowstate", false)
									end
								end

								local Notify = spilled.v323.Notify
								local t62 = {
									Title = "Fake Flowstate"
								}

								t62.Description = p309 and "Enabled" or "Disabled"
								t62.Duration = 2
								Notify(spilled.v323, t62)
							end

							local function v1718()
								local adrenalineConns = _G.Neox.FakePerks.adrenalineConns

								if not adrenalineConns then
									return
								end

								for _, adrenalineConn in ipairs(adrenalineConns) do
									pcall(function()
										adrenalineConn:Disconnect()
									end)
								end

								_G.Neox.FakePerks.adrenalineConns = {}
							end
							local function v1722(p310)
								if not _G.Neox.FakePerks.FakeAdrenalineRush then
									return
								end

								if not v1693() then
									return
								end

								if not p310 or not p310.Parent then
									return
								end

								if _G.Neox.FakePerks.boostActive then
									return
								end

								if tick() - (_G.Neox.FakePerks.lastARTime or 0) < _G.Neox.FakePerks.PerkCooldown then
									return
								end

								_G.Neox.FakePerks.boostActive = true
								_G.Neox.FakePerks.lastARTime = tick()

								local now = tick()

								task.spawn(function()
									while _G.Neox.FakePerks.FakeAdrenalineRush and tick() - now < 5 do
										if p310 and p310.Parent then
											p310:SetAttribute("speedboost", 1.4)
										end

										task.wait()
									end

									if p310 and p310.Parent then
										p310:SetAttribute("speedboost", 1)
									end

									_G.Neox.FakePerks.boostActive = false
								end)
							end
							local function v1724(p311)
								if not p311 then
									return
								end

								local Humanoid = p311:FindFirstChildOfClass("Humanoid")

								if not Humanoid then
									Humanoid = p311:WaitForChild("Humanoid", 5)

									if not Humanoid then
										return
									end
								end

								local Health = Humanoid.Health

								table.insert(_G.Neox.FakePerks.adrenalineConns, Humanoid.HealthChanged:Connect(function(health)
									if not _G.Neox.FakePerks.FakeAdrenalineRush then
										return
									end

									if health < Health and health <= 50 and health > 0 then
										v1722(p311)
									end

									Health = health
								end))
							end

							do
								do
									SetupFakeAdrenalineRush = function(p312)
										_G.Neox.FakePerks.FakeAdrenalineRush = p312 == true
										_G.Neox.FakePerks.adrenalineOn = p312 == true
										v1718()

										if not p312 then
											spilled.v323:Notify({
												Title = "Fake Perks",
												Description = "Adrenaline Rush OFF",
												Duration = 2
											})

											return
										end

										v1724(spilled.LocalPlayer.Character)
										table.insert(_G.Neox.FakePerks.adrenalineConns, spilled.LocalPlayer.CharacterAdded:Connect(function(character)
											task.wait(0.3)

											if _G.Neox.FakePerks.FakeAdrenalineRush then
												v1724(character)
											end
										end))
										spilled.v323:Notify({
											Title = "Fake Perks",
											Description = "Adrenaline Rush ON",
											Duration = 3
										})
									end
								end
							end

							local function v1727(character)
								task.wait(0.5)

								if _G.Neox.FakePerks.QuickRecoveryEnabled then
									v1701(character)
								end

								if _G.Neox.FakePerks.PerfectLandingEnabled then
									v1708(character)
								end

								if _G.Neox.FakePerks.FlowstateEnabled then
									v1711(character)
								end

								if _G.Neox.FakePerks.FakeAdrenalineRush then
									v1724(character)
								end
							end

							if spilled.LocalPlayer.Character then
								v1727(spilled.LocalPlayer.Character)
							end

							spilled.LocalPlayer.CharacterAdded:Connect(v1727)
						end
					end

					do
						local function v1728()
							if not _G.Neox.StreamerMode.Enabled then
								return
							end

							local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")

							if not PlayerGui then
								return
							end

							local function v1730(p313)
								if p313:IsA("TextLabel") or p313:IsA("TextButton") or p313:IsA("TextBox") then
									local function v1731()
										if not _G.Neox.StreamerMode.Enabled then
											return
										end

										local Text = p313.Text
										local v1733 = Text
										local v1734 = false

										if not p313:GetAttribute("OriginalText") then
											p313:SetAttribute("OriginalText", Text)
										end

										for _, player in ipairs(spilled.Players:GetPlayers()) do
											if string.find(v1733, player.Name) or string.find(v1733, player.DisplayName) then
												v1733 = string.gsub(string.gsub(v1733, player.Name, "NEOX"), player.DisplayName, "NEOX")
												v1734 = true
											end
										end

										if v1734 and p313.Text ~= v1733 then
											p313.Text = v1733
										end
									end

									v1731()

									local connection = p313:GetPropertyChangedSignal("Text"):Connect(v1731)

									table.insert(_G.Neox.StreamerMode.SpooferConns, connection)
								elseif p313:IsA("ImageLabel") or p313:IsA("ImageButton") then
									local function v1738()
										if not _G.Neox.StreamerMode.Enabled then
											return
										end

										local Image = p313.Image

										for _, player in ipairs(spilled.Players:GetPlayers()) do
											if string.find(Image, tostring(player.UserId)) then
												if not p313:GetAttribute("OriginalImage") then
													p313:SetAttribute("OriginalImage", Image)
												end

												if p313.Image ~= "rbxassetid://118755181202304" then
													p313.Image = "rbxassetid://118755181202304"
												end

												break
											end
										end
									end

									v1738()

									local connection = p313:GetPropertyChangedSignal("Image"):Connect(v1738)

									table.insert(_G.Neox.StreamerMode.SpooferConns, connection)
								end
							end

							for _, descendant in ipairs(PlayerGui:GetDescendants()) do
								v1730(descendant)
							end

							local connection = PlayerGui.DescendantAdded:Connect(function(descendant)
								task.defer(function()
									v1730(descendant)
								end)
							end)

							table.insert(_G.Neox.StreamerMode.SpooferConns, connection)
						end
						local function v1746()
							for _, spooferConn in ipairs(_G.Neox.StreamerMode.SpooferConns) do
								if spooferConn.Connected then
									spooferConn:Disconnect()
								end
							end

							table.clear(_G.Neox.StreamerMode.SpooferConns)

							local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")

							if PlayerGui then
								for _, descendant in ipairs(PlayerGui:GetDescendants()) do
									if descendant:IsA("TextLabel") or descendant:IsA("TextButton") or descendant:IsA("TextBox") then
										local attribute = descendant:GetAttribute("OriginalText")

										if attribute then
											descendant.Text = attribute
											descendant:SetAttribute("OriginalText", nil)
										end
									elseif descendant:IsA("ImageLabel") or descendant:IsA("ImageButton") then
										local attribute = descendant:GetAttribute("OriginalImage")

										if attribute then
											descendant.Image = attribute
											descendant:SetAttribute("OriginalImage", nil)
										end
									end
								end
							end
						end

						do
							v1625 = function(p314)
								_G.Neox.StreamerMode.Enabled = p314

								if p314 then
									v1728()
									spilled.v323:Notify({
										Title = "Streamer Mode",
										Description = "Enabled - Player names hidden",
										Duration = 3
									})
								else
									v1746()
									spilled.v323:Notify({
										Title = "Streamer Mode",
										Description = "Disabled",
										Duration = 2
									})
								end
							end
							spilled.LocalPlayer.CharacterAdded:Connect(function()
								task.wait(1)

								if _G.Neox.StreamerMode.Enabled then
									v1746()
									v1552()
									task.wait(0.5)
									v1728()
								end
							end)
							spilled.PlayerGui.ChildAdded:Connect(function()
								task.wait(0.5)

								if _G.Neox.StreamerMode.Enabled then
									v1728()
								end
							end)
						end
					end

					v1626 = function(p315)
						_G.Neox.StretchRes.Enabled = p315

						local Notify = spilled.v323.Notify
						local t63 = {
							Title = "Stretch Res"
						}

						t63.Description = p315 and "Enabled" or "Disabled"
						t63.Duration = 2
						Notify(spilled.v323, t63)
					end

					do
						local t64 = {}

						UpdateHookData = function()
							for _, player in pairs(spilled.Players:GetPlayers()) do
								if player ~= spilled.LocalPlayer and player.Team and player.Team.Name == "Survivors" then
									t64[player.Name] = player:GetAttribute("HookCount") or 0
								end
							end
						end
						CreateHookESP = function(p316, p317)
							if not _G.Neox.ESPConfig.HookCount then
								return
							end

							local name = "HookESP_" .. p316.Name
							local v1760 = p316:FindFirstChild(name)

							if v1760 then
								v1760:Destroy()
							end

							local BillboardGui = Instance.new("BillboardGui")

							BillboardGui.Name = name
							BillboardGui.Parent = p316
							BillboardGui.AlwaysOnTop = true
							BillboardGui.Size = UDim2.new(0, 40, 0, 14)
							BillboardGui.StudsOffset = Vector3.new(0, 5.5, 0)

							local TextLabel = Instance.new("TextLabel")

							TextLabel.Size = UDim2.new(1, 0, 1, 0)
							TextLabel.BackgroundTransparency = 1
							TextLabel.Font = Enum.Font.GothamBold
							TextLabel.TextSize = 11
							TextLabel.TextScaled = true
							TextLabel.Text = string.format("Hooked %d", p317)
							TextLabel.TextXAlignment = Enum.TextXAlignment.Center
							TextLabel.TextYAlignment = Enum.TextYAlignment.Center
							TextLabel.Parent = BillboardGui

							if p317 >= 3 then
								TextLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
							elseif p317 >= 2 then
								TextLabel.TextColor3 = Color3.fromRGB(255, 200, 50)
							else
								TextLabel.TextColor3 = Color3.fromRGB(240, 238, 255)
							end

							local UIStroke2 = Instance.new("UIStroke")

							UIStroke2.Color = Color3.fromRGB(0, 0, 0)
							UIStroke2.Thickness = 2
							UIStroke2.Transparency = 0.5
							UIStroke2.Parent = TextLabel
						end

						local t65 = {
							"rbxassetid://120434965879067",
							"rbxassetid://81511619438196",
							"rbxassetid://130571419892864"
						}

						CreateHookUICounter = function(p318, p319)
							if not p318 then
								return
							end

							local v1765 = tonumber(p319) or 0
							local NEOX_HookCounter = p318:FindFirstChild("NEOX_HookCounter")
							local v1767 = NEOX_HookCounter

							if v1765 <= 0 then
								if NEOX_HookCounter then
									NEOX_HookCounter:Destroy()
								end

								return
							end

							local v1768 = t65[math.clamp(v1765, 1, 3)]

							if not v1768 then
								return
							end

							if not NEOX_HookCounter then
								local ImageLabel = Instance.new("ImageLabel")

								v1767 = ImageLabel
								ImageLabel.Name = "NEOX_HookCounter"
								ImageLabel.BackgroundTransparency = 1
								ImageLabel.ZIndex = (p318.ZIndex or 1) + 1
								ImageLabel.Parent = p318
							end

							v1767.Size = UDim2.new(0.509, 0, 0.51, 0)
							v1767.Position = UDim2.new(0.91, 0, 0.18, 0)
							v1767.AnchorPoint = Vector2.new(0.5, 0.5)
							v1767.Image = v1768
							v1767.ScaleType = Enum.ScaleType.Fit
						end
						UpdateHookUICounter = function()
							if GetRole() ~= "Killer" then
								ClearHookUICounter()

								return
							end

							local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")

							if not PlayerGui then
								return
							end

							local function v1771(p320)
								if p320 and type(p320) == "string" then
									return tonumber(p320:match("id=(%d+)"))
								end

								return nil
							end

							local v1772, v1773, v1774 = ipairs(PlayerGui:GetChildren())

							while true do
								local v1775, v1776 = v1772(v1773, v1774)

								if v1775 == nil then
									break
								end

								v1774 = v1775

								if typeof(v1776) == "Instance" then
									local Frame2 = v1776:FindFirstChild("Frame")

									if Frame2 and Frame2:IsA("Frame") then
										for _, child in ipairs(Frame2:GetChildren()) do
											local ImageLabel = child:FindFirstChild("ImageLabel")

											if ImageLabel then
												local attribute = child:GetAttribute("UserId") or v1771(ImageLabel.Image)
												local playerByUserId = attribute and spilled.Players:GetPlayerByUserId(tonumber(attribute)) or nil

												if playerByUserId and playerByUserId ~= spilled.LocalPlayer and playerByUserId.Team and playerByUserId.Team.Name == "Survivors" then
													CreateHookUICounter(ImageLabel, t64[playerByUserId.Name] or playerByUserId:GetAttribute("HookCount") or 0)
												else
													local NEOX_HookCounter = ImageLabel:FindFirstChild("NEOX_HookCounter")

													if NEOX_HookCounter then
														NEOX_HookCounter:Destroy()
													end
												end
											end
										end

										v1774 = v1775
									end
								end
							end
						end
						ClearHookUICounter = function()
							local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")

							if not PlayerGui then
								return
							end

							local v1785, v1786, v1787 = ipairs(PlayerGui:GetChildren())

							while true do
								local v1788, v1789 = v1785(v1786, v1787)

								if v1788 == nil then
									break
								end

								v1787 = v1788

								if typeof(v1789) == "Instance" then
									local Frame2 = v1789:FindFirstChild("Frame")

									if Frame2 and Frame2:IsA("Frame") then
										for _, child in ipairs(Frame2:GetChildren()) do
											local ImageLabel = child:FindFirstChild("ImageLabel")
											local NEOX_HookCounter = ImageLabel and ImageLabel:FindFirstChild("NEOX_HookCounter")

											if NEOX_HookCounter then
												NEOX_HookCounter:Destroy()
											end
										end

										v1787 = v1788
									end
								end
							end
						end
						UpdateHookESP = function()
							if not _G.Neox.ESPConfig.HookCount then
								ClearHookESP()
							end
						end
						ClearHookESP = function()
							local v1795, v1796, v1797 = pairs(spilled.Players:GetPlayers())
							local v1798 = v1797
							local v1799 = v1795
							local v1800 = v1796

							while true do
								local v1801, v1802 = v1799(v1800, v1798)

								if v1801 == nil then
									break
								end

								v1798 = v1801

								if v1802.Character then
									for _, child in pairs(v1802.Character:GetChildren()) do
										if string.match(child.Name, "^HookESP_") then
											child:Destroy()
										end
									end

									v1798 = v1801
								end
							end
						end
						ClearESP = function(p321)
							if p321 == "Player" then
								for _, player in pairs(spilled.Players:GetPlayers()) do
									if player.Character then
										if player.Character:FindFirstChild("PEH") then
											player.Character.PEH:Destroy()
										end

										if player.Character:FindFirstChild("PE_Text") then
											player.Character.PE_Text:Destroy()
										end
									end
								end
							elseif p321 == "Killer" then
								for _, player in pairs(spilled.Players:GetPlayers()) do
									if player.Character then
										if player.Character:FindFirstChild("KEH") then
											player.Character.KEH:Destroy()
										end

										if player.Character:FindFirstChild("KE_Text") then
											player.Character.KE_Text:Destroy()
										end
									end
								end
							elseif p321 == "Generator" then
								for _, generator in pairs(spilled.t51.Generators) do
									if generator.model and generator.model.Parent then
										if generator.model:FindFirstChild("GEH") then
											generator.model.GEH:Destroy()
										end
									end

									if generator.part and generator.part.Parent then
										if generator.part:FindFirstChild("GE_Text") then
											generator.part.GE_Text:Destroy()
										end
									end
								end
							elseif p321 == "Pallet" then
								for _, pallet in pairs(spilled.t51.Pallets) do
									if pallet and pallet.Parent and pallet:FindFirstChild("PalletEH") then
										pallet.PalletEH:Destroy()
									end
								end
							elseif p321 == "Hook" then
								for _, hook in pairs(spilled.t51.Hooks) do
									if hook and hook.Parent and hook:FindFirstChild("HookEH") then
										hook.HookEH:Destroy()
									end
								end
							elseif p321 == "Window" then
								for _, window in pairs(spilled.t51.Windows) do
									if window and window.Parent and window:FindFirstChild("WindowEH") then
										window.WindowEH:Destroy()
									end
								end
							elseif p321 == "Gate" then
								for _, gate in pairs(spilled.t51.Gates) do
									if gate and gate.Parent and gate:FindFirstChild("GateEH") then
										gate.GateEH:Destroy()
									end
								end
							elseif p321 == "SCP" then
								for _, scP in pairs(spilled.t51.SCPs) do
									if scP and scP.Parent and scP:FindFirstChild("SCPEH") then
										scP.SCPEH:Destroy()
									end
								end
							end
						end
						ClearAllESP = function()
							ClearESP("Player")
							ClearESP("Killer")
							ClearESP("Generator")
							ClearESP("Pallet")
							ClearESP("Hook")
							ClearESP("Gate")
							ClearESP("SCP")
							ClearESP("Window")
							ClearHookESP()
						end
						GetSurvivorStatus = function(p322)
							if not p322 then
								return nil, nil
							end

							if p322:GetAttribute("IsHooked") == true then
								return "HOOKED", _G.Neox.ESPColors.Hooked
							end

							if p322:GetAttribute("Knocked") == true then
								return "DOWN", _G.Neox.ESPColors.Downed
							end

							local Humanoid = p322:FindFirstChildOfClass("Humanoid")

							if Humanoid and Humanoid.Health > 0 and Humanoid.Health < Humanoid.MaxHealth then
								return "INJURED", _G.Neox.ESPColors.Injured
							end

							return nil, nil
						end
						buildInfoRich = function(p323, p324, p325, p326, p327)
							local t66 = {}

							if p323 and p323 ~= "" then
								local s6 = "#FFFFFF"

								if p323 == "INJURED" then
									s6 = "#FF8C00"
								elseif p323 == "DOWN" then
									s6 = "#FF2828"
								elseif p323 == "HOOKED" then
									s6 = "#F0F0FF"
								end

								table.insert(t66, string.format("<font color=\"%s\">%s</font>", s6, p323))
							end

							if p325 then
								table.insert(t66, string.format("<font color=\"#FFFFFF\">%dm</font>", p325))
							end

							if not p327 and p326 and p323 ~= "HOOKED" then
								local s7 = "#C8C8C8"

								if p326 >= 3 then
									s7 = "#FF3232"
								elseif p326 >= 2 then
									s7 = "#FFC832"
								end

								table.insert(t66, string.format("<font color=\"%s\">Hooked %d</font>", s7, p326))
							end

							return table.concat(t66, " <font color=\"#888888\">·</font> ")
						end
						UpdatePlayerESP = function()
							if not _G.Neox.ESPConfig.Master then
								return
							end

							local Character = spilled.LocalPlayer.Character
							local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

							if _G.Neox.ESPConfig.KillerWarn and HumanoidRootPart and GetRole() == "Survivor" then
								local KillerWarn = HumanoidRootPart:FindFirstChild("KillerWarn")
								local v1828 = KillerWarn
								local huge = math.huge

								for _, player in pairs(spilled.Players:GetPlayers()) do
									if player ~= spilled.LocalPlayer and player.Team and player.Team.Name == "Killer" and player.Character then
										local HumanoidRootPart2 = player.Character:FindFirstChild("HumanoidRootPart")

										if HumanoidRootPart2 then
											local Magnitude = (HumanoidRootPart2.Position - HumanoidRootPart.Position).Magnitude

											if Magnitude < huge then
												huge = Magnitude
											end
										end
									end
								end

								if huge <= 80 then
									if not KillerWarn then
										local BillboardGui = Instance.new("BillboardGui")

										v1828 = BillboardGui
										BillboardGui.Name = "KillerWarn"
										BillboardGui.Size = UDim2.new(0, 30, 0, 30)
										BillboardGui.AlwaysOnTop = true
										BillboardGui.StudsOffset = Vector3.new(0, 4, 0)
										BillboardGui.Parent = HumanoidRootPart

										local TextLabel = Instance.new("TextLabel")

										TextLabel.Name = "WarnText"
										TextLabel.Size = UDim2.new(1, 0, 1, 0)
										TextLabel.BackgroundTransparency = 1
										TextLabel.TextScaled = true
										TextLabel.TextStrokeTransparency = 0
										TextLabel.Font = Enum.Font.GothamBlack
										TextLabel.Parent = BillboardGui
									end

									local WarnText = v1828:FindFirstChild("WarnText")

									if WarnText then
										if huge <= 40 then
											WarnText.Text = "!!"
											WarnText.TextColor3 = Color3.fromRGB(255, 0, 0)
										else
											WarnText.Text = "!"
											WarnText.TextColor3 = Color3.fromRGB(255, 255, 0)
										end
									end
								elseif KillerWarn then
									KillerWarn:Destroy()
								end
							else
								local KillerWarn = HumanoidRootPart and HumanoidRootPart:FindFirstChild("KillerWarn")

								if KillerWarn then
									KillerWarn:Destroy()
								end
							end

							local v1838, v1839, v1840 = pairs(spilled.Players:GetPlayers())

							while true do
								local v1841, v1842 = v1838(v1839, v1840)

								if v1841 == nil then
									break
								end

								v1840 = v1841

								if v1842 ~= spilled.LocalPlayer and v1842.Character then
									local HumanoidRootPart2 = v1842.Character:FindFirstChild("HumanoidRootPart")

									if HumanoidRootPart2 and _G.Neox.ESPConfig.MaxDistance < (workspace.CurrentCamera.CFrame.Position - HumanoidRootPart2.Position).Magnitude then
										for _, v in ipairs({
											"PE_Text",
											"KE_Text",
											"PEH",
											"KEH"
										}) do
											local v1846 = v1842.Character:FindFirstChild(v)

											if v1846 then
												v1846:Destroy()
											end
										end

										v1840 = v1841
									else
										local v1847 = v1842.Team and v1842.Team.Name == "Killer"
										local Killer

										if v1847 then
											Killer = _G.Neox.ESPConfig.Killer
										else
											Killer = _G.Neox.ESPConfig.Player or _G.Neox.ESPConfig.HookCount
										end

										local v1849 = v1847 and "KE_Text" or "PE_Text"
										local name = v1847 and "KEH" or "PEH"
										local Killer2 = v1847 and _G.Neox.ESPColors.Killer or _G.Neox.ESPColors.Player
										local v1852
										local v1853

										if not v1847 and _G.Neox.ESPConfig.Status then
											local v1854, v1855 = GetSurvivorStatus(v1842.Character)

											if v1854 then
												v1852 = v1854
												v1853 = v1855
											end
										end

										if Killer then
											local v1856 = v1838
											local v1857 = v1839

											for _, v in ipairs({
												"PE_Text",
												"KE_Text"
											}) do
												if v ~= v1849 then
													local v1860 = v1842.Character:FindFirstChild(v)

													if v1860 then
														v1860:Destroy()
													end
												end
											end

											for _, v in ipairs({
												"PEH",
												"KEH"
											}) do
												if v ~= name then
													local v1863 = v1842.Character:FindFirstChild(v)

													if v1863 then
														v1863:Destroy()
													end
												end
											end

											v1840 = v1841
											v1838 = v1856
											v1839 = v1857

											if v1847 then
												for _, child in ipairs(v1842.Character:GetChildren()) do
													if string.match(child.Name, "^HookESP_") then
														child:Destroy()
													end
												end

												v1840 = v1841
												v1838 = v1856
												v1839 = v1857
											end

											local HumanoidRootPart3 = v1842.Character:FindFirstChild("HumanoidRootPart")
											local v1867 = HumanoidRootPart3 and math.floor(GetDistance(HumanoidRootPart3.Position)) or nil
											local v1868 = v1842.Character:FindFirstChild(name)
											local v1869 = v1868

											if not v1868 then
												local Highlight2 = Instance.new("Highlight")

												v1869 = Highlight2
												Highlight2.Name = name
												Highlight2.Parent = v1842.Character
											end

											v1869.FillColor = Killer2
											v1869.OutlineColor = Killer2
											v1869.FillTransparency = _G.Neox.ESPConfig.Outline and 1 or 0.5
											v1869.OutlineTransparency = 0

											local Name
											local v1872

											if _G.Neox.ESPConfig.Name then
												Name = v1842.Name

												if v1847 then
													local attribute = v1842:GetAttribute("SelectedKiller")

													if not attribute then
														local SelectedKiller = v1842:FindFirstChild("SelectedKiller")

														if SelectedKiller then
															pcall(function()
																attribute = SelectedKiller.Value
															end)
														end
													end

													if attribute and tostring(attribute) ~= "" then
														Name = tostring(attribute)
													end
												end

												if _G.Neox.ESPConfig.ItemIcon and not v1847 then
													local attribute = v1842:GetAttribute("EquippedItem")

													if attribute and attribute ~= "" then
														v1872 = getItemIcon(attribute)
													end
												end
											end

											local attribute

											if not v1847 and _G.Neox.ESPConfig.HookCount then
												attribute = t64[v1842.Name] or v1842:GetAttribute("HookCount") or 0
											end

											local v1877 = buildInfoRich(v1852, v1853, _G.Neox.ESPConfig.Distance and v1867 or nil, attribute, v1847)

											if not Name and v1877 == "" then
												local v1878 = v1842.Character:FindFirstChild(v1849)

												if v1878 then
													v1878:Destroy()
												end
											else
												CreateModernESP(v1842.Character, v1849, {
													name = Name or "",
													infoRich = v1877,
													color = Killer2,
													icon = v1872,
													offsetY = 4
												})
											end
										else
											local v1879 = v1842.Character:FindFirstChild(name)

											if v1879 then
												v1879:Destroy()
											end

											local v1880 = v1842.Character:FindFirstChild(v1849)

											if v1880 then
												v1880:Destroy()
											end
										end
									end
								end
							end
						end
						UpdateSCPESP = function()
							if not _G.Neox.ESPConfig.Master then
								return
							end

							if _G.Neox.ESPConfig.SCP then
								for _, scP in ipairs(spilled.t51.SCPs) do
									if scP and scP.Parent then
										local Humanoid = scP:FindFirstChildOfClass("Humanoid")
										local HumanoidRootPart = scP:FindFirstChild("HumanoidRootPart") or scP:FindFirstChild("Torso") or scP.PrimaryPart

										if HumanoidRootPart and _G.Neox.ESPConfig.MaxDistance < (workspace.CurrentCamera.CFrame.Position - HumanoidRootPart.Position).Magnitude then
											local SCPEH = scP:FindFirstChild("SCPEH")

											if SCPEH then
												SCPEH:Destroy()
											end
										elseif Humanoid and HumanoidRootPart and Humanoid.Health > 0 and math.floor(Humanoid.WalkSpeed) == 9 then
											local SCP = _G.Neox.ESPColors.SCP
											local SCPEH = scP:FindFirstChild("SCPEH")
											local v1888 = SCPEH

											if not SCPEH then
												local Highlight2 = Instance.new("Highlight")

												v1888 = Highlight2
												Highlight2.Name = "SCPEH"
												Highlight2.Parent = scP
											end

											v1888.FillColor = SCP
											v1888.OutlineColor = SCP
											v1888.FillTransparency = _G.Neox.ESPConfig.Outline and 1 or 0.5
											v1888.OutlineTransparency = 0
										else
											local SCPEH = scP:FindFirstChild("SCPEH")

											if SCPEH then
												SCPEH:Destroy()
											end
										end
									end
								end
							else
								ClearESP("SCP")
							end
						end
						UpdateStaticESP = function()
							if not _G.Neox.ESPConfig.Master then
								return
							end

							if _G.Neox.ESPConfig.Generator then
								for _, generator in pairs(spilled.t51.Generators) do
									local model = generator.model

									if model and model.Parent then
										local part = generator.part or model:FindFirstChildWhichIsA("BasePart")

										if part and _G.Neox.ESPConfig.MaxDistance < (workspace.CurrentCamera.CFrame.Position - part.Position).Magnitude then
											local GEH = model:FindFirstChild("GEH")

											if GEH then
												GEH:Destroy()
											end

											local GE_Text = model:FindFirstChild("GE_Text")

											if GE_Text then
												GE_Text:Destroy()
											end
										else
											local v1897 = math.floor(model:GetAttribute("RepairProgress") or 0)
											local v1898 = math.clamp(v1897 / 100, 0, 1)
											local v1899 = _G.Neox.ESPColors.Generator:Lerp(_G.Neox.ESPColors.GeneratorDone, v1898)
											local GEH = model:FindFirstChild("GEH")
											local v1901 = GEH

											if not GEH then
												local Highlight2 = Instance.new("Highlight")

												v1901 = Highlight2
												Highlight2.Name = "GEH"
												Highlight2.Parent = model
											end

											v1901.FillColor = v1899
											v1901.OutlineColor = v1899
											v1901.FillTransparency = _G.Neox.ESPConfig.Outline and 1 or 0.5
											v1901.OutlineTransparency = 0

											if _G.Neox.ESPConfig.GeneratorName then
												local s8

												if v1897 >= 100 then
													s8 = "DONE"
												else
													s8 = string.format("%d%%", v1897)
												end

												local Generator = _G.Neox.ESPColors.Generator
												local part2 = generator.part or model
												local v1906

												if part2:IsA("BasePart") then
													v1906 = part2.Size.Y / 2 + 1
												else
													v1906 = model:GetExtentsSize().Y / 2 + 1
												end

												CreateModernESP(part2, "GE_Text", {
													name = "GEN",
													infoRich = string.format("<font color=\"%s\">%s</font>", "#FF8000", s8),
													color = Generator,
													icon = nil,
													offsetY = v1906,
													noSeparator = true,
													noDistScale = true
												})
											else
												local GE_Text = model:FindFirstChild("GE_Text")

												if GE_Text then
													GE_Text:Destroy()
												end
											end
										end
									end
								end
							end

							if _G.Neox.ESPConfig.Pallet then
								for _, pallet in pairs(spilled.t51.Pallets) do
									if pallet and pallet.Parent then
										local BasePart = pallet:FindFirstChildWhichIsA("BasePart")

										if BasePart and _G.Neox.ESPConfig.MaxDistance < (workspace.CurrentCamera.CFrame.Position - BasePart.Position).Magnitude then
											local PalletEH = pallet:FindFirstChild("PalletEH")

											if PalletEH then
												PalletEH:Destroy()
											end
										else
											local PalletEH = pallet:FindFirstChild("PalletEH")
											local v1913 = PalletEH

											if not PalletEH then
												local Highlight2 = Instance.new("Highlight")

												v1913 = Highlight2
												Highlight2.Name = "PalletEH"
												Highlight2.Parent = pallet
											end

											v1913.Adornee = pallet
											v1913.FillColor = _G.Neox.ESPColors.Pallet
											v1913.OutlineColor = _G.Neox.ESPColors.Pallet
											v1913.FillTransparency = _G.Neox.ESPConfig.Outline and 1 or 0.5
											v1913.OutlineTransparency = 0
										end
									end
								end
							end

							if _G.Neox.ESPConfig.Window then
								for _, window in ipairs(spilled.t51.Windows) do
									if window and window.Parent then
										local Bottom = window:FindFirstChild("Bottom") or window:FindFirstChildWhichIsA("BasePart")

										if Bottom and _G.Neox.ESPConfig.MaxDistance < (workspace.CurrentCamera.CFrame.Position - Bottom.Position).Magnitude then
											local WindowEH = window:FindFirstChild("WindowEH")

											if WindowEH then
												WindowEH:Destroy()
											end
										elseif Bottom then
											local WindowEH = window:FindFirstChild("WindowEH")
											local v1920 = WindowEH

											if not WindowEH then
												local BoxHandleAdornment = Instance.new("BoxHandleAdornment")

												v1920 = BoxHandleAdornment
												BoxHandleAdornment.Name = "WindowEH"
												BoxHandleAdornment.Parent = window
												BoxHandleAdornment.AlwaysOnTop = true
												BoxHandleAdornment.ZIndex = 5
											end

											v1920.Adornee = Bottom
											v1920.Size = Bottom.Size
											v1920.Color3 = _G.Neox.ESPColors.Window
											v1920.Transparency = _G.Neox.ESPConfig.Outline and 0.8 or 0.4
										end
									end
								end
							end

							if _G.Neox.ESPConfig.Hook then
								for _, hook in ipairs(spilled.t51.Hooks) do
									if hook and hook.Parent then
										local HookPoint = hook:FindFirstChild("HookPoint") or hook:FindFirstChildWhichIsA("BasePart")

										if HookPoint and _G.Neox.ESPConfig.MaxDistance < (workspace.CurrentCamera.CFrame.Position - HookPoint.Position).Magnitude then
											local HookEH = hook:FindFirstChild("HookEH")

											if HookEH then
												HookEH:Destroy()
											end
										else
											local HookEH = hook:FindFirstChild("HookEH")
											local v1927 = HookEH

											if not HookEH then
												local Highlight2 = Instance.new("Highlight")

												v1927 = Highlight2
												Highlight2.Name = "HookEH"
												Highlight2.Parent = hook
											end

											v1927.FillColor = _G.Neox.ESPColors.Hook
											v1927.OutlineColor = _G.Neox.ESPColors.Hook
											v1927.FillTransparency = _G.Neox.ESPConfig.Outline and 1 or 0.5
											v1927.OutlineTransparency = 0
										end
									end
								end
							end

							if _G.Neox.ESPConfig.Gate then
								for _, gate in ipairs(spilled.t51.Gates) do
									if gate and gate.Parent then
										local BasePart = gate:FindFirstChildWhichIsA("BasePart")

										if BasePart and _G.Neox.ESPConfig.MaxDistance < (workspace.CurrentCamera.CFrame.Position - BasePart.Position).Magnitude then
											local GateEH = gate:FindFirstChild("GateEH")

											if GateEH then
												GateEH:Destroy()
											end
										else
											local GateEH = gate:FindFirstChild("GateEH")
											local v1934 = GateEH

											if not GateEH then
												local Highlight2 = Instance.new("Highlight")

												v1934 = Highlight2
												Highlight2.Name = "GateEH"
												Highlight2.Parent = gate
											end

											v1934.Adornee = gate
											v1934.FillColor = _G.Neox.ESPColors.Gate
											v1934.OutlineColor = _G.Neox.ESPColors.Gate
											v1934.FillTransparency = _G.Neox.ESPConfig.Outline and 1 or 0.5
											v1934.OutlineTransparency = 0
										end
									end
								end
							end
						end
						task.spawn(function()
							local CurrentCamera
							local v1937
							local v1938
							local v1939
							local v1940
							local v1941
							local HumanoidRootPart
							local scale
							local v1944
							local v1945
							local v1946
							local v1947
							local v1948
							local v1949
							local v1950
							local v1951
							local v1952
							local Box
							local DistScale
							local v1955
							local v1956
							local v1957
							local v1958
							local v1959
							local model
							local BasePart
							local scale2
							local v1963
							local GE_Text
							local Box2
							local DistScale2
							local n26 = 1

							while true do
								if n26 == 1 then
									if _G.Neox.ScriptAlive then
										n26 = 2
									else
										n26 = 26
									end

									continue
								end

								if n26 == 2 then
									task.wait(0.1)
									CurrentCamera = workspace.CurrentCamera

									if CurrentCamera then
										n26 = 3
									else
										n26 = 1
									end

									continue
								end

								if n26 == 3 then
									v1938, v1939, v1937 = ipairs(spilled.Players:GetPlayers())
									n26 = 4

									continue
								end

								if n26 == 4 then
									v1940, v1941 = v1938(v1939, v1937)

									if v1940 == nil then
										n26 = 16
									else
										n26 = 5
									end

									continue
								end

								if n26 == 5 then
									v1937 = v1940

									if v1941 == spilled.LocalPlayer or not v1941.Character then
										n26 = 4
									else
										n26 = 6
									end

									continue
								end

								if n26 == 6 then
									HumanoidRootPart = v1941.Character:FindFirstChild("HumanoidRootPart")

									if HumanoidRootPart then
										n26 = 7
									else
										n26 = 4
									end

									continue
								end

								if n26 == 7 then
									local Magnitude = (CurrentCamera.CFrame.Position - HumanoidRootPart.Position).Magnitude

									scale = math.clamp(40 / math.max(Magnitude, 5), 0.8, 1)
									v1944 = 4 + math.clamp((Magnitude - 40) * 0.05, 0, 6)

									local v1969

									v1945, v1946, v1969 = ipairs({
										"PE_Text",
										"KE_Text"
									})
									v1947 = v1938
									v1948 = v1939
									v1949 = v1969
									n26 = 8

									continue
								end

								if n26 == 8 then
									v1950, v1951 = v1945(v1946, v1949)

									if v1950 == nil then
										n26 = 15
									else
										n26 = 9
									end

									continue
								end

								if n26 == 9 then
									v1949 = v1950
									v1952 = v1941.Character:FindFirstChild(v1951)

									if v1952 and not v1952:GetAttribute("NoDistScale") then
										n26 = 10
									else
										n26 = 8
									end

									continue
								end

								if n26 == 10 then
									Box = v1952:FindFirstChild("Box")
									DistScale = Box

									if Box then
										n26 = 11
									else
										n26 = 12
									end

									continue
								end

								if n26 == 11 then
									DistScale = Box:FindFirstChild("DistScale")
									n26 = 12

									continue
								end

								if n26 == 12 then
									if DistScale then
										n26 = 13
									else
										n26 = 14
									end

									continue
								end

								if n26 == 13 then
									DistScale.Scale = scale
									n26 = 14

									continue
								end

								if n26 == 14 then
									v1952.StudsOffset = Vector3.new(0, v1944, 0)
									n26 = 8

									continue
								end

								if n26 == 15 then
									v1937 = v1940
									v1938 = v1947
									v1939 = v1948
									n26 = 4

									continue
								end

								if n26 == 16 then
									v1955, v1956, v1957 = pairs(spilled.t51.Generators)
									n26 = 17

									continue
								end

								if n26 == 17 then
									v1958, v1959 = v1955(v1956, v1957)

									if v1958 == nil then
										n26 = 1
									else
										n26 = 18
									end

									continue
								end

								if n26 == 18 then
									v1957 = v1958
									model = v1959.model

									if model and model.Parent then
										n26 = 19
									else
										n26 = 17
									end

									continue
								end

								if n26 == 19 then
									BasePart = model:FindFirstChildWhichIsA("BasePart")

									if BasePart then
										n26 = 20
									else
										n26 = 17
									end

									continue
								end

								if n26 == 20 then
									local Magnitude = (CurrentCamera.CFrame.Position - BasePart.Position).Magnitude

									scale2 = math.clamp(40 / math.max(Magnitude, 5), 0.8, 1)
									v1963 = 4 + math.clamp((Magnitude - 40) * 0.05, 0, 6)
									GE_Text = model:FindFirstChild("GE_Text")

									if GE_Text and not GE_Text:GetAttribute("NoDistScale") then
										n26 = 21
									else
										n26 = 17
									end

									continue
								end

								if n26 == 21 then
									Box2 = GE_Text:FindFirstChild("Box")
									DistScale2 = Box2

									if Box2 then
										n26 = 22
									else
										n26 = 23
									end

									continue
								end

								if n26 == 22 then
									DistScale2 = Box2:FindFirstChild("DistScale")
									n26 = 23

									continue
								end

								if n26 == 23 then
									if DistScale2 then
										n26 = 24
									else
										n26 = 25
									end

									continue
								end

								if n26 == 24 then
									DistScale2.Scale = scale2
									n26 = 25

									continue
								end

								if n26 == 25 then
									GE_Text.StudsOffset = Vector3.new(0, v1963, 0)
									n26 = 17

									continue
								end

								if n26 == 26 then
									break
								end
							end
						end)
						SetupHookDetection = function()
							for _, player in pairs(spilled.Players:GetPlayers()) do
								if player ~= spilled.LocalPlayer then
									player:GetAttributeChangedSignal("HookCount"):Connect(function()
										local Name = player.Name

										t64[Name] = player:GetAttribute("HookCount") or 0

										if _G.Neox.ESPConfig.HookCount then
											UpdateHookESP()
											UpdateHookUICounter()
										end
									end)
								end
							end
						end
						spilled.Players.PlayerAdded:Connect(function(player)
							player:GetAttributeChangedSignal("HookCount"):Connect(function()
								t64[player.Name] = player:GetAttribute("HookCount") or 0

								if _G.Neox.ESPConfig.HookCount then
									UpdateHookESP()
									UpdateHookUICounter()
								end
							end)
						end)
					end
				end

				task.spawn(function()
					task.wait(2)
					SetupHookDetection()
				end)

				do
					local u1974 = false

					task.spawn(function()
						while _G.Neox.ScriptAlive do
							task.wait(1)

							if _G.Neox.ESPConfig.HookCount then
								u1974 = true
								UpdateHookData()
								UpdatePlayerESP()
								UpdateHookUICounter()
							elseif u1974 then
								ClearHookESP()
								ClearHookUICounter()
								UpdatePlayerESP()
								u1974 = false
							end
						end
					end)
				end
			end

			v1627 = function(p328)
				_G.Neox.InfinityZoom.Enabled = p328

				if p328 then
					spilled.LocalPlayer.CameraMaxZoomDistance = math.huge
					spilled.LocalPlayer.CameraMinZoomDistance = 0
					spilled.v323:Notify({
						Title = "Infinity Zoom",
						Description = "Enabled - Unlimited zoom out",
						Duration = 2
					})
				else
					spilled.LocalPlayer.CameraMaxZoomDistance = 12
					spilled.LocalPlayer.CameraMinZoomDistance = 0.5
					spilled.v323:Notify({
						Title = "Infinity Zoom",
						Description = "Disabled",
						Duration = 2
					})
				end
			end
			v1628 = function(p329)
				_G.Neox.CameraFOV.Enabled = p329

				if not p329 then
					workspace.CurrentCamera.FieldOfView = 70
				end

				local Notify = spilled.v323.Notify
				local t67 = {
					Title = "Camera FOV",
					Description = p329 and "Enabled" or "Disabled"
				}

				t67.Duration = 2
				Notify(spilled.v323, t67)
			end
			v1629 = function(p330)
				_G.Neox.CameraFOV.Value = p330

				if _G.Neox.CameraFOV.Enabled then
					workspace.CurrentCamera.FieldOfView = p330
				end
			end
			spilled.LocalPlayer.CharacterAdded:Connect(function()
				task.wait(0.5)

				if _G.Neox.CameraFOV.Enabled then
					workspace.CurrentCamera.FieldOfView = _G.Neox.CameraFOV.Value
				end
			end)
			workspace.ChildAdded:Connect(function(child)
				if child.Name == "Map" then
					task.wait(0.5)

					if _G.Neox.CameraFOV.Enabled then
						workspace.CurrentCamera.FieldOfView = _G.Neox.CameraFOV.Value
					end
				end
			end)
			pcall(function()
				_G.Neox.InstantTPGate.GateClientModule = require(game:GetService("ReplicatedStorage").Modules.Items.GateClient)
			end)

			local function v1977(p331)
				for _, v in getgc(true) do
					if typeof(v) == "table" then
						if rawget(v, "gateDuration") and rawget(v, "gateRemote") then
							rawset(v, "gateDuration", p331)
						end
					end
				end
			end
			local function v1980()
				if not _G.Neox.InstantTPGate.GateClientModule then
					return
				end

				if not _G.Neox.InstantTPGate.oldGateNew then
					_G.Neox.InstantTPGate.oldGateNew = _G.Neox.InstantTPGate.GateClientModule.new
					_G.Neox.InstantTPGate.GateClientModule.new = function(...)
						local v1981 = _G.Neox.InstantTPGate.oldGateNew(...)

						if _G.Neox.InstantTPGate.Enabled then
							v1981.gateDuration = 0
						end

						return v1981
					end

					if not _G.Neox.InstantTPGate.oldGateCanUse then
						_G.Neox.InstantTPGate.oldGateCanUse = _G.Neox.InstantTPGate.GateClientModule.CanUse
						_G.Neox.InstantTPGate.GateClientModule.CanUse = function(p332)
							if not _G.Neox.InstantTPGate.Enabled then
								return _G.Neox.InstantTPGate.oldGateCanUse(p332)
							end

							if p332.isSilenced or p332.isBuffering then
								return false
							end

							return p332.currentCooldown <= os.clock() - p332.lastUse
						end
					end
				elseif not _G.Neox.InstantTPGate.oldGateCanUse then
					_G.Neox.InstantTPGate.oldGateCanUse = _G.Neox.InstantTPGate.GateClientModule.CanUse
					_G.Neox.InstantTPGate.GateClientModule.CanUse = function(p333)
						if not _G.Neox.InstantTPGate.Enabled then
							return _G.Neox.InstantTPGate.oldGateCanUse(p333)
						end

						if p333.isSilenced or p333.isBuffering then
							return false
						end

						return p333.currentCooldown <= os.clock() - p333.lastUse
					end

					return
				end
			end

			do
				do
					local function v1982()
						if not _G.Neox.InstantTPGate.GateClientModule then
							return
						end

						if _G.Neox.InstantTPGate.oldGateNew then
							_G.Neox.InstantTPGate.GateClientModule.new = _G.Neox.InstantTPGate.oldGateNew
							_G.Neox.InstantTPGate.oldGateNew = nil
						end

						if _G.Neox.InstantTPGate.oldGateCanUse then
							_G.Neox.InstantTPGate.GateClientModule.CanUse = _G.Neox.InstantTPGate.oldGateCanUse
							_G.Neox.InstantTPGate.oldGateCanUse = nil
						end
					end

					do
						v1620 = function(p334)
							_G.Neox.InstantTPGate.Enabled = p334

							if p334 then
								v1977(0)
								v1980()
								spilled.v323:Notify({
									Title = "Instant TP Gate",
									Description = "Enabled",
									Duration = 2
								})
							else
								v1977(1.5)
								v1982()
								spilled.v323:Notify({
									Title = "Instant TP Gate",
									Description = "Disabled",
									Duration = 2
								})
							end
						end
					end

					spilled.LocalPlayer.CharacterAdded:Connect(function()
						task.wait(0.5)

						if _G.Neox.InstantTPGate.Enabled then
							v1977(0)
							v1980()
						end
					end)
					workspace.ChildAdded:Connect(function(child)
						if child.Name == "Map" then
							task.wait(0.5)

							if _G.Neox.InstantTPGate.Enabled then
								v1977(0)
								v1980()
							end
						end
					end)
					ResetAllTransparency = function()
						local v1983, v1984, v1985 = pairs(workspace.CurrentCamera:GetChildren())
						local v1986 = v1985
						local v1987 = v1983
						local v1988 = v1984

						while true do
							local v1989, v1990 = v1987(v1988, v1986)

							if v1989 == nil then
								break
							end

							v1986 = v1989

							if v1990 ~= spilled.LocalPlayer.Character then
								for _, descendant in pairs(v1990:GetDescendants()) do
									if descendant:IsA("BasePart") or descendant:IsA("Decal") then
										pcall(function()
											descendant.LocalTransparencyModifier = 0
											descendant.Transparency = 0
										end)
									end
								end

								v1986 = v1989
							end
						end
					end
					SetWorldTransparency = function(p335)
						local v1993, v1994, v1995 = pairs(workspace.CurrentCamera:GetChildren())
						local v1996 = v1993
						local v1997 = v1994

						while true do
							local v1998, v1999 = v1996(v1997, v1995)

							if v1998 == nil then
								break
							end

							v1995 = v1998

							if v1999 ~= spilled.LocalPlayer.Character then
								for _, descendant in pairs(v1999:GetDescendants()) do
									if descendant:IsA("BasePart") or descendant:IsA("Decal") then
										pcall(function()
											descendant.LocalTransparencyModifier = p335
											descendant.Transparency = p335
										end)
									end
								end

								v1995 = v1998
							end
						end
					end
					SetCharacterTransparency = function(p336, p337)
						if not p336 then
							return
						end

						local v2002, v2003, v2004 = pairs(p336:GetChildren())

						while true do
							local v2005, v2006 = v2002(v2003, v2004)

							if v2005 == nil then
								break
							end

							v2004 = v2005

							if v2006.Name == "Hat" then
								for _, descendant in pairs(v2006:GetDescendants()) do
									if descendant:IsA("BasePart") or descendant:IsA("Decal") then
										pcall(function()
											descendant.LocalTransparencyModifier = p337
											descendant.Transparency = p337
										end)
									end
								end

								v2004 = v2005
							end

							if v2006:IsA("BasePart") and spilled.t50[v2006.Name] then
								pcall(function()
									v2006.LocalTransparencyModifier = p337
									v2006.Transparency = p337
								end)
							end

							if v2006:IsA("Tool") or v2006:IsA("Model") then
								local isBasePart = v2006:IsA("BasePart")
								local descendants = isBasePart

								if isBasePart then
									local t68 = {}

									descendants = t68
									t68[1] = v2006
								end

								descendants = descendants or v2006:GetDescendants()

								for _, descendant in pairs(descendants) do
									if descendant:IsA("BasePart") or descendant:IsA("Decal") then
										pcall(function()
											descendant.LocalTransparencyModifier = p337
											descendant.Transparency = p337
										end)
									end
								end
							end
						end
					end
					ResetCharacterTransparency = function(p338)
						if not spilled.LocalPlayer.Character then
							return
						end

						if p338 then
							local v2014, v2015, v2016 = pairs(spilled.LocalPlayer.Character:GetChildren())

							while true do
								local v2017, v2018 = v2014(v2015, v2016)

								if v2017 == nil then
									break
								end

								v2016 = v2017

								if v2018.Name == "Hat" then
									for _, descendant in pairs(v2018:GetDescendants()) do
										if descendant:IsA("BasePart") or descendant:IsA("Decal") then
											pcall(function()
												descendant.LocalTransparencyModifier = 1
												descendant.Transparency = 1
											end)
										end
									end

									v2016 = v2017
								end

								if v2018:IsA("BasePart") and spilled.t50[v2018.Name] then
									pcall(function()
										v2018.LocalTransparencyModifier = 1
										v2018.Transparency = 1
									end)
								end

								if v2018:IsA("Tool") or v2018:IsA("Model") then
									local isBasePart = v2018:IsA("BasePart")
									local descendants = isBasePart

									if isBasePart then
										local t69 = {}

										descendants = t69
										t69[1] = v2018
									end

									descendants = descendants or v2018:GetDescendants()

									for _, descendant in pairs(descendants) do
										if descendant:IsA("BasePart") or descendant:IsA("Decal") then
											pcall(function()
												descendant.LocalTransparencyModifier = 1
												descendant.Transparency = 1
											end)
										end
									end
								end
							end
						else
							SetCharacterTransparency(spilled.LocalPlayer.Character, 0)
						end
					end

					local function v2026()
						pcall(function()
							spilled.LocalPlayer.CameraMode = Enum.CameraMode.Classic

							if _G.Neox.InfinityZoom and _G.Neox.InfinityZoom.Enabled then
								spilled.LocalPlayer.CameraMinZoomDistance = 0
								spilled.LocalPlayer.CameraMaxZoomDistance = math.huge
							else
								spilled.LocalPlayer.CameraMinZoomDistance = 0.5
								spilled.LocalPlayer.CameraMaxZoomDistance = 128
							end
						end)
						ResetAllTransparency()

						if spilled.LocalPlayer.Character then
							ResetCharacterTransparency(false)
						end
					end

					do
						do
							v1630 = function(p339)
								if p339 and not (spilled.LocalPlayer.Team and spilled.LocalPlayer.Team.Name == "Killer") then
									spilled.v323:Notify({
										Title = "Access Denied",
										Description = "This feature is killer only!",
										Duration = 3
									})
									spilled.t49.Enabled = false
									spilled.v1105(ThirdPersonToggle, false)

									return
								end

								spilled.t49.Enabled = p339

								if not p339 then
									if _G.Neox.State.ThirdPersonConn then
										_G.Neox.State.ThirdPersonConn:Disconnect()
										_G.Neox.State.ThirdPersonConn = nil
									end

									v2026()
									spilled.v323:Notify({
										Title = "Third Person",
										Description = "Disabled",
										Duration = 2
									})

									return
								end

								spilled.LocalPlayer.CameraMode = Enum.CameraMode.Classic
								spilled.LocalPlayer.CameraMinZoomDistance = 7
								spilled.LocalPlayer.CameraMaxZoomDistance = 128
								SetWorldTransparency(1)

								if _G.Neox.State.ThirdPersonConn then
									_G.Neox.State.ThirdPersonConn:Disconnect()
									_G.Neox.State.ThirdPersonConn = nil
								end

								_G.Neox.State.ThirdPersonConn = spilled.RunService.RenderStepped:Connect(function()
									if not spilled.t49.Enabled then
										return
									end

									if spilled.LocalPlayer.Team and spilled.LocalPlayer.Team.Name == "Killer" then
										spilled.LocalPlayer.CameraMode = Enum.CameraMode.Classic
										spilled.LocalPlayer.CameraMinZoomDistance = 7
										spilled.LocalPlayer.CameraMaxZoomDistance = 128

										if spilled.LocalPlayer.Character then
											SetCharacterTransparency(spilled.LocalPlayer.Character, 0)
										end

										return
									end

									spilled.t49.Enabled = false

									if _G.Neox.State.ThirdPersonConn then
										_G.Neox.State.ThirdPersonConn:Disconnect()
										_G.Neox.State.ThirdPersonConn = nil
									end

									v2026()
									spilled.v1105(ThirdPersonToggle, false)
								end)
								spilled.v323:Notify({
									Title = "Third Person",
									Description = "Enabled - Killer only",
									Duration = 3
								})
							end
							spilled.LocalPlayer:GetPropertyChangedSignal("Team"):Connect(function()
								if (spilled.LocalPlayer.Team and spilled.LocalPlayer.Team.Name) ~= "Killer" then
									if spilled.t49.Enabled then
										v1630(false)
										spilled.v1105(ThirdPersonToggle, false)
									else
										v2026()
									end
								end
							end)
							spilled.LocalPlayer.CharacterAdded:Connect(function()
								task.wait(0.8)

								if spilled.t49.Enabled and spilled.LocalPlayer.Team and spilled.LocalPlayer.Team.Name == "Killer" then
									spilled.LocalPlayer.CameraMode = Enum.CameraMode.Classic
									spilled.LocalPlayer.CameraMinZoomDistance = 7
									spilled.LocalPlayer.CameraMaxZoomDistance = 128
								else
									v2026()
								end
							end)
						end
					end

					EnableUnlimitedVault = function()
						if _G.Neox.UnlimitedVaultEnabled then
							return
						end

						_G.Neox.UnlimitedVaultEnabled = true

						if _G.Neox.UnlimitedVaultConn then
							_G.Neox.UnlimitedVaultConn:Disconnect()
							_G.Neox.UnlimitedVaultConn = nil
						end

						for _, v in ipairs(spilled.CollectionService:GetTagged("Blocked")) do
							spilled.CollectionService:RemoveTag(v, "Blocked")
						end

						_G.Neox.UnlimitedVaultConn = spilled.CollectionService:GetInstanceAddedSignal("Blocked"):Connect(function(p340)
							spilled.CollectionService:RemoveTag(p340, "Blocked")
						end)
						spilled.v323:Notify({
							Title = "Unlimited Vault",
							Description = "Enabled",
							Duration = 3
						})
					end
					DisableUnlimitedVault = function()
						_G.Neox.UnlimitedVaultEnabled = false

						if _G.Neox.UnlimitedVaultConn then
							_G.Neox.UnlimitedVaultConn:Disconnect()
							_G.Neox.UnlimitedVaultConn = nil
						end

						spilled.v323:Notify({
							Title = "Unlimited Vault",
							Description = "Disabled",
							Duration = 2
						})
					end
					v1621 = function(p341)
						if p341 then
							EnableUnlimitedVault()
						else
							DisableUnlimitedVault()
						end
					end
					spilled.LocalPlayer.CharacterAdded:Connect(function()
						task.wait(1)

						if _G.Neox.UnlimitedVaultEnabled then
							for _, v in ipairs(spilled.CollectionService:GetTagged("Blocked")) do
								spilled.CollectionService:RemoveTag(v, "Blocked")
							end
						end
					end)
					task.spawn(function()
						if not game:IsLoaded() then
							game.Loaded:Wait()
						end

						local v2031
						local n27 = 0

						while not v2031 and n27 < 10 do
							n27 += 1

							local ok, result = pcall(function()
								local Modules = spilled.ReplicatedStorage:WaitForChild("Modules", 5)

								if not Modules then
									return nil
								end

								local Survivors = Modules:WaitForChild("Survivors", 5)

								if not Survivors then
									return nil
								end

								local SurvivorAnimationsController = Survivors:WaitForChild("SurvivorAnimationsController", 5)

								if SurvivorAnimationsController then
									return require(SurvivorAnimationsController)
								end

								return nil
							end)

							if ok and result then
								v2031 = result
							else
								task.wait(1)
							end
						end

						if not v2031 then
							return
						end

						local _isFacingStraightEnough = v2031._isFacingStraightEnough

						v2031._isFacingStraightEnough = function(p342, p343, p344, p345)
							if not _G.Neox.Config.Surv_PerfectVault then
								return _isFacingStraightEnough(p342, p343, p344, p345)
							end

							p342.characterspeed = 20

							return true, 0
						end

						local _onVaultAnimation = v2031._onVaultAnimation

						v2031._onVaultAnimation = function(p346, p347, p348)
							if _G.Neox.Config.Surv_PerfectVault then
								return _onVaultAnimation(p346, p347, true)
							end

							return _onVaultAnimation(p346, p347, p348)
						end
					end)

					do
						local function v2040(p349)
							if not p349 then
								return
							end

							p349:SetAttribute("Flowstate", true)

							if _G.Neox.FlowstateNoCD.Connection then
								_G.Neox.FlowstateNoCD.Connection:Disconnect()
								_G.Neox.FlowstateNoCD.Connection = nil
							end

							_G.Neox.FlowstateNoCD.Connection = p349:GetAttributeChangedSignal("Flowstate"):Connect(function()
								if not _G.Neox.FlowstateNoCD.Enabled then
									return
								end

								if p349:GetAttribute("Flowstate") == false then
									task.wait(0.05)
									p349:SetAttribute("Flowstate", true)
								end
							end)
						end

						do
							v1622 = function(p350)
								_G.Neox.FlowstateNoCD.Enabled = p350

								if _G.Neox.FlowstateNoCD.Connection then
									_G.Neox.FlowstateNoCD.Connection:Disconnect()
									_G.Neox.FlowstateNoCD.Connection = nil
								end

								if _G.Neox.FlowstateNoCD.CharAddedConn then
									_G.Neox.FlowstateNoCD.CharAddedConn:Disconnect()
									_G.Neox.FlowstateNoCD.CharAddedConn = nil
								end

								if not p350 then
									local Character = spilled.LocalPlayer.Character

									if Character then
										Character:SetAttribute("Flowstate", false)
									end

									spilled.v323:Notify({
										Title = "Flowstate No CD",
										Description = "Disabled",
										Duration = 2
									})

									return
								end

								v2040(spilled.LocalPlayer.Character)
								_G.Neox.FlowstateNoCD.CharAddedConn = spilled.LocalPlayer.CharacterAdded:Connect(function(character)
									if not _G.Neox.FlowstateNoCD.Enabled then
										return
									end

									task.wait(1)
									v2040(character)
								end)
								spilled.v323:Notify({
									Title = "Flowstate No CD",
									Description = "Enabled",
									Duration = 2
								})
							end
						end
					end

					v1623 = function(p351)
						_G.Neox.NoFall.Enabled = p351

						local Notify = spilled.v323.Notify
						local t70 = {
							Title = "No Fall Damage",
							Description = p351 and "Enabled" or "Disabled"
						}

						t70.Duration = 2
						Notify(spilled.v323, t70)
					end

					do
						local function v2044()
							local t71 = {}
							local Map = workspace:FindFirstChild("Map")

							if not Map then
								return t71
							end

							for _, descendant in pairs(Map:GetDescendants()) do
								if descendant.Name == "Gate" then
									table.insert(t71, descendant)
								end
							end

							return t71
						end

						v1624 = function(p352)
							_G.Neox.BypassGate.Enabled = p352

							local v2049 = v2044()

							for _, v in pairs(v2049) do
								local LeftGate = v:FindFirstChild("LeftGate")
								local RightGate = v:FindFirstChild("RightGate")
								local LeftGateEnd = v:FindFirstChild("LeftGate-end") or v:FindFirstChild("LeftGate-end2")
								local RightGateEnd = v:FindFirstChild("RightGate-end") or v:FindFirstChild("RightGate-end2")
								local Box = v:FindFirstChild("Box")

								if p352 then
									if LeftGate then
										LeftGate.Transparency = 1
										LeftGate.CanCollide = false
									end

									if RightGate then
										RightGate.Transparency = 1
										RightGate.CanCollide = false
									end

									if LeftGateEnd then
										LeftGateEnd.Transparency = 0
									end

									if RightGateEnd then
										RightGateEnd.Transparency = 0
									end

									if Box then
										Box.CanCollide = false
									end
								else
									if LeftGate then
										LeftGate.Transparency = 0
										LeftGate.CanCollide = true
									end

									if RightGate then
										RightGate.Transparency = 0
										RightGate.CanCollide = true
									end

									if LeftGateEnd then
										LeftGateEnd.Transparency = 1
									end

									if RightGateEnd then
										RightGateEnd.Transparency = 1
									end

									if Box then
										Box.CanCollide = true
									end
								end
							end

							local Notify = spilled.v323.Notify
							local t72 = {
								Title = "Bypass Gate"
							}
							local description = p352 and "Enabled"

							t72.Description = description or "Disabled"
							t72.Duration = 2
							Notify(spilled.v323, t72)
						end
					end
				end
			end

			workspace.ChildAdded:Connect(function(child)
				if child.Name == "Map" then
					task.wait(1)

					if _G.Neox.BypassGate.Enabled then
						v1624(true)
					end
				end
			end)

			local connection

			local function v2061()
				if connection then
					return
				end

				local Character = spilled.LocalPlayer.Character

				if not Character then
					return
				end

				local Humanoid = Character:FindFirstChildOfClass("Humanoid")

				if not Humanoid then
					return
				end

				local Animator = Humanoid:FindFirstChildOfClass("Animator")

				if not Animator then
					return
				end

				connection = Animator.AnimationPlayed:Connect(function(p353)
					if p353.Animation then
						if p353.Animation.AnimationId:find("95836365038528") then
							p353:Stop(0)
						end
					end
				end)
			end
			local function v2065()
				if connection then
					pcall(function()
						connection:Disconnect()
					end)
					connection = nil
				end
			end

			do
				do
					task.spawn(function()
						while _G.Neox.ScriptAlive do
							task.wait(3)

							if not _G.Neox.ScriptAlive then
								break
							end

							if _G.Neox.SelfHeal.Enabled and spilled.LocalPlayer.Team and spilled.LocalPlayer.Team.Name ~= "Killer" then
								local Character = spilled.LocalPlayer.Character

								if Character then
									local CheckInterractable = Character:FindFirstChild("CheckInterractable")
									local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
									local Humanoid = Character:FindFirstChildOfClass("Humanoid")
									local v2070 = false

									if CheckInterractable then
										if CheckInterractable:GetAttribute("isVaulting") or CheckInterractable:GetAttribute("isRepairing") or CheckInterractable:GetAttribute("isUnhooking") or CheckInterractable:GetAttribute("isHealing") then
											v2070 = true

											if not v2070 and HumanoidRootPart and Humanoid and Humanoid.Health < Humanoid.MaxHealth then
												pcall(function()
													local Remotes = spilled.ReplicatedStorage:FindFirstChild("Remotes")

													if Remotes and Remotes:FindFirstChild("Healing") then
														Remotes.Healing.HealEvent:FireServer(HumanoidRootPart, true)
													end
												end)
											end

											continue
										elseif CheckInterractable:GetAttribute("isSliding") then
											v2070 = true
										end
									end

									if not v2070 and HumanoidRootPart and Humanoid and Humanoid.Health < Humanoid.MaxHealth then
										pcall(function()
											local Remotes = spilled.ReplicatedStorage:FindFirstChild("Remotes")

											if Remotes and Remotes:FindFirstChild("Healing") then
												Remotes.Healing.HealEvent:FireServer(HumanoidRootPart, true)
											end
										end)
									end
								end
							end
						end
					end)
					spilled.LocalPlayer.CharacterRemoving:Connect(function()
						v2065()
					end)
					spilled.LocalPlayer.CharacterAdded:Connect(function()
						task.wait(5)

						if _G.Neox.SelfHeal.Enabled then
							v2061()
						end
					end)

					local function v2073(p354)
						_G.Neox.SelfHeal.Enabled = p354

						if p354 then
							if spilled.LocalPlayer.Team and spilled.LocalPlayer.Team.Name == "Killer" then
								spilled.v323:Notify({
									Title = "Self Heal",
									Description = "You must be a Survivor!",
									Duration = 3
								})
								_G.Neox.SelfHeal.Enabled = false

								if SelfHealToggle then
									spilled.v1105(SelfHealToggle, false)
								end

								return
							end

							v2061()
							spilled.v323:Notify({
								Title = "Self Heal",
								Description = "Enabled (no animation)",
								Duration = 2
							})
						else
							v2065()
							spilled.v323:Notify({
								Title = "Self Heal",
								Description = "Disabled",
								Duration = 2
							})
						end
					end
				end
			end

			v1553 = function()
				local function v2074()
					while true do
						task.wait()

						if not spilled.LocalPlayer.Character then
							continue
						end

						if not spilled.LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
							continue
						end

						if spilled.LocalPlayer.Character:FindFirstChild("Right Leg") then
							break
						end
					end

					task.wait(0.1)

					local Character = spilled.LocalPlayer.Character

					pcall(function()
						Character.Head.Transparency = 1

						local face = Character.Head:FindFirstChild("face")

						if face then
							face:Destroy()
						end

						Character["Right Leg"].Transparency = 1

						local MeshPart = Instance.new("MeshPart")

						MeshPart.Name = "KorlessHead"
						MeshPart.Size = Vector3.new(0.85, 0.85, 0.85)
						MeshPart.CanCollide = false
						MeshPart.MeshId = "rbxassetid://902942096"
						MeshPart.TextureID = "rbxassetid://902843398"
						MeshPart.CFrame = Character["Right Leg"].CFrame * CFrame.new(0, 0.7, 0)
						MeshPart.Parent = Character

						local WeldConstraint = Instance.new("WeldConstraint")

						WeldConstraint.Part0 = Character["Right Leg"]
						WeldConstraint.Part1 = MeshPart
						WeldConstraint.Parent = MeshPart
					end)
				end

				v2074()

				if _G.Neox.KorlessMorph.Connection then
					_G.Neox.KorlessMorph.Connection:Disconnect()
				end

				_G.Neox.KorlessMorph.Connection = spilled.LocalPlayer.CharacterAdded:Connect(function()
					task.wait(1)
					v2074()
				end)
			end

			local function v2079()
				local HumanoidRootPart = spilled.LocalPlayer.Character and spilled.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

				if not HumanoidRootPart then
					return
				end

				local v2081

				for _, descendant in ipairs(workspace:GetDescendants()) do
					if string.lower(descendant.Name) == "fininshline" and descendant:IsA("BasePart") then
						v2081 = descendant

						break
					end
				end

				if not v2081 then
					spilled.v323:Notify({
						Title = "Instant Escape",
						Description = "Finish line not found!",
						Duration = 2
					})

					return
				end

				HumanoidRootPart.CFrame = v2081.CFrame + Vector3.new(0, 5, 0)
				spilled.v323:Notify({
					Title = "Instant Escape",
					Description = "Done!",
					Duration = 2
				})
			end

			SetupNextKillerIndicator = function()
				if _G.Neox.NextKiller.IndicatorGui then
					_G.Neox.NextKiller.IndicatorGui:Destroy()
				end

				_G.Neox.NextKiller.IndicatorGui = Instance.new("ScreenGui")
				_G.Neox.NextKiller.IndicatorGui.Name = "NextKillerIndicator"
				_G.Neox.NextKiller.IndicatorGui.ResetOnSpawn = false
				_G.Neox.NextKiller.IndicatorGui.Parent = spilled.LocalPlayer:WaitForChild("PlayerGui")
			end
			StartNextKiller = function()
				if _G.Neox.NextKiller.IndicatorGui then
					return
				end

				SetupNextKillerIndicator()
				task.spawn(function()
					while _G.Neox.NextKiller.Enabled and _G.Neox.NextKiller.IndicatorGui do
						local NextKillerDisplay = _G.Neox.NextKiller.IndicatorGui:FindFirstChild("NextKillerDisplay")
						local v2085 = NextKillerDisplay

						if not NextKillerDisplay then
							local TextLabel = Instance.new("TextLabel")

							v2085 = TextLabel
							TextLabel.Name = "NextKillerDisplay"
							TextLabel.Size = UDim2.new(0, 150, 0, 22)
							TextLabel.Position = UDim2.new(0.5, 0, 0, 10)
							TextLabel.AnchorPoint = Vector2.new(0.5, 0)
							TextLabel.BackgroundTransparency = 0.15
							TextLabel.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
							TextLabel.TextColor3 = Color3.fromRGB(240, 238, 255)
							TextLabel.Font = Enum.Font.GothamMedium
							TextLabel.TextSize = 11
							TextLabel.RichText = true
							TextLabel.Parent = _G.Neox.NextKiller.IndicatorGui

							local UICorner = Instance.new("UICorner")

							UICorner.CornerRadius = UDim.new(0, 6)
							UICorner.Parent = TextLabel

							local UIStroke2 = Instance.new("UIStroke")

							UIStroke2.Thickness = 1
							UIStroke2.Color = Color3.fromRGB(124, 58, 237)
							UIStroke2.Transparency = 0.3
							UIStroke2.Parent = TextLabel
						end

						local players = spilled.Players:GetPlayers()

						table.sort(players, function(p355, p356)
							local attribute = p355:GetAttribute("AllowKiller") or false

							if attribute ~= (p356:GetAttribute("AllowKiller") or false) then
								return attribute
							end

							local attribute2 = p355:GetAttribute("KillerChance") or 0

							return (p356:GetAttribute("KillerChance") or 0) < attribute2
						end)

						local v2092 = players[1]

						if v2092 then
							v2085.Text = "Next Killer: " .. (v2092 == spilled.LocalPlayer and "<font color='#ff5555'>YOU</font>" or v2092.Name)
						else
							v2085.Text = "Next Killer: <font color='#888888'>Waiting...</font>"
						end

						task.wait(1.5)
					end
				end)
			end
			StopNextKiller = function()
				if _G.Neox.NextKiller.IndicatorGui then
					_G.Neox.NextKiller.IndicatorGui:Destroy()
					_G.Neox.NextKiller.IndicatorGui = nil
				end
			end
			v1554 = function(p357)
				_G.Neox.NextKiller.Enabled = p357

				if p357 then
					StartNextKiller()
					spilled.v323:Notify({
						Title = "Next Killer Display",
						Description = "Enabled - Showing the next killer prediction",
						Duration = 3
					})
				else
					StopNextKiller()
					spilled.v323:Notify({
						Title = "Next Killer Display",
						Description = "Disabled",
						Duration = 2
					})
				end
			end

			do
				local function v2093()
					local MapPredictUI = spilled.CoreGui:FindFirstChild("MapPredictUI")

					if MapPredictUI then
						MapPredictUI:Destroy()
					end
				end
				local function createScreenGui()
					local MapPredictUI = spilled.CoreGui:FindFirstChild("MapPredictUI")

					if MapPredictUI then
						return MapPredictUI
					end

					local ScreenGui = Instance.new("ScreenGui")

					ScreenGui.Name = "MapPredictUI"
					ScreenGui.ResetOnSpawn = false
					ScreenGui.IgnoreGuiInset = true
					ScreenGui.Parent = spilled.CoreGui

					local TextLabel = Instance.new("TextLabel")

					TextLabel.Name = "NextMapDisplay"
					TextLabel.Size = UDim2.new(0, 220, 0, 22)
					TextLabel.Position = UDim2.new(0.5, 0, 0, 36)
					TextLabel.AnchorPoint = Vector2.new(0.5, 0)
					TextLabel.BackgroundTransparency = 0.15
					TextLabel.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
					TextLabel.TextColor3 = Color3.fromRGB(240, 238, 255)
					TextLabel.Font = Enum.Font.GothamMedium
					TextLabel.TextSize = 11
					TextLabel.RichText = true
					TextLabel.Text = "Next Map: <font color='#888888'>Waiting...</font>"
					TextLabel.Parent = ScreenGui

					local UICorner = Instance.new("UICorner")

					UICorner.CornerRadius = UDim.new(0, 6)
					UICorner.Parent = TextLabel

					local UIStroke2 = Instance.new("UIStroke")

					UIStroke2.Thickness = 1
					UIStroke2.Color = Color3.fromRGB(124, 58, 237)
					UIStroke2.Transparency = 0.3
					UIStroke2.Parent = TextLabel

					return ScreenGui
				end
				local function v2101()
					local Map = workspace:FindFirstChild("Map")

					if not Map then
						return nil
					end

					if Map:FindFirstChild("random shakes") or Map:FindFirstChild("SCP-173 Room") or Map:FindFirstChild("SCP-205 Room") then
						return "Site 68"
					end

					if Map:FindFirstChild("HooksMeat") then
						return "BLOODBATH! Club"
					end

					if Map:FindFirstChild("Gate") then
						if Map.Gate:FindFirstChild("vfx") then
							return "Firelink Shrine"
						end
					end

					if Map:FindFirstChild("Bldg_Addon_RooftopUnit_A") or Map:FindFirstChild("Rooftop") then
						return "Mercy Hospital Rooftop"
					end

					if Map:FindFirstChild("White Armored Car") then
						return "Mount Massive Asylum"
					end

					if Map:FindFirstChild("Dumbster") then
						return "The Bay Harbor"
					end

					if Map:FindFirstChild("water pump") then
						return "Valdelobos Village"
					end

					if Map:FindFirstChild("LargeBoulder01") then
						return "Woodview Cabin"
					end

					return nil
				end

				v1555 = function(p358)
					_G.Neox.MapPredict.Enabled = p358

					if p358 then
						task.spawn(function()
							local v2103
							local v2104 = false

							while _G.Neox.MapPredict.Enabled do
								local v2105 = createScreenGui()
								local NextMapDisplay = v2105:FindFirstChild("NextMapDisplay")
								local enabled = false

								pcall(function()
									enabled = spilled.LocalPlayer.Team and spilled.LocalPlayer.Team.Name == "Spectator"
								end)
								v2105.Enabled = enabled

								if enabled and NextMapDisplay then
									local v2108 = workspace:FindFirstChild("Map") ~= nil
									local nextMap = v2101()

									if v2104 and not v2108 then
										NextMapDisplay.Text = "Next Map: " .. (v2103 or "Unknown")
									elseif v2108 and nextMap then
										v2103 = nextMap
										NextMapDisplay.Text = "Next Map: " .. nextMap
									elseif v2108 and not nextMap then
										NextMapDisplay.Text = "Next Map: Unknown"
									else
										NextMapDisplay.Text = "Next Map: <font color='#888888'>Waiting...</font>"
									end

									v2104 = v2108
								end

								task.wait(0.5)
							end

							v2093()
						end)
						spilled.v323:Notify({
							Title = "Next Map Prediction",
							Description = "Enabled - Showing the next map prediction",
							Duration = 3
						})
					else
						v2093()
						spilled.v323:Notify({
							Title = "Next Map Prediction",
							Description = "Disabled",
							Duration = 2
						})
					end
				end
			end
		end

		local function v2110(p359)
			return tostring(p359 or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
		end
		local function v2111(p360)
			local match, v2113 = tostring(p360 or ""):match("^(.+)%s+(%d+)$")

			if not match then
				return nil
			end

			local v2114 = match:gsub("^%s+", ""):gsub("%s+$", "")

			if v2114 == "" then
				return nil
			end

			if ({
				head = true,
				torso = true,
				humanoid = true,
				humanoidrootpart = true,
				["left arm"] = true,
				["right arm"] = true,
				["left leg"] = true,
				["right leg"] = true
			})[v2114:lower()] then
				return nil
			end

			return v2114, v2113
		end
		local function v2115()
			for _, player in ipairs(spilled.Players:GetPlayers()) do
				local Name = player.Team and player.Team.Name

				if Name then
					if Name:lower():find("killer") then
						return player
					end
				end
			end

			return nil
		end

		do
			local function v2119(p361)
				if not p361 then
					return {}
				end

				local Character = p361.Character or workspace:FindFirstChild(p361.Name) or workspace:FindFirstChild(p361.DisplayName)

				if not Character then
					return {}
				end

				local t73 = {}
				local t74 = {}

				for _, child in ipairs(Character:GetChildren()) do
					local v2125, v2126 = v2111(child.Name)

					if v2125 and not t74[v2125] then
						t74[v2125] = true
						table.insert(t73, {
							Name = v2125,
							Level = v2126
						})
					end
				end

				table.sort(t73, function(p362, p363)
					return tostring(p362.Name) < tostring(p363.Name)
				end)

				return t73
			end
			local function v2127()
				local v2128 = v2115()
				local DisplayName = v2128

				if v2128 then
					DisplayName = v2128.DisplayName or v2128.Name
				end

				DisplayName = DisplayName or "Unknown"

				local v2130 = v2119(v2128)
				local v2131 = v2130

				if #v2130 == 0 then
					for _, player in ipairs(spilled.Players:GetPlayers()) do
						local v2134 = v2119(player)

						if #v2134 > 0 then
							DisplayName = player.DisplayName or player.Name
							v2131 = v2134

							break
						end
					end
				end

				local t75 = { "Killer Perks [<font color=\"rgb(255,80,80)\">" .. v2110(DisplayName) .. "</font>]" }

				if #v2131 == 0 then
					table.insert(t75, "<font color=\"rgb(200,200,200)\">- Waiting for perk data...</font>")
				else
					for i = 1, math.min(#v2131, 4) do
						local v2137 = v2131[i]

						table.insert(t75, "<font color=\"rgb(200,200,200)\">- " .. v2110(v2137.Name .. (v2137.Level and " lvl " .. tostring(v2137.Level) or "")) .. "</font>")
					end
				end

				return table.concat(t75, "\n"), #v2131
			end
			local function v2138()
				if _G.Neox.KillerPerks.Gui then
					pcall(function()
						_G.Neox.KillerPerks.Gui:Destroy()
					end)
					_G.Neox.KillerPerks.Gui = nil
				end

				if not _G.Neox.KillerPerks.Enabled then
					return
				end

				local ScreenGui = Instance.new("ScreenGui")

				ScreenGui.Name = "NEX_KillerPerksGui"
				ScreenGui.ResetOnSpawn = false
				ScreenGui.IgnoreGuiInset = true
				ScreenGui.Parent = spilled.CoreGui

				local Frame2 = Instance.new("Frame")

				Frame2.Name = "Holder"
				Frame2.Size = UDim2.new(0, 180, 0, 85)
				Frame2.Position = UDim2.new(0.08, 0, 0.22, 0)
				Frame2.BackgroundTransparency = 1
				Frame2.Active = true
				Frame2.Parent = ScreenGui

				local Frame3 = Instance.new("Frame")

				Frame3.Name = "Panel"
				Frame3.Size = UDim2.new(1, 0, 1, 0)
				Frame3.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
				Frame3.BackgroundTransparency = 0.15
				Frame3.BorderSizePixel = 0
				Frame3.Parent = Frame2
				Instance.new("UICorner", Frame3).CornerRadius = UDim.new(0, 6)

				local UIStroke2 = Instance.new("UIStroke")

				UIStroke2.Color = Color3.fromRGB(124, 58, 237)
				UIStroke2.Thickness = 1
				UIStroke2.Transparency = 0.3
				UIStroke2.Parent = Frame3

				local Frame4 = Instance.new("Frame")

				Frame4.Size = UDim2.new(1, 0, 0, 24)
				Frame4.BackgroundColor3 = Color3.fromRGB(15, 15, 26)
				Frame4.BorderSizePixel = 0
				Frame4.Parent = Frame3
				Instance.new("UICorner", Frame4).CornerRadius = UDim.new(0, 6)

				local TextLabel = Instance.new("TextLabel")

				TextLabel.Size = UDim2.new(1, -60, 1, 0)
				TextLabel.Position = UDim2.new(0, 8, 0, 0)
				TextLabel.BackgroundTransparency = 1
				TextLabel.Font = Enum.Font.GothamSemibold
				TextLabel.Text = "Killer Loadout"
				TextLabel.TextColor3 = Color3.fromRGB(240, 238, 255)
				TextLabel.TextSize = 11
				TextLabel.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel.Parent = Frame4

				local function createTextButton(p364, p365, p366)
					local TextButton = Instance.new("TextButton")

					TextButton.Size = UDim2.new(0, 26, 0, 16)
					TextButton.Position = UDim2.new(1, p365, 0, 4)
					TextButton.BackgroundColor3 = p366 or Color3.fromRGB(25, 25, 30)
					TextButton.BorderSizePixel = 0
					TextButton.Font = Enum.Font.GothamMedium
					TextButton.Text = p364
					TextButton.TextColor3 = Color3.fromRGB(200, 200, 210)
					TextButton.TextSize = 9
					TextButton.Parent = Frame4
					Instance.new("UICorner", TextButton).CornerRadius = UDim.new(0, 4)

					return TextButton
				end

				local Minimize = createTextButton("Minimize", -54, Color3.fromRGB(30, 30, 40))
				local Close = createTextButton("Close", -28, Color3.fromRGB(40, 25, 25))
				local TextLabel2 = Instance.new("TextLabel")

				TextLabel2.Name = "KillerPerksText"
				TextLabel2.Size = UDim2.new(1, -14, 1, -32)
				TextLabel2.Position = UDim2.new(0, 8, 0, 28)
				TextLabel2.BackgroundTransparency = 1
				TextLabel2.Font = Enum.Font.GothamMedium
				TextLabel2.RichText = true
				TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel2.TextYAlignment = Enum.TextYAlignment.Top
				TextLabel2.TextColor3 = Color3.fromRGB(240, 238, 255)
				TextLabel2.TextSize = 11
				TextLabel2.TextWrapped = false
				TextLabel2.Parent = Frame3
				Minimize.MouseButton1Click:Connect(function()
					local KillerPerks = _G.Neox.KillerPerks
					local minimized

					if _G.Neox.KillerPerks.Minimized then
						minimized = false
					else
						minimized = true
					end

					KillerPerks.Minimized = minimized

					local visible

					if _G.Neox.KillerPerks.Minimized then
						visible = false
					else
						visible = true
					end

					TextLabel2.Visible = visible
					Minimize.Text = _G.Neox.KillerPerks.Minimized and "Show" or "Minimize"
					Frame2.Size = _G.Neox.KillerPerks.Minimized and UDim2.new(0, 180, 0, 24) or UDim2.new(0, 180, 0, 85)
				end)
				Close.MouseButton1Click:Connect(function()
					_G.Neox.KillerPerks.Enabled = false

					if _G.Neox.KillerPerks.Gui then
						pcall(function()
							_G.Neox.KillerPerks.Gui:Destroy()
						end)
						_G.Neox.KillerPerks.Gui = nil
					end

					if KillerPerksToggle then
						spilled.v1105(KillerPerksToggle, false)
					end
				end)

				local u2153 = false
				local Position
				local Position2

				Frame2.InputBegan:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						u2153 = true
						Position = input.Position
						Position2 = Frame2.Position
						input.Changed:Connect(function()
							if input.UserInputState == Enum.UserInputState.End then
								u2153 = false
							end
						end)
					end
				end)
				spilled.UserInputService.InputChanged:Connect(function(input)
					if not u2153 or not Position or not Position2 then
						return
					end

					if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
						return
					end

					local v2156 = input.Position - Position

					Frame2.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v2156.X, Position2.Y.Scale, Position2.Y.Offset + v2156.Y)
				end)
				ScreenGui.Parent = spilled.CoreGui
				_G.Neox.KillerPerks.Gui = ScreenGui
				task.spawn(function()
					while _G.Neox.KillerPerks.Enabled and _G.Neox.KillerPerks.Gui do
						if not _G.Neox.KillerPerks.Minimized then
							local v2157, v2158 = v2127()

							TextLabel2.Text = v2157
							Frame2.Size = UDim2.new(0, 180, 0, math.max(65, 28 + math.max(2, math.min(v2158 + 1, 5)) * 15))
						end

						task.wait(1)
					end
				end)
			end

			do
				do
					v1556 = function(p367)
						_G.Neox.KillerPerks.Enabled = p367

						if p367 then
							v2138()
							spilled.v323:Notify({
								Title = "Killer Perks Display",
								Description = "Enabled - Showing the killer's perks",
								Duration = 3
							})
						else
							if _G.Neox.KillerPerks.Gui then
								pcall(function()
									_G.Neox.KillerPerks.Gui:Destroy()
								end)
								_G.Neox.KillerPerks.Gui = nil
							end

							spilled.v323:Notify({
								Title = "Killer Perks Display",
								Description = "Disabled",
								Duration = 2
							})
						end
					end
				end
			end

			PlayHitSound = function()
				if not _G.Neox.Stun.HitSoundEnabled then
					return
				end

				local now = tick()

				if now - _G.Neox.Stun.HitSoundLastTime < _G.Neox.Stun.HitSoundCooldown then
					return
				end

				_G.Neox.Stun.HitSoundLastTime = now
				pcall(function()
					local Sound = Instance.new("Sound")

					Sound.SoundId = _G.Neox.Stun.HitSoundId
					Sound.Volume = _G.Neox.Stun.HitSoundVolume
					Sound.PlayOnRemove = true
					Sound.Parent = workspace.CurrentCamera or workspace
					Sound:Play()
					task.delay(Sound.TimeLength + 0.1, function()
						if Sound and Sound.Parent then
							Sound:Destroy()
						end
					end)
				end)
			end

			local function v2161(p368)
				local HumanoidRootPart = p368:FindFirstChild("HumanoidRootPart")

				if not HumanoidRootPart then
					return nil
				end

				local StunRingUI = HumanoidRootPart:FindFirstChild("StunRingUI")

				if StunRingUI then
					StunRingUI:Destroy()
				end

				local BillboardGui = Instance.new("BillboardGui")

				BillboardGui.Name = "StunRingUI"
				BillboardGui.Adornee = HumanoidRootPart
				BillboardGui.AlwaysOnTop = true
				BillboardGui.Size = UDim2.new(0, 40, 0, 40)
				BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 4.5, 0)
				BillboardGui.ResetOnSpawn = false
				BillboardGui.LightInfluence = 0
				BillboardGui.Parent = HumanoidRootPart

				local ImageLabel = Instance.new("ImageLabel", BillboardGui)

				ImageLabel.Size = UDim2.new(1, 0, 1, 0)
				ImageLabel.Position = UDim2.new(0, 0, 0, 0)
				ImageLabel.BackgroundTransparency = 1
				ImageLabel.Image = "rbxassetid://129594563448607"
				ImageLabel.ScaleType = Enum.ScaleType.Fit
				BillboardGui.Enabled = false

				local function v2166()
					local n28 = 0

					while BillboardGui and BillboardGui.Parent do
						if BillboardGui.Enabled then
							local rotation = (n28 + 6) % 360

							n28 = rotation
							ImageLabel.Rotation = rotation

							local v2169 = math.clamp(math.floor(600 / (workspace.CurrentCamera.CFrame.Position - HumanoidRootPart.Position).Magnitude), 22, 44)

							BillboardGui.Size = UDim2.new(0, v2169, 0, v2169)
						end

						task.wait(0.1)
					end
				end

				return BillboardGui, task.spawn(v2166)
			end
			local function v2170(p369)
				if not p369 or _G.Neox.Stun.Data[p369] then
					return
				end

				local v2171, v2172 = v2161(p369)

				if not v2171 then
					return
				end

				local t76 = {
					stunRing = v2171,
					stunSpinThread = v2172,
					_stunTimer = nil,
					extraConns = {}
				}

				_G.Neox.Stun.Data[p369] = t76

				local function v2174(p370)
					if not t76.stunRing then
						return
					end

					t76.stunRing.Enabled = true

					if t76._stunTimer then
						task.cancel(t76._stunTimer)
					end

					t76._stunTimer = task.delay(p370, function()
						if t76.stunRing then
							t76.stunRing.Enabled = false
						end
					end)
				end

				local connection = p369:GetAttributeChangedSignal("IsStunned"):Connect(function()
					if p369:GetAttribute("IsStunned") == true then
						v2174(2.2)
					end
				end)
				local connection2 = p369:GetAttributeChangedSignal("Immobile"):Connect(function()
					if p369:GetAttribute("Immobile") == true then
						v2174(2.2)
					end
				end)

				table.insert(t76.extraConns, connection)
				table.insert(t76.extraConns, connection2)
			end
			local function v2177(p371)
				local v2178 = _G.Neox.Stun.Data[p371]

				if v2178 then
					if v2178._stunTimer then
						task.cancel(v2178._stunTimer)
					end

					if v2178.stunSpinThread then
						task.cancel(v2178.stunSpinThread)
					end

					if v2178.stunRing then
						v2178.stunRing:Destroy()
					end

					if v2178.extraConns then
						for _, extraConn in ipairs(v2178.extraConns) do
							pcall(function()
								extraConn:Disconnect()
							end)
						end
					end

					_G.Neox.Stun.Data[p371] = nil
				end
			end
			local function v2181()
				if not _G.Neox.Stun.Enabled then
					return
				end

				for _, player in ipairs(spilled.Players:GetPlayers()) do
					if IsKiller(player) and player.Character then
						v2170(player.Character)
					end
				end
			end

			spilled.Players.PlayerAdded:Connect(function(player)
				if not _G.Neox.Stun.Enabled then
					return
				end

				player.CharacterAdded:Connect(function(character)
					task.wait(0.5)

					if _G.Neox.Stun.Enabled and IsKiller(player) then
						v2170(character)
					end
				end)
				task.wait(0.5)

				if _G.Neox.Stun.Enabled and IsKiller(player) and player.Character then
					v2170(player.Character)
				end
			end)
			spilled.Players.PlayerAdded:Connect(function(player)
				player:GetPropertyChangedSignal("Team"):Connect(function()
					if not _G.Neox.Stun.Enabled then
						return
					end

					task.wait(0.5)

					if IsKiller(player) and player.Character then
						v2177(player.Character)
						task.wait(0.1)
						v2170(player.Character)
					end
				end)
			end)
			spilled.Players.PlayerAdded:Connect(function()
				task.wait(0.5)

				if _G.Neox.Stun.Enabled then
					v2181()
				end
			end)
			spilled.LocalPlayer.CharacterAdded:Connect(function()
				task.wait(1.5)

				if _G.Neox.Stun.Enabled then
					v2181()
				end
			end)
			task.spawn(function()
				local v2184
				local v2185
				local v2186
				local v2187
				local v2188
				local n29 = 1

				while true do
					if n29 == 1 then
						if _G.Neox.ScriptAlive then
							n29 = 2
						else
							n29 = 9
						end

						continue
					end

					if n29 == 2 then
						task.wait(5)

						if _G.Neox.ScriptAlive then
							n29 = 3
						else
							n29 = 9
						end

						continue
					end

					if n29 == 3 then
						if _G.Neox.Stun.Enabled then
							n29 = 4
						else
							n29 = 1
						end

						continue
					end

					if n29 == 4 then
						v2184, v2185, v2186 = ipairs(spilled.Players:GetPlayers())
						n29 = 5

						continue
					end

					if n29 == 5 then
						v2187, v2188 = v2184(v2185, v2186)

						if v2187 == nil then
							n29 = 1
						else
							n29 = 6
						end

						continue
					end

					if n29 == 6 then
						v2186 = v2187

						if IsKiller(v2188) and v2188.Character then
							n29 = 7
						else
							n29 = 5
						end

						continue
					end

					if n29 ~= 7 then
						if n29 == 8 then
							v2170(v2188.Character)
							n29 = 5

							continue
						end

						if n29 == 9 then
							break
						end
					end

					local HumanoidRootPart = v2188.Character:FindFirstChild("HumanoidRootPart")

					if HumanoidRootPart and not HumanoidRootPart:FindFirstChild("StunRingUI") then
						n29 = 8
					else
						n29 = 5
					end
				end
			end)
			v1557 = function(p372)
				_G.Neox.Stun.Enabled = p372

				if p372 then
					for k in pairs(_G.Neox.Stun.Data) do
						v2177(k)
					end

					_G.Neox.Stun.Data = {}
					task.wait(0.5)
					v2181()
					spilled.v323:Notify({
						Title = "Stun Indicator",
						Description = "Enabled - Showing killer stuns",
						Duration = 3
					})
				else
					for k in pairs(_G.Neox.Stun.Data) do
						v2177(k)
					end

					_G.Neox.Stun.Data = {}
					spilled.v323:Notify({
						Title = "Stun Indicator",
						Description = "Disabled",
						Duration = 2
					})
				end
			end
		end

		AntiHook_GetRemote = function()
			if _G.Neox.AntiHook.Remote then
				if _G.Neox.AntiHook.Remote.Parent then
					return _G.Neox.AntiHook.Remote
				end
			end

			local Remotes = spilled.ReplicatedStorage:FindFirstChild("Remotes")
			local Game = Remotes and Remotes:FindFirstChild("Game")
			local UpdateCharacterLook = Game and Game:FindFirstChild("UpdateCharacterLook")

			_G.Neox.AntiHook.Remote = UpdateCharacterLook

			return UpdateCharacterLook
		end
		AntiHook_SendRemoteUpdate = function()
			if not spilled.LocalPlayer.Character then
				return
			end

			local v2196 = AntiHook_GetRemote()

			if not v2196 then
				return
			end

			local cFrame = CFrame.new(0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
			local cFrame2 = CFrame.new(0, _G.Neox.AntiHook.OffsetY, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)

			pcall(function()
				v2196:FireServer(cFrame, cFrame2, cFrame2, cFrame2, cFrame2)

				local AntiHook = _G.Neox.AntiHook

				AntiHook.SendCounter += 1
			end)
		end
		AntiHook_Update = function(p373)
			if not _G.Neox.AntiHook.Enabled then
				return
			end

			local Character = spilled.LocalPlayer.Character

			if not Character then
				_G.Neox.AntiHook.Accumulator = 0

				return
			end

			if Character:GetAttribute("IsCarried") ~= true then
				_G.Neox.AntiHook.Accumulator = 0

				return
			end

			local accumulator = _G.Neox.AntiHook.Accumulator + p373
			local Interval = _G.Neox.AntiHook.Interval

			if not (Interval <= accumulator) then
				_G.Neox.AntiHook.Accumulator = accumulator

				return
			end

			local accumulator2 = accumulator - Interval

			AntiHook_SendRemoteUpdate()

			if not (Interval <= accumulator2) then
				_G.Neox.AntiHook.Accumulator = accumulator2

				return
			end

			local accumulator3 = accumulator2 - Interval

			AntiHook_SendRemoteUpdate()

			if Interval <= accumulator3 then
				AntiHook_SendRemoteUpdate()
				_G.Neox.AntiHook.Accumulator = accumulator3 - Interval

				return
			end

			_G.Neox.AntiHook.Accumulator = accumulator3
		end
		StartAntiHook = function()
			if _G.Neox.AntiHook.Connection then
				return
			end

			_G.Neox.AntiHook.Accumulator = 0
			_G.Neox.AntiHook.Connection = spilled.RunService.Heartbeat:Connect(AntiHook_Update)
		end
		StopAntiHook = function()
			if _G.Neox.AntiHook.Connection then
				_G.Neox.AntiHook.Connection:Disconnect()
				_G.Neox.AntiHook.Connection = nil
			end

			_G.Neox.AntiHook.Accumulator = 0
		end
		task.spawn(function()
			while true do
				task.wait(1)

				local now = os.clock()
				local v2206 = now - _G.Neox.AntiHook.LastCounterTime
				local SendCounter = _G.Neox.AntiHook.SendCounter

				if _G.Neox.AntiHook.Enabled and v2206 > 0 and SendCounter > 0 then
					print(string.format("[AntiHook] Actual rate: %.2f Hz (%d sends in %.2fs)", SendCounter / v2206, SendCounter, v2206))
				end

				_G.Neox.AntiHook.SendCounter = 0
				_G.Neox.AntiHook.LastCounterTime = now
			end
		end)
		ToggleAntiHook = function(p374)
			_G.Neox.AntiHook.Enabled = p374

			if p374 then
				StartAntiHook()
				spilled.v323:Notify({
					Title = "Anti Hook",
					Description = "Enabled",
					Duration = 2
				})
			else
				StopAntiHook()
				spilled.v323:Notify({
					Title = "Anti Hook",
					Description = "Disabled",
					Duration = 2
				})
			end
		end
		MainTab = spilled.v331:CreateTab("Main", false, false)
		M_Page = MainTab:CreatePage("Main")
		MovementCard = M_Page:CreateSection("Movement", "move")
		AutoRunPCToggle = MovementCard:AddToggle("Auto Run PC", false, function(p375)
			_G.Neox.AutoRun.PC = p375

			if p375 then
				task.spawn(function()
					while _G.Neox.AutoRun.PC do
						spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftShift, false, spilled.LocalPlayer:GetMouse())
						task.wait(0.1)
					end
				end)
			else
				spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftShift, false, spilled.LocalPlayer:GetMouse())
			end
		end, {
			Flag = "AutoRunPc"
		})
		AutoRunMobileToggle = MovementCard:AddToggle("Auto Run Mobile", false, function(p376)
			_G.Neox.AutoRun.Mobile = p376

			if p376 then
				spilled.v1224()
			else
				spilled.v1228()
			end
		end, {
			Flag = "AutoRunMobile"
		})
		SpeedToggle = MovementCard:AddToggle("Enable Speed Boost", false, function(p377)
			_G.Neox.Speed.Enabled = p377

			local Notify = spilled.v323.Notify
			local t77 = {
				Title = "Speed Boost",
				Description = p377 and "Enabled" or "Disabled"
			}

			t77.Duration = 2
			Notify(spilled.v323, t77)
		end, {
			Flag = "SpeedBoost"
		})
		SpeedToggle:AddKeyPicker("SpeedBoostKey", {
			Default = "None",
			Text = "Toggle Speed Boost",
			Mode = "Toggle",
			Callback = function(p378)
				_G.Neox.Speed.Enabled = p378

				if SpeedToggle then
					spilled.v1105(SpeedToggle, p378)
				end
			end
		})
		MovementCard:AddSlider("SpeedAmount", 0.1, 3, 0.1, function(p379)
			_G.Neox.Speed.Value = p379
		end, {
			Increment = 0.1,
			Flag = "SpeedAmount"
		})
		_G.Neox.SkipEndscreen = false
		ServerUtilityCard = M_Page:CreateSection("Server Utility", "server-cog")
		SkipEndscreenToggle = ServerUtilityCard:AddToggle("Skip Endscreen", false, function(p380)
			_G.Neox.SkipEndscreen = p380

			local Notify = spilled.v323.Notify
			local t78 = {
				Title = "Skip Endscreen"
			}

			t78.Description = p380 and "Enabled - End screen is skipped automatically" or "Disabled"
			t78.Duration = 2
			Notify(spilled.v323, t78)
		end, {
			Flag = "SkipEndscreen"
		})
		SkipEndscreenToggle:AddKeyPicker("SkipEndKey", {
			Default = "None",
			Text = "Toggle Skip Endscreen",
			Mode = "Toggle",
			Callback = function(p381)
				_G.Neox.SkipEndscreen = p381

				if SkipEndscreenToggle then
					SkipEndscreenToggle:SetValue(p381)
				end
			end
		})
		task.spawn(function()
			while _G.Neox.ScriptAlive do
				if _G.Neox.SkipEndscreen then
					pcall(function()
						local Map = workspace:FindFirstChild("Map")

						if Map then
							local endscreen = Map:FindFirstChild("endscreen", true)

							if endscreen then
								for _, descendant in ipairs(endscreen:GetDescendants()) do
									if descendant:IsA("LocalScript") then
										descendant.Disabled = true
									end
								end

								endscreen:Destroy()
							end
						end

						local Results = spilled.PlayerGui:FindFirstChild("Results")

						if Results then
							local Frame2 = Results:FindFirstChild("Frame")

							if Frame2 then
								local Close = Frame2:FindFirstChild("Close")

								if Close and Frame2.Visible and Close.Visible then
									pcall(function()
										firesignal(Close.MouseButton1Click)
									end)
								end
							end
						end
					end)
				end

				task.wait(1)
			end
		end)
		FakePerksCard = M_Page:CreateSection("Fake Perks", "sparkles")
		QR_Toggle = FakePerksCard:AddToggle("Quick Recovery", false, function(p382)
			ToggleQuickRecovery(p382)
		end, {
			Flag = "FakeQR"
		})
		QR_Toggle:AddKeyPicker("None")
		PL_Toggle = FakePerksCard:AddToggle("Perfect Landing", false, function(p383)
			TogglePerfectLanding(p383)
		end, {
			Flag = "FakePL"
		})
		PL_Toggle:AddKeyPicker("None")
		FS_Toggle = FakePerksCard:AddToggle("Flowstate", false, function(p384)
			ToggleFlowstate(p384)
		end, {
			Flag = "FakeFS"
		})
		FS_Toggle:AddKeyPicker("None")
		AR_Toggle = FakePerksCard:AddToggle("Adrenaline Rush", false, function(p385)
			SetupFakeAdrenalineRush(p385)
		end, {
			Flag = "FakeAR"
		})
		AR_Toggle:AddKeyPicker("None")
		FakePerksCard:AddSlider("Perk Cooldown", 0, 180, 10, function(p386)
			_G.Neox.FakePerks.PerkCooldown = p386
		end, {
			Increment = 1,
			Flag = "FakePerkColdown"
		})
		CameraCard = M_Page:CreateSection("Camera Settings", "camera")
		StretchToggle = CameraCard:AddToggle("Enable Stretch Res", false, function(p387)
			v1626(p387)
		end, {
			Flag = "SretchRes"
		})
		StretchToggle:AddKeyPicker("None")
		CameraCard:AddSlider("Stretch Amount", 0.4, 1, 0.67, function(p388)
			_G.Neox.StretchRes.Amount = p388
		end, {
			Increment = 0.01,
			Flag = "StretchAmount"
		})
		ThirdPersonToggle = CameraCard:AddToggle("Third Person (Killer)", false, function(p389)
			v1630(p389)
		end, {
			Flag = "ThirdPerson"
		})
		InfinityToggle = CameraCard:AddToggle("Infinity Zoom Out", false, function(p390)
			v1627(p390)
		end, {
			Flag = "InfinityZoom"
		})
		FOVToggle = CameraCard:AddToggle("Camera FOV", false, function(p391)
			v1628(p391)
		end, {
			Flag = "CameraFov"
		})
		CameraCard:AddSlider("FOV Value", 60, 120, 90, function(p392)
			v1629(p392)
		end, {
			Increment = 0,
			Flag = "FOVValue"
		})
		DbdCard = M_Page:CreateSection("Camera DBD", "camera")
		_G.Neox.DBD = {
			Enabled = false,
			Distance = 13,
			Height = 4.2,
			RunSmooth = 0.1,
			LookSmooth = 0.28,
			Sens = 0.55,
			PitchMin = -0.55,
			PitchMax = 0.45,
			FOV = 70,
			yaw = 0,
			pitch = 0.12,
			lookInput = nil,
			lastPos = nil,
			conn = nil,
			chg = nil,
			beg = nil,
			endc = nil,
			oldFOV = nil
		}
		DBD_isLookTouch = function(p393)
			return workspace.CurrentCamera.ViewportSize.X * 0.22 < p393.X
		end
		DBD_initYaw = function()
			local HumanoidRootPart = spilled.LocalPlayer.Character and spilled.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			if not HumanoidRootPart then
				return
			end

			local v2220 = HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1)

			if v2220.Magnitude > 0.05 then
				_G.Neox.DBD.yaw = math.atan2(-v2220.X, -v2220.Z)
			end
		end
		DBD_Stop = function()
			local DBD = _G.Neox.DBD

			if DBD.conn then
				DBD.conn:Disconnect()
				DBD.conn = nil
			end

			if DBD.chg then
				DBD.chg:Disconnect()
				DBD.chg = nil
			end

			if DBD.beg then
				DBD.beg:Disconnect()
				DBD.beg = nil
			end

			if DBD.endc then
				DBD.endc:Disconnect()
				DBD.endc = nil
			end

			workspace.CurrentCamera.CameraType = Enum.CameraType.Custom

			if DBD.oldFOV then
				workspace.CurrentCamera.FieldOfView = DBD.oldFOV
			end

			DBD.lookInput = nil
			DBD.lastPos = nil
		end
		DBD_Start = function()
			DBD_Stop()

			local DBD = _G.Neox.DBD

			if not DBD.Enabled then
				return
			end

			DBD_initYaw()
			DBD.oldFOV = workspace.CurrentCamera.FieldOfView
			workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
			workspace.CurrentCamera.FieldOfView = DBD.FOV

			local Humanoid = spilled.LocalPlayer.Character and spilled.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")

			if Humanoid then
				Humanoid.AutoRotate = true
			end

			DBD.chg = spilled.UserInputService.InputChanged:Connect(function(input)
				if input.UserInputType ~= Enum.UserInputType.Touch then
					return
				end

				if input ~= DBD.lookInput then
					return
				end

				local Position = input.Position

				if DBD.lastPos then
					DBD.yaw -= (Position.X - DBD.lastPos.X) * 0.011 * DBD.Sens
					DBD.pitch = math.clamp(DBD.pitch - (Position.Y - DBD.lastPos.Y) * 0.011 * DBD.Sens, DBD.PitchMin, DBD.PitchMax)
				end

				DBD.lastPos = Position
			end)
			DBD.beg = spilled.UserInputService.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.Touch and DBD_isLookTouch(input.Position) then
					DBD.lookInput = input
					DBD.lastPos = input.Position
				end
			end)
			DBD.endc = spilled.UserInputService.InputEnded:Connect(function(input)
				if input == DBD.lookInput then
					DBD.lookInput = nil
					DBD.lastPos = nil
				end
			end)
			DBD.conn = spilled.RunService.RenderStepped:Connect(function(dt)
				if not DBD.Enabled then
					return
				end

				local HumanoidRootPart = spilled.LocalPlayer.Character and spilled.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

				if not HumanoidRootPart then
					return
				end

				local vector3 = Vector3.new(math.sin(DBD.yaw) * math.cos(DBD.pitch), math.sin(DBD.pitch), math.cos(DBD.yaw) * math.cos(DBD.pitch))
				local v2227 = HumanoidRootPart.Position + Vector3.new(0, 1.6, 0)

				workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame:Lerp(CFrame.lookAt(v2227 - vector3 * DBD.Distance + Vector3.new(0, DBD.Height - 1.6, 0), v2227), 1 - math.pow(1 - (DBD.lookInput and DBD.LookSmooth or DBD.RunSmooth), dt * 60))
			end)
		end
		spilled.LocalPlayer.CharacterAdded:Connect(function()
			task.wait(0.6)

			if _G.Neox.DBD.Enabled then
				DBD_Start()
			end
		end)
		DbdCard:AddToggle("DBD Camera", false, function(p394)
			_G.Neox.DBD.Enabled = p394

			if p394 then
				if _G.Neox.CameraFOV then
					_G.Neox.CameraFOV.Enabled = false
				end

				DBD_Start()
			else
				DBD_Stop()
			end

			local Notify = spilled.v323.Notify
			local t79 = {
				Title = "DBD Camera"
			}

			t79.Description = p394 and "Enabled" or "Disabled"
			t79.Duration = 2
			Notify(spilled.v323, t79)
		end, {
			Flag = "DBDCamera"
		})
		DbdCard:AddSlider("DBD Distance", 6, 20, 13, function(p395)
			_G.Neox.DBD.Distance = p395
		end, {
			Increment = 0.1,
			Flag = "DBDDistance"
		})
		DbdCard:AddSlider("DBD Height", 1, 8, 4.2, function(p396)
			_G.Neox.DBD.Height = p396
		end, {
			Increment = 0.1,
			Flag = "DBDHeight"
		})
		DbdCard:AddSlider("DBD Run Smooth", 0.03, 0.35, 0.1, function(p397)
			_G.Neox.DBD.RunSmooth = p397
		end, {
			Increment = 0.01,
			Flag = "DBDRunSmooth"
		})
		DbdCard:AddSlider("DBD Look Smooth", 0.08, 0.6, 0.28, function(p398)
			_G.Neox.DBD.LookSmooth = p398
		end, {
			Increment = 0.01,
			Flag = "DBDLookSmooth"
		})
		DbdCard:AddSlider("DBD Sensitivity", 0.15, 1.2, 0.55, function(p399)
			_G.Neox.DBD.Sens = p399
		end, {
			Increment = 0.01,
			Flag = "DBDSens"
		})
		DbdCard:AddSlider("DBD Pitch Min", -1.2, 0, -0.55, function(p400)
			_G.Neox.DBD.PitchMin = p400
		end, {
			Increment = 0.01,
			Flag = "DBDPitchMin"
		})
		DbdCard:AddSlider("DBD Pitch Max", 0, 1.2, 0.45, function(p401)
			_G.Neox.DBD.PitchMax = p401
		end, {
			Increment = 0.01,
			Flag = "DBDPitchMax"
		})
		DbdCard:AddSlider("DBD FOV", 50, 90, 70, function(p402)
			_G.Neox.DBD.FOV = p402

			if _G.Neox.DBD.Enabled then
				workspace.CurrentCamera.FieldOfView = p402
			end
		end, {
			Increment = 1,
			Flag = "DBDFOV"
		})
		StreamerCard = M_Page:CreateSection("Streamer Mode", "eye-off")
		StreamerToggle = StreamerCard:AddToggle("Streamer Mode", false, function(p403)
			v1625(p403)
		end, {
			Flag = "StreamerMode"
		})
	end

	StreamerToggle:AddKeyPicker("None")
	UtilityCard = M_Page:CreateSection("Players Utility", "user-cog")
	MoonwalkGUIToggle = UtilityCard:AddToggle("Moonwalk GUI", false, function(p404)
		if p404 then
			if not _G.Neox.Moonwalk.Gui then
				CreateMoonwalkGUI()
			end

			_G.Neox.Moonwalk.Gui.Enabled = true
			_G.Neox.Moonwalk.GuiVisible = true
			UpdateMoonwalkGUI(_G.Neox.Moonwalk.Enabled)
			spilled.v323:Notify({
				Title = "Moonwalk GUI",
				Description = "Button shown",
				Duration = 2
			})
		else
			if _G.Neox.Moonwalk.Enabled then
				StopMoonwalk()

				if MoonwalkPCToggle then
					spilled.v1105(MoonwalkPCToggle, false)
				end
			end

			if _G.Neox.Moonwalk.Gui then
				_G.Neox.Moonwalk.Gui.Enabled = false
				_G.Neox.Moonwalk.GuiVisible = false
			end

			spilled.v323:Notify({
				Title = "Moonwalk GUI",
				Description = "Button hidden",
				Duration = 2
			})
		end
	end, {
		Flag = "MoonwalkGui"
	})
	MoonwalkPCToggle = UtilityCard:AddToggle("Moonwalk PC", false, function(p405)
		if p405 then
			StartMoonwalk()
		else
			StopMoonwalk()
		end

		UpdateMoonwalkGUI(_G.Neox.Moonwalk.Enabled)

		local Notify = spilled.v323.Notify
		local t80 = {
			Title = "Moonwalk PC",
			Description = p405 and "Enabled" or "Disabled"
		}

		t80.Duration = 2
		Notify(spilled.v323, t80)
	end, {
		Flag = "MoonwalkPC"
	})
	MoonwalkPCToggle:AddKeyPicker("MoonwalkPCKey", {
		Default = "None",
		Text = "Toggle Moonwalk",
		Mode = "Toggle",
		Callback = function(p406)
			if p406 then
				StartMoonwalk()
			else
				StopMoonwalk()
			end

			UpdateMoonwalkGUI(_G.Neox.Moonwalk.Enabled)

			if MoonwalkPCToggle then
				spilled.v1105(MoonwalkPCToggle, p406)
			end
		end
	})
	_G.Neox.NeoxFly = {
		Enabled = false,
		Speed = 60
	}
	UtilityCard:AddToggle("Fly", false, function(p407)
		_G.Neox.NeoxFly.Enabled = p407

		if not p407 then
			local Character = spilled.LocalPlayer.Character
			local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

			if Humanoid then
				Humanoid.PlatformStand = false
			end
		end
	end, {
		Flag = "NeoxFly"
	})
	UtilityCard:AddSlider("Fly Speed", 10, 200, 60, function(p408)
		_G.Neox.NeoxFly.Speed = p408
	end, {
		Increment = 1,
		Flag = "NeoxFlySpeed"
	})
	spilled.v323.NX.connect(spilled.RunService.RenderStepped, function(p409)
		if not _G.Neox.NeoxFly.Enabled then
			return
		end

		local Character = spilled.LocalPlayer.Character
		local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
		local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

		if not Humanoid or not HumanoidRootPart or not workspace.CurrentCamera then
			return
		end

		Humanoid.PlatformStand = true

		local vector3 = Vector3.zero

		if not spilled.UserInputService:GetFocusedTextBox() then
			if spilled.UserInputService:IsKeyDown(Enum.KeyCode.W) then
				vector3 += workspace.CurrentCamera.CFrame.LookVector
			end

			if spilled.UserInputService:IsKeyDown(Enum.KeyCode.S) then
				vector3 -= workspace.CurrentCamera.CFrame.LookVector
			end

			if spilled.UserInputService:IsKeyDown(Enum.KeyCode.A) then
				vector3 -= workspace.CurrentCamera.CFrame.RightVector
			end

			if spilled.UserInputService:IsKeyDown(Enum.KeyCode.D) then
				vector3 += workspace.CurrentCamera.CFrame.RightVector
			end

			if spilled.UserInputService:IsKeyDown(Enum.KeyCode.Space) then
				vector3 += Vector3.new(0, 1, 0)
			end

			if spilled.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
				vector3 -= Vector3.new(0, 1, 0)
			end
		end

		local MoveDirection = Humanoid.MoveDirection

		if vector3.Magnitude == 0 and MoveDirection.Magnitude > 0 then
			local LookVector = workspace.CurrentCamera.CFrame.LookVector
			local vector32 = Vector3.new(LookVector.X, 0, LookVector.Z)

			vector3 = MoveDirection + Vector3.new(0, LookVector.Y * (vector32.Magnitude > 0 and MoveDirection:Dot(vector32.Unit) or 0), 0)
		end

		HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero

		if vector3.Magnitude > 0 then
			HumanoidRootPart.CFrame += vector3.Unit * _G.Neox.NeoxFly.Speed * p409
		end
	end)
	CrosshairBox = M_Page:CreateSection("Crosshair", "crosshair")
	CrosshairToggle = CrosshairBox:AddToggle("Enable Crosshair", false, function(p410)
		_G.Neox.Crosshair.Enabled = p410

		if not p410 then
			ClearCrosshair()
		end

		local Notify = spilled.v323.Notify

		Notify(spilled.v323, {
			Title = "Crosshair",
			Description = p410 and "Enabled" or "Disabled",
			Duration = 2
		})
	end, {
		Flag = "Crosshair"
	})
	CrosshairToggle:AddKeyPicker("CrosshairKey", {
		Default = "None",
		Text = "Toggle Crosshair",
		Mode = "Toggle",
		Callback = function(p411)
			_G.Neox.Crosshair.Enabled = p411

			if not p411 then
				ClearCrosshair()
			end
		end
	})
	CrosshairToggle:AddColorPicker(_G.Neox.Crosshair.Color, {
		Flag = "Crosshair_Color",
		Title = "Crosshair Color",
		Callback = function(p412)
			_G.Neox.Crosshair.Color = p412
		end
	})
	CrosshairBox:AddDropdown("Style", {
		"Plus",
		"Dot",
		"Circle"
	}, false, function(p413)
		_G.Neox.Crosshair.Style = p413
		ClearCrosshair()
		_G.Neox.CrosshairCreated = false
	end, {
		Flag = "CrosshairStyle"
	})
	CrosshairBox:AddSlider("Size", 2, 30, 8, function(p414)
		_G.Neox.Crosshair.Size = p414
	end, {
		Increment = 1,
		Flag = "CrosshairSize"
	})
	CrosshairBox:AddSlider("Thickness", 1, 5, 2, function(p415)
		_G.Neox.Crosshair.Thickness = p415
	end, {
		Increment = 1,
		Flag = "CrosshairThickness"
	})
	CrosshairBox:AddSlider("Position X", -100, 100, 0, function(p416)
		_G.Neox.Crosshair.OffsetX = p416
	end, {
		Increment = 1,
		Flag = "CrosshairX"
	})
	CrosshairBox:AddSlider("Position Y", -100, 100, 0, function(p417)
		_G.Neox.Crosshair.OffsetY = p417
	end, {
		Increment = 1,
		Flag = "CrosshairY"
	})
	FakeAvatarSection = M_Page:CreateSection("Copy Avatar", "shirt")
	Neox_RANDOM_IDS = {
		978663613,
		5261700291,
		1846241644,
		4993456331,
		424866237,
		4312175249
	}
	Neox_CURRENT_AVATAR = nil
	Neox_ORIGINAL_ID = spilled.LocalPlayer.UserId
	Neox_FAVORITES = {}
	Neox_Applying = false
	Neox_RespawnConnection = nil
	Neox_SelectedFav = nil
	Neox_FakeThumbUserId = nil
	Neox_ThumbConn = nil
	Neox_ThumbPropConns = {}
	Neox_ThumbUrl = function(p418, p419, p420)
		local v2242 = p419 or 150
		local v2243 = p420 or 150

		return string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=%d&h=%d", tonumber(p418) or 0, v2242, v2243)
	end
	Neox_ExtractThumbUserId = function(p421)
		if type(p421) == "string" and p421 ~= "" then
			return tonumber(p421:match("rbxthumb://[^%s]*id=(%d+)"))
		end

		return nil
	end
	Neox_IsAvatarThumb = function(p422)
		if type(p422) ~= "string" then
			return false
		end

		local v2244 = p422:find("rbxthumb://", 1, true) ~= nil

		if v2244 then
			v2244 = p422:find("AvatarHeadShot", 1, true) or p422:find("AvatarBust", 1, true) or p422:find("type=Avatar", 1, true)
		end

		return v2244
	end
	Neox_IsOurCurrentThumb = function(p423)
		if not p423:IsA("ImageLabel") and not p423:IsA("ImageButton") then
			return false
		end

		if p423:GetAttribute("NeoxFakeThumb") == true then
			return true
		end

		local v2245 = Neox_ExtractThumbUserId(p423.Image)

		if v2245 and Neox_IsAvatarThumb(p423.Image) then
			return v2245 == Neox_ORIGINAL_ID
		end

		return false
	end
	Neox_ForceSetThumb = function(p424, p425)
		if not p424 or not p425 then
			return
		end

		if not p424:IsA("ImageLabel") and not p424:IsA("ImageButton") then
			return
		end

		if not Neox_IsOurCurrentThumb(p424) then
			return
		end

		if not p424:GetAttribute("NeoxOrigThumb") then
			p424:SetAttribute("NeoxOrigThumb", p424.Image)
		end

		local match, v2247 = tostring(p424.Image):match("w=(%d+).*h=(%d+)")
		local v2248 = Neox_ThumbUrl(p425, tonumber(match) or 150, tonumber(v2247) or 150)

		p424:SetAttribute("NeoxFakeThumb", true)
		p424:SetAttribute("NeoxFakeThumbId", tonumber(p425))

		if p424.Image ~= v2248 then
			p424.Image = v2248
		end

		if Neox_ThumbPropConns[p424] then
			return
		end

		Neox_ThumbPropConns[p424] = p424:GetPropertyChangedSignal("Image"):Connect(function()
			if not Neox_FakeThumbUserId or not p424.Parent then
				if Neox_ThumbPropConns[p424] then
					Neox_ThumbPropConns[p424]:Disconnect()
					Neox_ThumbPropConns[p424] = nil
				end

				return
			end

			local v2249 = Neox_ExtractThumbUserId(p424.Image)

			if v2249 and v2249 ~= Neox_ORIGINAL_ID and v2249 ~= Neox_FakeThumbUserId then
				p424:SetAttribute("NeoxFakeThumb", nil)
				p424:SetAttribute("NeoxFakeThumbId", nil)
				p424:SetAttribute("NeoxOrigThumb", nil)

				if Neox_ThumbPropConns[p424] then
					Neox_ThumbPropConns[p424]:Disconnect()
					Neox_ThumbPropConns[p424] = nil
				end

				return
			end

			local match2, v2251 = tostring(p424.Image):match("w=(%d+).*h=(%d+)")
			local v2252 = Neox_ThumbUrl(Neox_FakeThumbUserId, tonumber(match2) or 150, tonumber(v2251) or 150)

			if p424.Image ~= v2252 then
				p424.Image = v2252
			end
		end)
	end
	Neox_RestoreThumb = function(p426)
		if not p426 then
			return
		end

		if not p426:IsA("ImageLabel") and not p426:IsA("ImageButton") then
			return
		end

		if p426:GetAttribute("NeoxFakeThumb") ~= true then
			return
		end

		local attribute = p426:GetAttribute("NeoxOrigThumb")

		p426.Image = type(attribute) == "string" and attribute ~= "" and attribute or Neox_ThumbUrl(Neox_ORIGINAL_ID)
		p426:SetAttribute("NeoxFakeThumb", nil)
		p426:SetAttribute("NeoxFakeThumbId", nil)
		p426:SetAttribute("NeoxOrigThumb", nil)

		if Neox_ThumbPropConns[p426] then
			Neox_ThumbPropConns[p426]:Disconnect()
			Neox_ThumbPropConns[p426] = nil
		end
	end
	Neox_SweepSetThumb = function(p427)
		local v2254, v2255, v2256 = ipairs({
			spilled.CoreGui,
			spilled.LocalPlayer:FindFirstChild("PlayerGui")
		})
		local v2257 = v2254
		local v2258 = v2255

		while true do
			local v2259, v2260 = v2257(v2258, v2256)

			if v2259 == nil then
				break
			end

			v2256 = v2259

			if v2260 then
				for _, descendant in ipairs(v2260:GetDescendants()) do
					if Neox_IsOurCurrentThumb(descendant) then
						pcall(Neox_ForceSetThumb, descendant, p427)
					end
				end

				v2256 = v2259
			end
		end
	end
	Neox_SweepRestoreThumb = function()
		local v2263, v2264, v2265 = ipairs({
			spilled.CoreGui,
			spilled.LocalPlayer:FindFirstChild("PlayerGui")
		})
		local v2266 = v2263
		local v2267 = v2264

		while true do
			local v2268, v2269 = v2266(v2267, v2265)

			if v2268 == nil then
				break
			end

			v2265 = v2268

			if v2269 then
				for _, descendant in ipairs(v2269:GetDescendants()) do
					pcall(Neox_RestoreThumb, descendant)
				end

				v2265 = v2268
			end
		end
	end
	Neox_SetFakeDisplayPicture = function(p428)
		local v2272 = tonumber(p428)

		if not v2272 then
			return
		end

		Neox_FakeThumbUserId = v2272
		Neox_SweepSetThumb(v2272)
		task.delay(0.4, function()
			if Neox_FakeThumbUserId == v2272 then
				Neox_SweepSetThumb(v2272)
			end
		end)
		task.delay(1.2, function()
			if Neox_FakeThumbUserId == v2272 then
				Neox_SweepSetThumb(v2272)
			end
		end)

		if Neox_ThumbConn then
			Neox_ThumbConn:Disconnect()
			Neox_ThumbConn = nil
		end

		Neox_ThumbConn = spilled.CoreGui.DescendantAdded:Connect(function(descendant)
			if not Neox_FakeThumbUserId then
				return
			end

			task.defer(function()
				if Neox_IsOurCurrentThumb(descendant) then
					pcall(Neox_ForceSetThumb, descendant, Neox_FakeThumbUserId)
				end
			end)
		end)
	end
	Neox_ClearFakeDisplayPicture = function()
		Neox_SweepRestoreThumb()
		task.delay(0.3, Neox_SweepRestoreThumb)
		Neox_FakeThumbUserId = nil

		if Neox_ThumbConn then
			Neox_ThumbConn:Disconnect()
			Neox_ThumbConn = nil
		end

		for k, v in pairs(Neox_ThumbPropConns) do
			pcall(function()
				v:Disconnect()
			end)
			Neox_ThumbPropConns[k] = nil
		end
	end
	Neox_FakeDisplayName = nil
	Neox_OriginalDisplayName = spilled.LocalPlayer.DisplayName
	Neox_NameCharConn = nil
	Neox_SetCharacterDisplayName = function(p429)
		local Character = spilled.LocalPlayer.Character
		local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

		if Humanoid and p429 then
			Humanoid.DisplayName = p429
		end
	end
	Neox_LooksLikeOurName = function(p430)
		if type(p430) == "string" then
			if p430 ~= "" then
				return p430 == spilled.LocalPlayer.Name or p430 == spilled.LocalPlayer.DisplayName or p430 == Neox_OriginalDisplayName
			end
		end

		return false
	end
	Neox_ApplyNameToLabel = function(p431, p432)
		if not p431 or not p432 then
			return
		end

		if not p431:IsA("TextLabel") and not p431:IsA("TextButton") then
			return
		end

		if p431:GetAttribute("NeoxFakeName") == true or Neox_LooksLikeOurName(p431.Text) then
			if not p431:GetAttribute("NeoxOrigName") then
				p431:SetAttribute("NeoxOrigName", p431.Text)
			end

			p431:SetAttribute("NeoxFakeName", true)
			p431.Text = p432
		end
	end
	Neox_RestoreNameLabel = function(p433)
		if not p433 then
			return
		end

		if not p433:IsA("TextLabel") and not p433:IsA("TextButton") then
			return
		end

		if p433:GetAttribute("NeoxFakeName") ~= true then
			return
		end

		local attribute = p433:GetAttribute("NeoxOrigName")

		if type(attribute) ~= "string" or attribute == "" then
			p433.Text = Neox_OriginalDisplayName
		else
			p433.Text = attribute
		end

		p433:SetAttribute("NeoxFakeName", nil)
		p433:SetAttribute("NeoxOrigName", nil)
	end
	Neox_SweepNames = function(p434)
		if not p434 then
			return
		end

		local v2278, v2279, v2280 = ipairs({
			spilled.CoreGui,
			spilled.LocalPlayer:FindFirstChild("PlayerGui")
		})
		local v2281 = v2280
		local v2282 = v2278
		local v2283 = v2279

		while true do
			local v2284, v2285 = v2282(v2283, v2281)

			if v2284 == nil then
				break
			end

			v2281 = v2284

			if v2285 then
				for _, descendant in ipairs(v2285:GetDescendants()) do
					pcall(Neox_ApplyNameToLabel, descendant, p434)
				end

				v2281 = v2284
			end
		end
	end
	Neox_SweepRestoreNames = function()
		local v2288, v2289, v2290 = ipairs({
			spilled.CoreGui,
			spilled.LocalPlayer:FindFirstChild("PlayerGui")
		})
		local v2291 = v2289

		while true do
			local v2292, v2293 = v2288(v2291, v2290)

			if v2292 == nil then
				break
			end

			v2290 = v2292

			if v2293 then
				for _, descendant in ipairs(v2293:GetDescendants()) do
					pcall(Neox_RestoreNameLabel, descendant)
				end

				v2290 = v2292
			end
		end
	end
	Neox_SetFakeDisplayName = function(p435)
		if not p435 or p435 == "" then
			return
		end

		Neox_FakeDisplayName = p435
		Neox_SetCharacterDisplayName(p435)
		Neox_SweepNames(p435)
		task.delay(0.3, function()
			if Neox_FakeDisplayName == p435 then
				Neox_SetCharacterDisplayName(p435)
				Neox_SweepNames(p435)
			end
		end)
		task.delay(1, function()
			if Neox_FakeDisplayName == p435 then
				Neox_SetCharacterDisplayName(p435)
				Neox_SweepNames(p435)
			end
		end)

		if Neox_NameCharConn then
			Neox_NameCharConn:Disconnect()
			Neox_NameCharConn = nil
		end

		Neox_NameCharConn = spilled.LocalPlayer.CharacterAdded:Connect(function(character)
			task.wait(0.5)

			if Neox_FakeDisplayName then
				local Humanoid = character:WaitForChild("Humanoid", 5)

				if Humanoid then
					Humanoid.DisplayName = Neox_FakeDisplayName
				end
			end
		end)
	end
	Neox_ClearFakeDisplayName = function()
		Neox_FakeDisplayName = nil
		Neox_SetCharacterDisplayName(Neox_OriginalDisplayName)
		Neox_SweepRestoreNames()
		task.delay(0.3, Neox_SweepRestoreNames)

		if Neox_NameCharConn then
			Neox_NameCharConn:Disconnect()
			Neox_NameCharConn = nil
		end
	end
	Neox_LoadAssetKeKarakter = function(p436, p437, p438)
		local t81 = {}
		local u2298
		local u2299
		local u2300
		local u2301
		local t82 = {}

		local function v2303(p439)
			for _, child in pairs(p439:GetChildren()) do
				if child:IsA("CharacterMesh") then
					table.insert(t81, child)
				elseif child:IsA("BodyColors") then
					u2298 = child
				elseif child:IsA("Shirt") then
					u2299 = child
				elseif child:IsA("Pants") then
					u2300 = child
				elseif child:IsA("ShirtGraphic") then
					u2301 = child
				elseif child:IsA("Accessory") then
					table.insert(t82, child)
				elseif child:IsA("SpecialMesh") then
					table.insert(t81, child)
				elseif child:IsA("Decal") and child.Name == "face" then
					table.insert(t81, child)
				elseif child:IsA("Folder") or child:IsA("Model") then
					(nil)(child)
				end
			end
		end

		v2303(p436)

		if u2298 then
			local BodyColors = p437:FindFirstChildOfClass("BodyColors") or p437:FindFirstChild("Body Colors")

			if BodyColors then
				BodyColors:Destroy()
			end

			u2298:Clone().Parent = p437
		end

		if u2299 then
			local Shirt = p437:FindFirstChildOfClass("Shirt")

			if Shirt then
				Shirt:Destroy()
			end

			u2299:Clone().Parent = p437
		end

		if u2300 then
			local Pants = p437:FindFirstChildOfClass("Pants")

			if Pants then
				Pants:Destroy()
			end

			u2300:Clone().Parent = p437
		end

		if u2301 then
			local ShirtGraphic = p437:FindFirstChildOfClass("ShirtGraphic")

			if ShirtGraphic then
				ShirtGraphic:Destroy()
			end

			u2301:Clone().Parent = p437
		end

		for _, v in pairs(t81) do
			if v:IsA("CharacterMesh") then
				pcall(function()
					v:Clone().Parent = p437
				end)
			end
		end

		if p438 then
			for _, v in pairs(t81) do
				if v:IsA("SpecialMesh") then
					pcall(function()
						local SpecialMesh = p438:FindFirstChildOfClass("SpecialMesh")

						if SpecialMesh then
							SpecialMesh:Destroy()
						end

						v:Clone().Parent = p438
					end)
				elseif v:IsA("Decal") and v.Name == "face" then
					pcall(function()
						local face = p438:FindFirstChild("face")

						if face then
							face:Destroy()
						end

						v:Clone().Parent = p438
					end)
				end
			end
		end

		if #t82 > 0 then
			task.spawn(function()
				for _, v in pairs(t82) do
					pcall(function()
						local clone = v:Clone()
						local Handle = clone:FindFirstChild("Handle")

						if Handle then
							Handle.CanCollide = false
							Handle.Massless = true

							local Attachment = Handle:FindFirstChildOfClass("Attachment")

							if Attachment then
								local AttachmentName = p437:FindFirstChild(Attachment.Name, true)

								if AttachmentName and AttachmentName.Parent then
									local Weld = Instance.new("Weld")

									Weld.Part0 = Handle
									Weld.Part1 = AttachmentName.Parent
									Weld.C0 = Attachment.CFrame
									Weld.C1 = AttachmentName.CFrame
									Weld.Parent = Handle
								end
							end

							clone.Parent = p437
						else
							clone.Parent = p437
						end
					end)
				end
			end)
		end
	end
	Neox_ApplyFakeAvaAppearance = function(p440)
		local Character = spilled.LocalPlayer.Character

		if not Character or not p440 then
			return false
		end

		local Humanoid = Character:FindFirstChildOfClass("Humanoid")

		if not Humanoid then
			return false
		end

		local ok, result = pcall(function()
			return spilled.Players:GetCharacterAppearanceAsync(p440)
		end)

		if not ok or not result then
			spilled.v323:Notify({
				Title = "Error",
				Description = "Failed to load appearance",
				Duration = 3
			})

			return false
		end

		for _, child in pairs(Character:GetChildren()) do
			if child:IsA("Accessory") or child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") or child:IsA("BodyColors") or child:IsA("CharacterMesh") or child.Name == "Body Colors" then
				child:Destroy()
			end
		end

		local Head = Character:FindFirstChild("Head")

		if Head then
			local SpecialMesh = Head:FindFirstChildOfClass("SpecialMesh")

			if SpecialMesh then
				SpecialMesh:Destroy()
			end

			local face = Head:FindFirstChild("face")

			if face then
				face:Destroy()
			end
		end

		local v2332
		local ok2, result2 = pcall(function()
			return spilled.Players:GetCharacterAppearanceInfoAsync(p440)
		end)

		if ok2 and result2 then
			v2332 = result2
		end

		if v2332 and v2332.scales then
			for k, scale in pairs(v2332.scales) do
				local v2337 = Humanoid:FindFirstChild(k)
				local v2338 = v2337

				if not v2337 then
					local NumberValue = Instance.new("NumberValue")

					v2338 = NumberValue
					NumberValue.Name = k
					NumberValue.Parent = Humanoid
				end

				v2338.Value = scale
			end
		end

		task.wait(0.2)
		Neox_LoadAssetKeKarakter(result, Character, Head)

		if v2332 and v2332.assets and Head then
			task.spawn(function()
				for _, asset in pairs(v2332.assets) do
					if asset.assetType and asset.assetType.name == "Face" then
						local face = Head:FindFirstChild("face")

						if face then
							face:Destroy()
						end

						pcall(function()
							local Decal = Instance.new("Decal")

							Decal.Name = "face"
							Decal.Texture = "rbxassetid://" .. asset.id
							Decal.Face = Enum.NormalId.Front
							Decal.Parent = Head
						end)

						break
					end
				end
			end)
		end

		pcall(function()
			result:Destroy()
		end)

		return true
	end
	Neox_ResolveUser = function(p441)
		local v2344 = tostring(p441):gsub("%s+", ""):gsub("^@", "")
		local v2345 = tonumber(v2344)

		if v2345 then
			local ok, result = pcall(function()
				return spilled.Players:GetNameFromUserIdAsync(v2345)
			end)

			if ok and result then
				return v2345, result
			end
		else
			local ok, result = pcall(function()
				return spilled.Players:GetUserIdFromNameAsync(v2344)
			end)

			if ok and result then
				local ok2, result2 = pcall(function()
					return spilled.Players:GetNameFromUserIdAsync(result)
				end)

				if ok2 and result2 then
					return result, result2
				end
			end
		end

		return nil, nil
	end
	Neox_ApplyAvatar = function(p442)
		if Neox_Applying then
			return
		end

		Neox_Applying = true
		task.spawn(function()
			local v2352, v2353 = Neox_ResolveUser(p442)

			if not v2352 then
				spilled.v323:Notify({
					Title = "Error",
					Description = "User not found",
					Duration = 3
				})
				Neox_Applying = false

				return
			end

			Neox_CURRENT_AVATAR = {
				id = v2352,
				name = v2353
			}

			if Neox_RespawnConnection then
				Neox_RespawnConnection:Disconnect()
				Neox_RespawnConnection = nil
			end

			local v2354 = false

			if spilled.LocalPlayer.Character then
				v2354 = Neox_ApplyFakeAvaAppearance(v2352)
			end

			Neox_SetFakeDisplayPicture(v2352)
			Neox_SetFakeDisplayName(v2353)
			Neox_RespawnConnection = spilled.LocalPlayer.CharacterAdded:Connect(function()
				task.wait(1)

				if Neox_CURRENT_AVATAR then
					Neox_ApplyFakeAvaAppearance(Neox_CURRENT_AVATAR.id)
					Neox_SetFakeDisplayPicture(Neox_CURRENT_AVATAR.id)
					Neox_SetFakeDisplayName(Neox_CURRENT_AVATAR.name)
				end
			end)
			spilled.v323:Notify({
				Title = "Copy Avatar",
				Description = v2354 and "Copied " .. v2353 or "Failed to apply " .. v2353,
				Duration = 3
			})
			Neox_Applying = false
		end)
	end
	Neox_LoadFavorites = function()
		Neox_FAVORITES = {}
		pcall(function()
			if not isfolder("NEOX HUB/Violence District") then
				if not isfolder("NEOX HUB") then
					makefolder("NEOX HUB")
				end

				makefolder("NEOX HUB/Violence District")
			end

			if isfile("NEOX HUB/Violence District/favorites.json") then
				Neox_FAVORITES = spilled.HttpService:JSONDecode(readfile("NEOX HUB/Violence District/favorites.json"))
			end
		end)
	end
	Neox_SaveFavorites = function()
		pcall(function()
			if not isfolder("NEOX HUB/Violence District") then
				if not isfolder("NEOX HUB") then
					makefolder("NEOX HUB")
				end

				makefolder("NEOX HUB/Violence District")
			end

			writefile("NEOX HUB/Violence District/favorites.json", spilled.HttpService:JSONEncode(Neox_FAVORITES))
		end)
	end
	Neox_LoadFavorites()
	Neox_ResetAvatar = function()
		Neox_CURRENT_AVATAR = nil

		if Neox_RespawnConnection then
			Neox_RespawnConnection:Disconnect()
			Neox_RespawnConnection = nil
		end

		Neox_ClearFakeDisplayPicture()
		Neox_ClearFakeDisplayName()
		task.spawn(function()
			spilled.v323:Notify({
				Title = "Reset Avatar",
				Description = Neox_ApplyFakeAvaAppearance(Neox_ORIGINAL_ID) and "Avatar reset" or "Reset failed",
				Duration = 3
			})
		end)
	end
	Neox_AvatarList = {
		"Self Avatar",
		"Random 1",
		"Random 2",
		"Random 3",
		"Random 4",
		"Random 5",
		"Random 6",
		"Random 7",
		"WoozyNate",
		"Nicholas",
		"yvlyf",
		"traevp",
		"J0LLY",
		"LucashDev",
		"CEOofIsaac",
		"Stealthy",
		"Wildes",
		"Talon",
		"Relukt",
		"Sammy",
		"Diesel",
		"S4ans03",
		"Aura",
		"iJava",
		"White Guy",
		"Purple King",
		"Mpruyyy"
	}
	Neox_AvatarIDs = {
		["Self Avatar"] = spilled.LocalPlayer.UserId,
		["Random 1"] = 2888298851,
		["Random 2"] = 10074747755,
		["Random 3"] = 5209567453,
		["Random 4"] = 8991982843,
		["Random 5"] = 5796319029,
		["Random 6"] = 9744452117,
		["Random 7"] = 8476755006,
		WoozyNate = 146089324,
		Nicholas = 909635,
		yvlyf = 181751703,
		traevp = 471607078,
		J0LLY = 1073847038,
		LucashDev = 2525651744,
		CEOofIsaac = 63238912,
		Stealthy = 56602747,
		Wildes = 40397833,
		Talon = 75974130,
		Relukt = 65042011,
		Sammy = 2678001507,
		Diesel = 9123921576,
		S4ans03 = 35439794,
		Aura = 2275806428,
		iJava = 276557820,
		["White Guy"] = 8843268357,
		["Purple King"] = 9070758608,
		Mpruyyy = 8340163775
	}
	Neox_GetFavoritesList = function()
		local t83 = {}

		for _, v in ipairs(Neox_FAVORITES) do
			table.insert(t83, v.name)
		end

		return t83
	end
	Neox_SelectedAvatarOption = "Self Avatar"
	FakeAvatarSection:AddDropdown("Select Avatar", Neox_AvatarList, false, function(p443)
		Neox_SelectedAvatarOption = p443
	end)
	Neox_UsernameInput = ""
	FakeAvatarSection:AddTextbox("Username / ID", "Enter a username or ID...", function(p444)
		Neox_UsernameInput = p444:gsub("^@", "")
	end)
	FakeAvatarSection:AddButton("Apply Avatar", function()
		if Neox_UsernameInput ~= "" then
			Neox_ApplyAvatar(Neox_UsernameInput)
		elseif Neox_SelectedAvatarOption and Neox_SelectedAvatarOption ~= "" then
			local v2358 = Neox_AvatarIDs[Neox_SelectedAvatarOption]

			if v2358 then
				Neox_ApplyAvatar(v2358)
			else
				spilled.v323:Notify({
					Title = "Error",
					Description = "Select an avatar or enter a username!",
					Duration = 3
				})
			end
		else
			spilled.v323:Notify({
				Title = "Error",
				Description = "Select an avatar or enter a username!",
				Duration = 3
			})
		end
	end)
	FakeAvatarSection:AddButton("Random Avatar", function()
		Neox_ApplyAvatar(Neox_RANDOM_IDS[math.random(1, #Neox_RANDOM_IDS)])
	end)
	FakeAvatarSection:AddButton("Reset Avatar", function()
		Neox_ResetAvatar()
	end)
	FakeAvatarSection:AddButton("Add to Favorite", function()
		if not Neox_CURRENT_AVATAR then
			spilled.v323:Notify({
				Title = "Error",
				Description = "No avatar",
				Duration = 3
			})

			return
		end

		for _, v in ipairs(Neox_FAVORITES) do
			if tonumber(v.id) == tonumber(Neox_CURRENT_AVATAR.id) then
				spilled.v323:Notify({
					Title = "Info",
					Description = "Already in favorites",
					Duration = 2
				})

				return
			end
		end

		table.insert(Neox_FAVORITES, {
			id = Neox_CURRENT_AVATAR.id,
			name = Neox_CURRENT_AVATAR.name
		})
		Neox_SaveFavorites()
		Neox_FavDropdown.SetValues(Neox_GetFavoritesList())
		spilled.v323:Notify({
			Title = "Favorite",
			Description = "Added to favorites",
			Duration = 2
		})
	end)
	Neox_FavDropdown = FakeAvatarSection:AddDropdown("Favorites", Neox_GetFavoritesList(), false, function(p445)
		for _, v in ipairs(Neox_FAVORITES) do
			if v.name == p445 then
				Neox_SelectedFav = v.id
				Neox_ApplyAvatar(v.id)

				break
			end
		end
	end)
	FakeAvatarSection:AddButton("Delete Favorite", function()
		if not Neox_SelectedFav then
			spilled.v323:Notify({
				Title = "Error",
				Description = "Select a favorite first",
				Duration = 3
			})

			return
		end

		for i, v in ipairs(Neox_FAVORITES) do
			if tonumber(v.id) == tonumber(Neox_SelectedFav) then
				table.remove(Neox_FAVORITES, i)

				break
			end
		end

		Neox_SaveFavorites()
		Neox_FavDropdown.SetValues(Neox_GetFavoritesList())
		Neox_SelectedFav = nil
		spilled.v323:Notify({
			Title = "Favorite",
			Description = "Favorite removed",
			Duration = 2
		})
	end)
	spilled.LocalPlayer.CharacterAdded:Connect(function()
		task.wait(1)

		if Neox_CURRENT_AVATAR then
			Neox_ApplyFakeAvaAppearance(Neox_CURRENT_AVATAR.id)
			Neox_SetFakeDisplayPicture(Neox_CURRENT_AVATAR.id)
			Neox_SetFakeDisplayName(Neox_CURRENT_AVATAR.name)
		end
	end)
	SurvivorTab = spilled.v331:CreateTab("Survivor", false, false)
	S_Page = SurvivorTab:CreatePage("Survivor")
	GenCard = S_Page:CreateSection("Generator Settings", "plug-zap")
	GenCard:AddDropdown("Gen Boost Mode", {
		"Manual Repair",
		"Auto Repair"
	}, false, function(p446)
		_G.Neox.BypassGenMode = p446
	end, {
		Flag = "GenBoostMode"
	})
	GenBoostToggle = GenCard:AddToggle("Gen Boost (Multi-Repair)", false, function(p447)
		_G.Neox.BypassToggleValue = p447
		_G.Neox.BypassGenEnabled = p447

		local BypassButton = _G.Neox.BypassButton
		local TouchEnabled = p447 and spilled.UserInputService.TouchEnabled

		if TouchEnabled then
			if spilled.UserInputService.KeyboardEnabled then
				TouchEnabled = false
			else
				TouchEnabled = true
			end
		end

		BypassButton.Visible = TouchEnabled

		if not p447 then
			_G.Neox.ProcessedGens = {}
			_G.Neox.AutoRepairEnabled = false
			_G.Neox.AutoCurrentGenModel = nil

			if _G.Neox.AutoRepairThread then
				task.cancel(_G.Neox.AutoRepairThread)
				_G.Neox.AutoRepairThread = nil
			end

			_G.Neox.StopAutoRepair()
		end
	end)

	local Fire = spilled.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Items")["Twist of Fate"].Fire
	local u2368 = false
	local u2369 = false
	local u2370 = true
	local u2371 = false
	local u2372 = false
	local connection
	local Part
	local s9 = "Killer"

	UDim2.new(0.5, -120, 0, 110)

	local t84 = {}
	local t85 = {
		PredictionEfficiency = 0.85,
		LerpSmoothness = 0.4,
		EnableJitter = false,
		MaxJitterStuds = 0
	}

	getGunObject = function()
		local Character = spilled.LocalPlayer.Character

		if not Character then
			return nil
		end

		local TwistOfFate = Character:FindFirstChild("Twist of Fate", true)

		if not TwistOfFate then
			return nil
		end

		local RightArm = TwistOfFate:FindFirstChild("Right Arm")

		if RightArm then
			local gun = RightArm:FindFirstChild("gun")

			if gun then
				return gun
			end

			local EmperorGun = RightArm:FindFirstChild("EmperorGun")

			if EmperorGun then
				return EmperorGun
			end
		end

		return TwistOfFate
	end
	isTargetVisible = function(p448, p449, p450)
		local v2383 = p449 - p448
		local Magnitude = v2383.Magnitude

		if Magnitude < 0.1 then
			return true
		end

		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude

		local filterDescendantsInstances = {}
		local Character = spilled.LocalPlayer.Character

		if Character then
			table.insert(filterDescendantsInstances, Character)
		end

		if p450 and p450 ~= Character then
			table.insert(filterDescendantsInstances, p450)
		end

		if Part then
			table.insert(filterDescendantsInstances, Part)
		end

		raycastParams.FilterDescendantsInstances = filterDescendantsInstances

		return workspace:Raycast(p448, v2383.Unit * Magnitude, raycastParams) == nil
	end

	local t86 = {}
	local n30 = 0

	do
		do
			GetSCPs = function()
				if tick() - n30 < 0.5 then
					return t86
				end

				local t87 = {}
				local Map = workspace:FindFirstChild("Map")

				if Map then
					for _, descendant in pairs(Map:GetDescendants()) do
						if descendant:IsA("Model") then
							local attributes = descendant:GetAttributes()

							if descendant:GetAttribute("CorpseCreated0492") or next(attributes) ~= nil then
								local HumanoidRootPart = descendant:FindFirstChild("HumanoidRootPart")

								if HumanoidRootPart then
									table.insert(t87, HumanoidRootPart)
								end
							end
						end
					end
				end

				t86 = t87
				n30 = tick()

				return t86
			end

			do
				local function v2396(p451)
					local HumanoidRootPart = p451:FindFirstChild("HumanoidRootPart")

					if not HumanoidRootPart then
						return Vector3.zero
					end

					local Position = HumanoidRootPart.Position
					local v2399 = t84[p451]

					if v2399 then
						local v2400 = tick() - v2399.time

						if v2400 > 0.001 and v2400 < 0.1 then
							local v2401 = v2399.vel:Lerp((Position - v2399.pos) / v2400, t85.LerpSmoothness)

							t84[p451] = {
								pos = Position,
								vel = v2401,
								time = tick()
							}

							return v2401
						end
					end

					t84[p451] = {
						pos = Position,
						vel = HumanoidRootPart.Velocity,
						time = tick()
					}

					return HumanoidRootPart.Velocity
				end
				local function v2402(p452, p453, p454, p455)
					local v2403 = p455 or 500
					local Position = p453.Position

					if (Position - p452).Magnitude < 8 then
						return Position
					end

					local v2405 = v2396(p454)
					local v2406 = Position - p452
					local v2407 = v2405:Dot(v2405) - v2403 * v2403
					local v2408 = 2 * v2406:Dot(v2405)
					local v2409 = v2406:Dot(v2406)
					local v2410

					if not (math.abs(v2407) < 0.01) then
						local v2411 = v2408 * v2408 - 4 * v2407 * v2409

						if v2411 >= 0 then
							local v2412 = math.sqrt(v2411)
							local v2413 = (-v2408 - v2412) / (2 * v2407)
							local v2414 = (-v2408 + v2412) / (2 * v2407)

							if v2413 > 0.001 then
								v2410 = v2413
							elseif v2414 > 0.001 then
								v2410 = v2414
							end
						end
					elseif math.abs(v2408) > 0.01 then
						v2410 = -v2409 / v2408
					end

					local v2415 = Position

					if v2410 then
						local v2416 = Position + v2405 * t85.PredictionEfficiency * v2410

						v2415 = v2416

						if t85.EnableJitter then
							v2415 = v2416 + Vector3.new((math.random() - 0.5) * t85.MaxJitterStuds, (math.random() - 0.5) * (t85.MaxJitterStuds / 2), (math.random() - 0.5) * t85.MaxJitterStuds)
						end
					end

					return v2415
				end

				do
					getTargetPosition = function()
						local v2417 = getGunObject()
						local Character = spilled.LocalPlayer.Character

						if not v2417 or not Character then
							return nil, nil, nil, nil
						end

						local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

						if not HumanoidRootPart then
							return nil, nil, nil, nil
						end

						local Position = HumanoidRootPart.Position
						local u2421

						if Character:GetAttribute("IsCarried") then
							u2421 = Character.HumanoidRootPart.Position + Character.HumanoidRootPart.CFrame.LookVector * 2
						else
							pcall(function()
								local Position2 = v2417:IsA("BasePart") and v2417.Position

								if not Position2 then
									Position2 = v2417:FindFirstChildOfClass("BasePart") and v2417:FindFirstChildOfClass("BasePart").Position
								end

								u2421 = Position2
							end)
							u2421 = u2421 or Vector3.new(Position.X, Position.Y + 1.5, Position.Z)
						end

						local function v2423(p456, p457)
							local Position2 = p456.Position

							if u2371 and not isTargetVisible(u2421, Position2, p457) then
								return nil, nil, nil, nil
							end

							local v2425 = getGunObject()
							local Position3 = u2421

							pcall(function()
								if v2425 and v2425:IsA("BasePart") then
									Position3 = v2425.Position
								elseif v2425 then
									local BasePart = v2425:FindFirstChildOfClass("BasePart")

									if BasePart then
										Position3 = BasePart.Position
									end
								end
							end)

							if (Position2 - Position3).Magnitude < 8 then
								return (Position2 - Position3).Unit, v2425, Position3, Position2
							end

							if not u2369 then
								return (Position2 - Position3).Unit, v2425, Position3, Position2
							end

							local v2428 = v2402(Position3, p456, p457, 500)

							return (v2428 - Position3).Unit, v2425, Position3, v2428
						end

						if s9 == "Killer" then
							local v2429
							local Character2
							local huge = math.huge

							for _, player in ipairs(spilled.Players:GetPlayers()) do
								if player ~= spilled.LocalPlayer then
									if player.Team and player.Team.Name == "Killer" and player.Character then
										local Torso = player.Character:FindFirstChild("Torso")

										if Torso then
											local Magnitude = (Position - Torso.Position).Magnitude

											if Magnitude < huge then
												huge = Magnitude
												v2429 = Torso
												Character2 = player.Character
											end
										end
									end
								end
							end

							if not v2429 then
								return nil, nil, nil, nil
							end

							return v2423(v2429, Character2)
						end

						if s9 == "Survivors" then
							local v2436
							local Character2
							local v2438 = -math.huge
							local CurrentCamera = workspace.CurrentCamera
							local LookVector = CurrentCamera.CFrame.LookVector

							for _, player in ipairs(spilled.Players:GetPlayers()) do
								if player ~= spilled.LocalPlayer and player.Team and player.Team.Name == "Survivors" and player.Character then
									local Torso = player.Character:FindFirstChild("Torso")

									if Torso then
										local v2444 = LookVector:Dot((Torso.Position - CurrentCamera.CFrame.Position).Unit)

										if v2444 > 0.5 and v2438 < v2444 then
											v2438 = v2444
											v2436 = Torso
											Character2 = player.Character
										end
									end
								end
							end

							if not v2436 then
								return nil, nil, nil, nil
							end

							return v2423(v2436, Character2)
						end

						if s9 ~= "Zombie" then
							return nil, nil, nil, nil
						end

						local v2445
						local v2446 = GetSCPs()
						local v2447 = -math.huge
						local LookVector = workspace.CurrentCamera.CFrame.LookVector

						for _, v in ipairs(v2446) do
							if v and v.Parent then
								local v2451 = LookVector:Dot((v.Position - workspace.CurrentCamera.CFrame.Position).Unit)

								if v2451 > 0.5 and v2447 < v2451 then
									v2447 = v2451
									v2445 = v
								end
							end
						end

						if not v2445 then
							return nil, nil, nil, nil
						end

						return v2423(v2445, v2445.Parent)
					end
				end
			end

			updateLaser = function(p458, p459)
				if not Part then
					Part = Instance.new("Part")
					Part.Name = "ToFLaser"
					Part.Anchored = true
					Part.CanCollide = false
					Part.CanTouch = false
					Part.CastShadow = false
					Part.Material = Enum.Material.Neon
					Part.Color = Color3.fromRGB(255, 50, 50)
					Part.Parent = workspace
				end

				Part.Size = Vector3.new(0.05, 0.05, (p459 - p458).Magnitude)
				Part.CFrame = CFrame.new((p458 + p459) / 2, p459)
				Part.Transparency = 0
			end
			clearLaser = function()
				if Part then
					Part:Destroy()
					Part = nil
				end
			end

			do
				local t88 = {}

				local function v2453()
					local attribute = spilled.LocalPlayer:GetAttribute("EquippedSkin_Twist_of_Fate") or ""

					if attribute:find("AWP") or attribute:find("Awp") or attribute:find("awp") then
						return "rbxassetid://119691839016468"
					end

					if attribute:find("SCP") or attribute:find("3108") then
						return "rbxassetid://116394362601423"
					end

					return "rbxassetid://124735239320776"
				end
				local function v2455()
					for _, v in ipairs(t88) do
						v:Disconnect()
					end

					t88 = {}

					local Character = spilled.LocalPlayer.Character

					if not Character then
						return
					end

					local Humanoid = Character:FindFirstChildOfClass("Humanoid")
					local Animator = Humanoid and Humanoid:FindFirstChildOfClass("Animator")

					if not Animator then
						return
					end

					local function v2461()
						return Character:GetAttribute("IsCarried") or Character:GetAttribute("Knocked")
					end
					local function v2462()
						return {
							[v2453()] = true,
							["rbxassetid://111824163160605"] = true,
							["rbxassetid://72749744367268"] = true
						}
					end

					table.insert(t88, Animator.AnimationPlayed:Connect(function(p460)
						if not v2461() then
							return
						end

						if not p460.Animation then
							return
						end

						if v2462()[p460.Animation.AnimationId] then
							p460:Stop(0)
						end
					end))
					table.insert(t88, Character:GetAttributeChangedSignal("IsCarried"):Connect(function()
						if not v2461() then
							return
						end

						local v2463 = v2462()

						for _, v in ipairs(Animator:GetPlayingAnimationTracks()) do
							if v.Animation and v2463[v.Animation.AnimationId] then
								v:Stop(0)
							end
						end
					end))
					table.insert(t88, Character:GetAttributeChangedSignal("Knocked"):Connect(function()
						if not v2461() then
							return
						end

						local v2466 = v2462()

						for _, v in ipairs(Animator:GetPlayingAnimationTracks()) do
							if v.Animation and v2466[v.Animation.AnimationId] then
								v:Stop(0)
							end
						end
					end))
				end

				task.defer(v2455)
				spilled.LocalPlayer.CharacterAdded:Connect(function()
					task.defer(function()
						task.wait(0.25)
						v2455()
					end)
				end)
			end

			doShoot = function()
				if not u2368 or not u2372 then
					return
				end

				local Character = spilled.LocalPlayer.Character

				if Character and _G.Neox.AimConfig.Pistol_BlockKnocked and IsDowned(Character) then
					return
				end

				local v2470, v2471, v2472, v2473 = getTargetPosition()

				if not v2470 or not v2471 or not v2473 or not v2472 then
					return
				end

				local Unit = (v2473 - v2472).Unit

				pcall(function()
					Fire:FireServer(v2471, Unit)
				end)
			end
			startConnection = function()
				if connection then
					return
				end

				connection = spilled.RunService.Heartbeat:Connect(function()
					if u2372 and u2368 then
						local v2475, v2476, v2477, v2478 = getTargetPosition()

						if v2475 and v2476 and v2478 then
							pcall(function()
								local Character = spilled.LocalPlayer.Character
								local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

								if HumanoidRootPart and not Character:GetAttribute("IsCarried") then
									HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position, Vector3.new(v2478.X, HumanoidRootPart.Position.Y, v2478.Z))
								end
							end)

							if _G.Neox.AimConfig.LockAim then
								workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame:Lerp(CFrame.lookAt(workspace.CurrentCamera.CFrame.Position, v2478), 0.15)
							end

							if u2370 and v2477 then
								updateLaser(v2477, v2478)
							end
						elseif Part then
							Part.Transparency = 1
						end
					elseif Part then
						Part.Transparency = 1
					end
				end)
			end
			stopConnection = function()
				if connection then
					connection:Disconnect()
					connection = nil
				end

				clearLaser()
			end
		end
	end

	local uDim2 = UDim2.new(0.5, -82, 0, 30)
	local u2482
	local connection2

	do
		do
			do
				local t89 = {
					{
						internal = "Killer",
						display = "Killer (K)",
						activeColor = Color3.fromRGB(180, 45, 45),
						activeTxt = Color3.fromRGB(255, 180, 180)
					},
					{
						internal = "Survivors",
						display = "Survivors (J)",
						activeColor = Color3.fromRGB(25, 80, 150),
						activeTxt = Color3.fromRGB(160, 210, 255)
					},
					{
						internal = "Zombie",
						display = "Zombie (L)",
						activeColor = Color3.fromRGB(120, 80, 10),
						activeTxt = Color3.fromRGB(255, 210, 100)
					}
				}

				createTargetSelectorUI = function()
					if not spilled.CoreGui then
						return
					end

					if u2482 and u2482.Parent then
						return
					end

					local ToFTargetSelector = spilled.CoreGui:FindFirstChild("ToFTargetSelector")

					if ToFTargetSelector then
						ToFTargetSelector:Destroy()
					end

					local ScreenGui = Instance.new("ScreenGui")

					ScreenGui.Name = "ToFTargetSelector"
					ScreenGui.ResetOnSpawn = false
					ScreenGui.IgnoreGuiInset = true
					ScreenGui.Parent = spilled.CoreGui

					local Frame2 = Instance.new("Frame")

					Frame2.Name = "Main"
					Frame2.Size = UDim2.new(0, 165, 0, 32)
					Frame2.Position = uDim2
					Frame2.BackgroundTransparency = 1
					Frame2.Active = true
					Frame2.Parent = ScreenGui

					local visible = false
					local TextButton = Instance.new("TextButton")

					TextButton.Size = UDim2.new(1, 0, 1, 0)
					TextButton.BackgroundColor3 = Color3.fromRGB(15, 15, 26)
					TextButton.BackgroundTransparency = 0.25
					TextButton.BorderSizePixel = 0
					TextButton.Font = Enum.Font.GothamBold
					TextButton.TextSize = 11
					TextButton.TextColor3 = Color3.fromRGB(240, 240, 240)
					TextButton.Parent = Frame2
					Instance.new("UICorner", TextButton).CornerRadius = UDim.new(0, 8)

					local UIStroke2 = Instance.new("UIStroke", TextButton)

					UIStroke2.Color = Color3.fromRGB(100, 100, 110)
					UIStroke2.Thickness = 1.2
					UIStroke2.Transparency = 0.3

					local Frame3 = Instance.new("Frame")

					Frame3.Size = UDim2.new(1, 0, 0, 0)
					Frame3.Position = UDim2.new(0, 0, 1, 5)
					Frame3.BackgroundColor3 = Color3.fromRGB(15, 15, 26)
					Frame3.BackgroundTransparency = 0.25
					Frame3.BorderSizePixel = 0
					Frame3.ClipsDescendants = true
					Frame3.Visible = false
					Frame3.AutomaticSize = Enum.AutomaticSize.Y
					Frame3.Parent = Frame2
					Instance.new("UICorner", Frame3).CornerRadius = UDim.new(0, 8)

					local UIStroke3 = Instance.new("UIStroke", Frame3)

					UIStroke3.Color = Color3.fromRGB(80, 80, 90)
					UIStroke3.Thickness = 1.2
					UIStroke3.Transparency = 0.4

					local UIListLayout = Instance.new("UIListLayout", Frame3)

					UIListLayout.FillDirection = Enum.FillDirection.Vertical
					UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
					UIListLayout.Padding = UDim.new(0, 4)

					local UIPadding = Instance.new("UIPadding", Frame3)

					UIPadding.PaddingTop = UDim.new(0, 4)
					UIPadding.PaddingBottom = UDim.new(0, 4)
					UIPadding.PaddingLeft = UDim.new(0, 4)
					UIPadding.PaddingRight = UDim.new(0, 4)

					local t90 = {}

					local function v2496()
						local s10 = "Unknown"
						local v2498, v2499, v2500 = ipairs(t89)
						local v2501 = geniter(v2498, v2499, v2500)

						while true do
							local v2502 = table.pack(v2501())

							if v2502[1] then
								local v2503 = v2502[3]

								if v2503.internal == s9 then
									s10 = v2503.internal

									break
								end
							else
								break
							end
						end

						TextButton.Text = string.format("Target: %s   %s", s10, visible and "v" or ">")
						Frame3.Visible = visible

						local v2504, v2505, v2506 = ipairs(t89)

						for _, v in v2504, v2505, v2506 do
							local v2509 = t90[v.internal]

							if v2509 then
								if v.internal == s9 then
									v2509.BackgroundColor3 = v.activeColor
									v2509.TextColor3 = v.activeTxt
								else
									v2509.BackgroundColor3 = Color3.fromRGB(15, 15, 26)
									v2509.TextColor3 = Color3.fromRGB(150, 150, 150)
								end
							end
						end
					end

					for i, v in ipairs(t89) do
						local TextButton2 = Instance.new("TextButton")

						TextButton2.Size = UDim2.new(1, 0, 0, 26)
						TextButton2.BorderSizePixel = 0
						TextButton2.Font = Enum.Font.GothamBold
						TextButton2.TextSize = 10
						TextButton2.Text = v.display
						TextButton2.LayoutOrder = i
						TextButton2.Parent = Frame3
						Instance.new("UICorner", TextButton2).CornerRadius = UDim.new(0, 6)

						local function v2513()
							s9 = v.internal
							visible = false
							v2496()
						end

						TextButton2.MouseButton1Click:Connect(v2513)
						TextButton2.InputEnded:Connect(function(input)
							if input.UserInputType == Enum.UserInputType.Touch then
								v2513()
							end
						end)
						t90[v.internal] = TextButton2
					end

					v2496()

					local u2514 = false
					local u2515 = false
					local u2516
					local Position
					local Position2

					TextButton.InputBegan:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							u2514 = true
							u2515 = false
							u2516 = input
							Position = input.Position
							Position2 = Frame2.Position
						end
					end)
					TextButton.InputEnded:Connect(function(input)
						if input == u2516 then
							u2514 = false

							if not u2515 then
								local v2519

								if visible then
									v2519 = false
								else
									v2519 = true
								end

								visible = v2519
								v2496()
							end

							u2516 = nil
						end
					end)
					spilled.UserInputService.InputChanged:Connect(function(input)
						if not u2514 then
							return
						end

						local v2520 = false

						if input.UserInputType == Enum.UserInputType.Touch and input == u2516 then
							v2520 = true
						elseif input.UserInputType == Enum.UserInputType.MouseMovement and u2516.UserInputType == Enum.UserInputType.MouseButton1 then
							v2520 = true
						end

						if v2520 then
							local v2521 = input.Position - Position

							if math.abs(v2521.X) > 4 or math.abs(v2521.Y) > 4 then
								u2515 = true
							end

							if u2515 then
								local uDim22 = UDim2.new(Position2.X.Scale, Position2.X.Offset + v2521.X, Position2.Y.Scale, Position2.Y.Offset + v2521.Y)

								Frame2.Position = uDim22
								uDim2 = uDim22
							end
						end
					end)

					if connection2 then
						connection2:Disconnect()
						connection2 = nil
					end

					connection2 = spilled.UserInputService.InputBegan:Connect(function(input, gameProcessed)
						if not u2368 then
							return
						end

						if gameProcessed or input.UserInputType ~= Enum.UserInputType.Keyboard then
							return
						end

						local s11

						if input.KeyCode == Enum.KeyCode.K then
							s11 = "Killer"
							spilled.v323:Notify({
								Title = "Target Mode",
								Description = "Killer",
								Time = 1
							})
						elseif input.KeyCode == Enum.KeyCode.J then
							s11 = "Survivors"
							spilled.v323:Notify({
								Title = "Target Mode",
								Description = "Survivors",
								Time = 1
							})
						elseif input.KeyCode == Enum.KeyCode.L then
							s11 = "Zombie"
							spilled.v323:Notify({
								Title = "Target Mode",
								Description = "Zombie",
								Time = 1
							})
						end

						if s11 and s11 ~= s9 then
							s9 = s11
							v2496()
						end
					end)
					u2482 = ScreenGui
				end
			end

			destroyTargetSelectorUI = function()
				if connection2 then
					connection2:Disconnect()
					connection2 = nil
				end

				if u2482 then
					u2482:Destroy()
					u2482 = nil
				end
			end
		end
	end

	PistolSection = S_Page:CreateSection("Silent Aim (Pistol)", "crosshair")
	SilentAimToggle = PistolSection:AddToggle("Silent Aim Twist Of Fate", false, function(p461)
		u2368 = p461

		if p461 then
			createTargetSelectorUI()
			startConnection()
		else
			destroyTargetSelectorUI()
			stopConnection()
		end
	end)
	PredictToggle = PistolSection:AddToggle("Predict Aim ToF", false, function(p462)
		u2369 = p462

		local Notify = spilled.v323.Notify
		local t91 = {
			Title = "Predict Aim"
		}

		t91.Description = p462 and "Enabled" or "Disabled"
		t91.Duration = 2
		Notify(spilled.v323, t91)
	end, {
		Flag = "Pistol_Predict"
	})
	BlockKnockedToggle = PistolSection:AddCheckbox("Block aim Knocked", false, function(p463)
		_G.Neox.AimConfig.Pistol_BlockKnocked = p463
	end, {
		Flag = "Pistol_BlockKnocked"
	})
	LockAimToggle = PistolSection:AddToggle("Lock Aim (Twist Of Fate)", false, function(p464)
		_G.Neox.AimConfig.LockAim = p464
	end, {
		Flag = "Pistol_LockAim"
	})
	WallCheckToggle = PistolSection:AddToggle("Wallcheck", false, function(p465)
		u2371 = p465
	end, {
		Flag = "Pistol_Wallcheck"
	})
	LaserToggle = PistolSection:AddToggle("Enable Laser Effect", true, function(p466)
		u2370 = p466

		if not p466 then
			clearLaser()
		end
	end, {
		Flag = "Pistol_Laser"
	})
	spilled.UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed and input.UserInputType ~= Enum.UserInputType.Touch then
			return
		end

		if input.UserInputType == Enum.UserInputType.MouseButton2 then
			u2372 = true

			if _G.Neox.AimConfig.Flash_Silent then
				spilled.v1104 = true
			end
		elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
			doShoot()
		end
	end)
	PistolSection:AddToggle("Silent Aim Flashlight", false, function(p467)
		_G.Neox.AimConfig.Flash_Silent = p467

		local Notify = spilled.v323.Notify
		local t92 = {
			Title = "Flash Silent Aim"
		}

		t92.Description = p467 and "Enabled" or "Disabled"
		t92.Duration = 2
		Notify(spilled.v323, t92)
	end)
	PistolSection:AddSlider("FlashHeadOffset", 0, 15, 1.5, function(p468)
		_G.Neox.AimConfig.Flash_YOffset = p468
	end, {
		Increment = 0.1,
		Flag = "Flash_YOffset"
	})
	spilled.UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton2 then
			u2372 = false
			spilled.v1104 = false

			if Part then
				Part.Transparency = 1
			end
		end
	end)

	do
		local connection3

		do
			hookMobileButtons = function(p469)
				task.wait(0.5)

				local Controls = p469:WaitForChild("Controls", 10)

				if not Controls then
					return
				end

				local GuiMob = Controls:WaitForChild("Gui-mob", 5)

				if not GuiMob then
					return
				end

				GuiMob.InputBegan:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
						u2372 = true

						if _G.Neox.AimConfig.Flash_Silent then
							spilled.v1104 = true
						end
					end
				end)
				GuiMob.InputEnded:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
						doShoot()
						u2372 = false
						spilled.v1104 = false

						if Part then
							Part.Transparency = 1
						end
					end
				end)
			end
			setupMobileButton = function()
				local PlayerGui = spilled.LocalPlayer:WaitForChild("PlayerGui", 10)

				if not PlayerGui then
					return
				end

				local SurvivorMob = PlayerGui:FindFirstChild("Survivor-mob")

				if SurvivorMob then
					task.spawn(hookMobileButtons, SurvivorMob)
				end

				if connection3 then
					connection3:Disconnect()
					connection3 = nil
				end

				connection3 = PlayerGui.ChildAdded:Connect(function(child)
					if child.Name == "Survivor-mob" then
						task.spawn(hookMobileButtons, child)
					end
				end)
			end
		end
	end

	setupMobileButton()
	spilled.LocalPlayer.CharacterAdded:Connect(function(character)
		clearLaser()
		t84 = {}
		t86 = {}
		n30 = 0
		u2372 = false
		character:WaitForChild("HumanoidRootPart", 5)
		setupMobileButton()

		if u2368 then
			stopConnection()
			task.wait(0.2)
			startConnection()
			createTargetSelectorUI()
		end
	end)
	spilled.PlayerGui.ChildRemoved:Connect(function(child)
		if not u2368 then
			return
		end

		task.wait(0.5)

		if not u2368 then
			return
		end

		if child.Name == "ToFTargetSelector" then
			createTargetSelectorUI()
		end
	end)
	AntiHookCard = S_Page:CreateSection("Anti Hook", "shield")
	AntiHookToggle = AntiHookCard:AddToggle("Anti Hook", false, function(p470)
		ToggleAntiHook(p470)
	end)
	AntiHookCard:AddSlider("Offset", 50, 1000, 250, function(p471)
		_G.Neox.AntiHook.OffsetY = -p471
	end, {
		Increment = 50,
		Flag = "AntiHookOffsetY"
	})
	AntiHookCard:AddSlider("Send HZ", 1, 60, 44, function(p472)
		_G.Neox.AntiHook.Hz = p472
		_G.Neox.AntiHook.Interval = 1 / p472
	end, {
		Increment = 1,
		Flag = "AntiHookHz"
	})
	AbilityCard = S_Page:CreateSection("Survivor Ability", "zap")
	InstantTPToggle = AbilityCard:AddToggle("Instant TP Gate", false, function(p473)
		v1620(p473)
	end, {
		Flag = "InstanTPGate"
	})
	InstantTPToggle:AddKeyPicker("None")
	AbilityCard:AddToggle("Auto Crouch (Dodge S1)", false, function(p474)
		_G.Neox.ParryConfig.AutoCrouch = p474
	end, {
		Flag = "AutoCrouch"
	})
	UnlimitedVaultToggle = AbilityCard:AddToggle("Unlimited Vault", false, function(p475)
		v1621(p475)
	end, {
		Flag = "UnlimitedVault"
	})
	UnlimitedVaultToggle:AddKeyPicker("None")
	AntiSlowVaultToggle = AbilityCard:AddToggle("Anti Slow Vault", false, function(p476)
		_G.Neox.Config.Surv_PerfectVault = p476

		local Notify = spilled.v323.Notify
		local t93 = {
			Title = "Anti Slow Vault",
			Description = p476 and "Enabled" or "Disabled"
		}

		t93.Duration = 2
		Notify(spilled.v323, t93)
	end, {
		Flag = "AntiSlowVault"
	})
	AntiSlowVaultToggle:AddKeyPicker("None")
	FlowstateToggle = AbilityCard:AddToggle("Flowstate No CD", false, function(p477)
		v1622(p477)
	end, {
		Flag = "FlowstateNoCD"
	})
	FlowstateToggle:AddKeyPicker("None")

	do
		NoFallToggle = AbilityCard:AddToggle("No Fall Damage", false, function(p478)
			v1623(p478)
		end, {
			Flag = "NoFallDamage"
		})
	end

	NoFallToggle:AddKeyPicker("None")
	BypassGateToggle = AbilityCard:AddToggle("Bypass Exit Gate", false, function(p479)
		v1624(p479)
	end, {
		Flag = "BypassExiteGate"
	})
end

GodModeToggle = AbilityCard:AddToggle("God Mode (Anti Knockdown)", false, function(p480)
	_G.Neox.GodMode = p480
	spilled.v323:Notify({
		Title = "God Mode",
		Description = p480 and "Enabled - HP will not drop" or "Disabled",
		Duration = 3
	})
end, {
	Flag = "GodMode"
})

do
	GodModeToggle:AddKeyPicker("GodModeKey", {
		Default = "None",
		Text = "Toggle God Mode",
		Mode = "Toggle",
		Callback = function(p481)
			_G.Neox.GodMode = p481
		end
	})
	FakeAvatarSection:AddButton("Apply Korless", function()
		v1553()
		spilled.v323:Notify({
			Title = "Korless",
			Description = "Korless head look applied (only you can see it).",
			Duration = 3
		})
	end)
	AimbotCard = S_Page:CreateSection("Survivor Aimbot", "crosshair")
	AimbotToggle = AimbotCard:AddToggle("Enable Aimbot", false, function(p482)
		_G.Neox.Config.Surv_Aimbot_Enabled = p482

		if not p482 then
			if _G.Neox.survivorAimbotHighlight then
				_G.Neox.survivorAimbotHighlight.Parent = nil
			end

			if _G.Neox.SurvivorFOVFrame then
				_G.Neox.SurvivorFOVFrame.Visible = false
			end
		end

		local Notify = spilled.v323.Notify

		Notify(spilled.v323, {
			Title = "Survivor Aimbot",
			Description = p482 and "Enabled" or "Disabled",
			Duration = 2
		})
	end, {
		Flag = "SurvAimbot"
	})

	do
		do
			AimbotToggle:AddKeyPicker("SurvivorAimbotKey", {
				Default = "None",
				Text = "Toggle Aimbot",
				Mode = "Toggle",
				Callback = function(p483)
					_G.Neox.Config.Surv_Aimbot_Enabled = p483

					if not p483 then
						if _G.Neox.survivorAimbotHighlight then
							_G.Neox.survivorAimbotHighlight.Parent = nil
						end

						if _G.Neox.SurvivorFOVFrame then
							_G.Neox.SurvivorFOVFrame.Visible = false
						end
					end
				end
			})
			AimbotCard:AddToggle("Show FOV Circle", true, function(p484)
				_G.Neox.Config.Surv_Aimbot_ShowFOV = p484

				if not p484 and _G.Neox.SurvivorFOVFrame then
					_G.Neox.SurvivorFOVFrame.Visible = false
				end
			end, {
				Flag = "SurvAimbotFOV"
			})
			AimbotCard:AddSlider("FOV Radius", 30, 500, 150, function(p485)
				_G.Neox.Config.Surv_Aimbot_Radius = p485
			end, {
				Increment = 1,
				Flag = "SurvAimbotRadius"
			})

			do
				do
					AimbotCard:AddSlider("Max Distance", 50, 1000, 300, function(p486)
						_G.Neox.Config.Surv_Aimbot_MaxDist = p486
					end, {
						Increment = 10,
						Flag = "SurvAimbotMaxDist"
					})

					do
						AimbotCard:AddSlider("Smoothness", 0.1, 1, 0.5, function(p487)
							_G.Neox.Config.Surv_Aimbot_Smoothness = p487
						end, {
							Increment = 0.05,
							Flag = "SurvAimbotSmoot"
						})
					end

					do
						do
							AimbotCard:AddSlider("Predict Offset", 0, 0.1, 0.01, function(p488)
								_G.Neox.Config.Surv_Aimbot_Predict = p488
							end, {
								Increment = 0.001,
								Flag = "SurvAimbotPredict"
							})
						end
					end

					AimbotCard:AddDropdown("Target Part", {
						"Torso",
						"Head",
						"Root"
					}, false, function(p489)
						_G.Neox.Config.Surv_Aimbot_TargetPart = p489
					end, {
						Flag = "SurvAimbotTarget"
					})
					ParryCardV1 = S_Page:CreateSection("Auto Parry V1", "sword")
					AutoParryToggle = ParryCardV1:AddToggle("Auto Parry V1", false, function(p490)
						_G.Neox.ParryConfig.AutoParry = p490

						if not p490 then
							_G.Neox.State.ParryCooldown = false

							if _G.Neox.State.ParryCooldownThread then
								task.cancel(_G.Neox.State.ParryCooldownThread)
								_G.Neox.State.ParryCooldownThread = nil
							end

							if ParryHUD and ParryHUD.Reset then
								ParryHUD.Reset()
							end
						end

						spilled.v323:Notify({
							Title = "Auto Parry V1",
							Description = p490 and "Enabled" or "Disabled",
							Duration = 2
						})
					end, {
						Flag = "AutoParryV1"
					})
					AutoParryToggle:AddKeyPicker("None")
					CustomParryToggle = ParryCardV1:AddToggle("Custom GUI (V1)", false, function(p491)
						if p491 then
							if not _G.Neox.AutoParryCustom.Gui then
								CreateCustomParryGUI()
							end

							_G.Neox.AutoParryCustom.Gui.Enabled = true
							_G.Neox.AutoParryCustom.GuiVisible = true
							UpdateCustomParryGUI(_G.Neox.ParryConfig.AutoParry)
							spilled.v323:Notify({
								Title = "Auto Parry GUI",
								Description = "Button shown",
								Duration = 2
							})
						else
							if _G.Neox.ParryConfig.AutoParry then
								_G.Neox.ParryConfig.AutoParry = false
								_G.Neox.AutoParryCustom.IsActive = false
								spilled.v1105(AutoParryToggle, false)
							end

							if _G.Neox.AutoParryCustom.Gui then
								_G.Neox.AutoParryCustom.Gui.Enabled = false
								_G.Neox.AutoParryCustom.GuiVisible = false
							end

							spilled.v323:Notify({
								Title = "Auto Parry GUI",
								Description = "Button hidden",
								Duration = 2
							})
						end
					end, {
						Flag = "AutoParryGuiV1"
					})
					ParryCardV1:AddCheckbox("Safety Parry", false, function(p492)
						_G.Neox.ParryConfig.ParrySafety = p492
					end, {
						Flag = "ParrySafetyV1"
					})
					ParryCardV1:AddToggle("Aggressive Mode", false, function(p493)
						_G.Neox.ParryConfig.ParryAggressive = p493
					end, {
						Flag = "ParryAggressiveV1"
					})

					do
						ParryCardV1:AddToggle("Show Range Circle", true, function(p494)
							_G.Neox.ParryConfig.ParryCircle = p494
						end, {
							Flag = "ParryCircleV1"
						})
					end
				end

				do
					ParryCardV1:AddSlider("Parry Radius", 5, 25, 15, function(p495)
						_G.Neox.ParryConfig.ParryRadius = p495
					end, {
						Increment = 1,
						Flag = "ParryRadiusV1"
					})
				end
			end

			do
				ParryCardV1:AddSlider("Face Sensitivity", -10, 10, 7, function(p496)
					_G.Neox.ParryConfig.ParryFace = p496 / 10
				end, {
					Increment = 1,
					Flag = "ParryFaceV1"
				})
			end

			ParryCardV2 = S_Page:CreateSection("Auto Parry V2", "sword")
			ParryV2Toggle = ParryCardV2:AddToggle("Auto Parry V2", false, function(p497)
				_G.Neox.ParryV2.Enabled = p497

				if not p497 then
					V2_ResetCooldown()
					_G.Neox._V2ParryLastRoot = nil
					_G.Neox._V2ParryLastRadius = -1

					if _G.Neox.ParryV2.RangeAdornment then
						_G.Neox.ParryV2.RangeAdornment.Transparency = 1
					end
				end

				local Notify = spilled.v323.Notify
				local t94 = {
					Title = "Auto Parry V2"
				}

				t94.Description = p497 and "Enabled" or "Disabled"
				t94.Duration = 2
				Notify(spilled.v323, t94)
			end, {
				Flag = "AutoParryV2"
			})
			ParryV2Toggle:AddKeyPicker("None")
			ParryCardV2:AddCheckbox("Safety Parry", false, function(p498)
				_G.Neox.ParryV2.SafetyParry = p498
			end, {
				Flag = "ParrySafetyV2"
			})
			ParryCardV2:AddDropdown("Mode", {
				"Legit",
				"Strict",
				"Aggressive"
			}, false, function(p499)
				_G.Neox.ParryV2.Mode = p499 or "Legit"
			end, {
				Flag = "ParryModeV2"
			})
			ParryCardV2:AddDropdown("Trigger", {
				"Remote",
				"Button"
			}, false, function(p500)
				local ParryV2 = _G.Neox.ParryV2

				ParryV2.Trigger = p500 or "Remote"
			end, {
				Flag = "ParryTriggerV2"
			})

			do
				do
					ParryCardV2:AddSlider("Killer Face", -1, 1, 0.6, function(p501)
						_G.Neox.ParryV2.KillerFace = p501
					end, {
						Increment = 0.1,
						Flag = "ParryKillerFaceV2"
					})
				end
			end

			ParryCardV2:AddToggle("Show Range Circle", true, function(p502)
				_G.Neox.ParryV2.ShowCircle = p502

				if not p502 and _G.Neox.ParryV2.RangeAdornment then
					_G.Neox.ParryV2.RangeAdornment.Transparency = 1
				end
			end, {
				Flag = "ParryCircleV2"
			})
			ParryCardV2:AddSlider("Parry Radius", 2, 20, 12, function(p503)
				_G.Neox.ParryV2.Range = p503
				_G.Neox._V2ParryLastRadius = -1

				if _G.Neox.ParryV2.RangeAdornment then
					_G.Neox.ParryV2.RangeAdornment.Radius = p503
					_G.Neox.ParryV2.RangeAdornment.InnerRadius = math.max(0.1, p503 - 0.15)
				end
			end, {
				Increment = 0.5,
				Flag = "ParryRadiusV2"
			})
			PalletCard = S_Page:CreateSection("Auto Drop Pallet", "fence")

			do
				do
					PalletCard:AddButton("Drop All Pallets", function()
						DropAllPallets()
					end)
				end
			end

			KillerTab = spilled.v331:CreateTab("Killer", false, false)
			K_Page = KillerTab:CreatePage("Killer")
			KillerAimbotCard = K_Page:CreateSection("Killer Aimbot", "swords")
			KillerAimbotToggle = KillerAimbotCard:AddToggle("Enable Aimbot (Melee)", false, function(p504)
				_G.Neox.Config.Killer_Aimbot_Enabled = p504

				if not p504 and _G.Neox.killerAimbotHighlight then
					_G.Neox.killerAimbotHighlight.Parent = nil
				end

				local Notify = spilled.v323.Notify
				local t95 = {
					Title = "Killer Aimbot"
				}

				t95.Description = p504 and "Enabled" or "Disabled"
				t95.Duration = 2
				Notify(spilled.v323, t95)
			end)
			KillerAimbotCard:AddSlider("Max Distance", 5, 30, 12, function(p505)
				_G.Neox.Config.Killer_Aimbot_MaxDist = p505
			end, {
				Increment = 1,
				Flag = "AimbotKillerMaxDist"
			})

			do
				KillerAimbotCard:AddSlider("Smoothness", 0.1, 1, 0.5, function(p506)
					_G.Neox.Config.Killer_Aimbot_Smoothness = p506
				end, {
					Increment = 0.05,
					Flag = "AimbotKillerSmoothness"
				})
			end
		end

		VeilCard = K_Page:CreateSection("Silent Veil", "arrow-up-right")
		VeilTog = VeilCard:AddToggle("Silent Veil", false, function(p507)
			_G.Neox.AimConfig.Aim_SilentVeilV2 = p507

			local Notify = spilled.v323.Notify
			local t96 = {
				Title = "Silent Veil",
				Description = p507 and "ON" or "OFF"
			}

			t96.Duration = 2
			Notify(spilled.v323, t96)
		end)

		do
			do
				VeilCard:AddToggle("Auto Predict", false, function(p508)
					_G.Neox.Config.SpearSmart_enable = p508
				end, {
					Flag = "SpearSmartVeil"
				})
			end
		end

		VeilCard:AddToggle("Show FOV", true, function(p509)
			_G.Neox.AimConfig.Veil_ShowFOV = p509
		end, {
			Flag = "VeilShowFOV"
		})
		VeilCard:AddSlider("Lead", 0.5, 5, 1.4, function(p510)
			_G.Neox.AimConfig.Veil_LeadMultiplier = p510
		end, {
			Increment = 0.1,
			Flag = "VeilLeadMulti"
		})
		VeilCard:AddSlider("Spear Speed", 50, 200, 165, function(p511)
			_G.Neox.AimConfig.SPEAR_Speed = p511
		end, {
			Increment = 1,
			Flag = "VeilSpearSpeed"
		})

		do
			do
				VeilCard:AddSlider("Spear Gravity", 10, 200, 103, function(p512)
					_G.Neox.AimConfig.SPEAR_Gravity = p512
				end, {
					Increment = 1,
					Flag = "VeilSpearGravity"
				})
			end
		end

		do
			VeilCard:AddSlider("Aura Speed", 50, 200, 165, function(p513)
				_G.Neox.AimConfig.SPEAR_AuraSpeed = p513
			end, {
				Increment = 1,
				Flag = "VeilSpearAuraSpeed"
			})
			VeilCard:AddSlider("Aura Gravity", 10, 200, 96.5, function(p514)
				_G.Neox.AimConfig.SPEAR_AuraGravity = p514
			end, {
				Increment = 1,
				Flag = "VeilSpearAuraGravity"
			})
			VeilCard:AddSlider("FOV", 50, 500, 150, function(p515)
				_G.Neox.AimConfig.Veil_FOV = p515
			end, {
				Increment = 1,
				Flag = "VeilFOV"
			})
			VeilCard:AddSlider("Max Dist", 50, 1000, 500, function(p516)
				_G.Neox.AimConfig.SPEAR_MaxDist = p516
			end, {
				Increment = 10,
				Flag = "SpearMaxDist"
			})
			AntiBlindSection = K_Page:CreateSection("Killer Ability", "zap")
			AntiBlindToggle = AntiBlindSection:AddToggle("Anti Blind (Flashlight)", false, function(p517)
				_G.Neox.AntiBlindEnabled = p517

				local Notify = spilled.v323.Notify
				local t97 = {
					Title = "Anti Blind"
				}

				t97.Description = p517 and "Enabled - Immune to flashlights" or "Disabled"
				t97.Duration = 3
				Notify(spilled.v323, t97)
			end, {
				Flag = "AntiBlind"
			})

			do
				do
					AntiBlindToggle:AddKeyPicker("AntiBlindKey", {
						Default = "None",
						Text = "Toggle Anti Blind",
						Mode = "Toggle",
						Callback = function(p518)
							_G.Neox.AntiBlindEnabled = p518
						end
					})
				end
			end

			CounterParryToggle = AntiBlindSection:AddToggle("Anti Parry", false, function(p519)
				ToggleCounterParry(p519)
			end)

			do
				do
					InfLungeToggle = AntiBlindSection:AddToggle("Infinite Lunge", false, function(p520)
						if p520 then
							EnableInfiniteLunge()
						else
							DisableInfiniteLunge()
						end
					end, {
						Flag = "InfiniteLunge"
					})
				end
			end

			InfLungeToggle:AddKeyPicker("InfLungeKey", {
				Default = "None",
				Text = "Toggle Infinite Lunge",
				Mode = "Toggle",
				Callback = function(p521)
					if p521 then
						EnableInfiniteLunge()
					else
						DisableInfiniteLunge()
					end
				end
			})
		end
	end

	AutoStalkToggle = AntiBlindSection:AddToggle("Auto Stalk", false, function(p522)
		ToggleAutoStalk(p522)
	end, {
		Flag = "AutoStalk"
	})
	AutoStalkToggle:AddKeyPicker("AutoStalkKey", {
		Default = "None",
		Text = "Toggle Auto Stalk",
		Mode = "Toggle",
		Callback = function(p523)
			ToggleAutoStalk(p523)
		end
	})
	AntiSlowdownToggle = AntiBlindSection:AddToggle("No Slowdown Killer", false, function(p524)
		_G.Neox.NoSlowdownEnabled = p524

		if p524 then
			local Character = spilled.LocalPlayer.Character

			if Character then
				local Humanoid = Character:FindFirstChildOfClass("Humanoid")

				if Humanoid then
					Humanoid.WalkSpeed = 16
				end
			end

			spilled.v323:Notify({
				Title = "No Slowdown Killer",
				Description = "Enabled - WalkSpeed locked to 16",
				Duration = 3
			})
		else
			spilled.v323:Notify({
				Title = "No Slowdown Killer",
				Description = "Disabled",
				Duration = 2
			})
		end
	end, {
		Flag = "NoSlowdown"
	})
	AntiSlowdownToggle:AddKeyPicker("NoSlowdownKey", {
		Default = "None",
		Text = "Toggle No Slowdown",
		Mode = "Toggle",
		Callback = function(p525)
			_G.Neox.NoSlowdownEnabled = p525

			if p525 then
				local Character = spilled.LocalPlayer.Character

				if Character then
					local Humanoid = Character:FindFirstChildOfClass("Humanoid")

					if Humanoid then
						Humanoid.WalkSpeed = 16
					end
				end
			end
		end
	})
	BypassLeapToggle = AntiBlindSection:AddToggle("Skill Hidden No CD", false, function(p526)
		_G.Neox.BypassLeapEnabled = p526

		if p526 then
			v325()
			spilled.v323:Notify({
				Title = "Skill Hidden No CD",
				Description = "Enabled - Hidden skill cooldown removed",
				Duration = 3
			})
		else
			if Connections_.LeapBypass then
				task.cancel(Connections_.LeapBypass)
				Connections_.LeapBypass = nil
			end

			spilled.v323:Notify({
				Title = "Skill Hidden No CD",
				Description = "Disabled",
				Duration = 2
			})
		end
	end, {
		Flag = "BypassSkilHidden"
	})

	do
		do
			BypassLeapToggle:AddKeyPicker("BypassLeapKey", {
				Default = "None",
				Text = "Toggle Hidden No CD",
				Mode = "Toggle",
				Callback = function(p527)
					_G.Neox.BypassLeapEnabled = p527

					if p527 then
						v325()
					elseif Connections_.LeapBypass then
						task.cancel(Connections_.LeapBypass)
						Connections_.LeapBypass = nil
					end
				end
			})
			InfAbyssalToggle = AntiBlindSection:AddToggle("Infinite Corrupt (Abyssal)", false, function(p528)
				_G.Neox.InfAbyssalEnabled = p528

				if not p528 then
					v326()
				end

				local Notify = spilled.v323.Notify
				local t98 = {
					Title = "Infinite Corrupt"
				}

				t98.Description = p528 and "Enabled - Press Q (PC) or the skill button (Mobile)" or "Disabled"
				t98.Duration = 3
				Notify(spilled.v323, t98)
			end, {
				Flag = "InfinityCorrupt"
			})
			InfAbyssalToggle:AddKeyPicker("InfAbyssalKey", {
				Default = "None",
				Text = "Toggle Infinite Corrupt",
				Mode = "Toggle",
				Callback = function(p529)
					_G.Neox.InfAbyssalEnabled = p529

					if not p529 then
						v326()
					end
				end
			})
			FlaskCard = K_Page:CreateSection("Silent Aim Flask (Cure)", "flask-conical")
			FlaskToggle = FlaskCard:AddToggle("Silent Aim Flask", false, function(p530)
				_G.Neox.KILLER_SilentAimFlask = p530

				local Notify = spilled.v323.Notify
				local t99 = {
					Title = "Silent Aim Flask"
				}

				t99.Description = p530 and "Enabled" or "Disabled"
				t99.Duration = 2
				Notify(spilled.v323, t99)
			end)
			FlaskLaserToggle = FlaskCard:AddToggle("Flask Laser", false, function(p531)
				_G.Neox.KILLER_FlaskLaser = p531

				if p531 then
					pcall(NEX_StartCureFlaskLaser)
					spilled.v323:Notify({
						Title = "Flask Laser",
						Description = "Enabled - Red laser shown",
						Duration = 2
					})
				else
					if _G.Neox.NEX_CureFlaskLaserThread then
						_G.Neox.NEX_CureFlaskLaserThread:Disconnect()
						_G.Neox.NEX_CureFlaskLaserThread = nil
					end

					if _G.Neox.NEX_CureFlaskLaserPart then
						pcall(function()
							_G.Neox.NEX_CureFlaskLaserPart:Destroy()
						end)
						_G.Neox.NEX_CureFlaskLaserPart = nil
					end

					spilled.v323:Notify({
						Title = "Flask Laser",
						Description = "Disabled",
						Duration = 2
					})
				end
			end, {
				Flag = "LaserFlask"
			})
			FlaskLaserToggle:AddKeyPicker("FlaskLaserKey", {
				Default = "None",
				Text = "Toggle Flask Laser",
				Mode = "Toggle",
				Callback = function(p532)
					_G.Neox.KILLER_FlaskLaser = p532

					if p532 then
						pcall(NEX_StartCureFlaskLaser)
					else
						if _G.Neox.NEX_CureFlaskLaserThread then
							_G.Neox.NEX_CureFlaskLaserThread:Disconnect()
							_G.Neox.NEX_CureFlaskLaserThread = nil
						end

						if _G.Neox.NEX_CureFlaskLaserPart then
							pcall(function()
								_G.Neox.NEX_CureFlaskLaserPart:Destroy()
							end)
							_G.Neox.NEX_CureFlaskLaserPart = nil
						end
					end
				end
			})
			AntiLoopingSection = K_Page:CreateSection("Anti Looping", "repeat")
			AntiLoopingToggle = AntiLoopingSection:AddToggle("Block Vault & Pallets", false, function(p533)
				_G.Neox.BlockPalletEnabled = p533

				if not p533 then
					local VaultCompleteEvent = game:GetService("ReplicatedStorage").Remotes.Window.VaultCompleteEvent
					local PalletSlideCompleteEvent = game:GetService("ReplicatedStorage").Remotes.Pallet.PalletSlideCompleteEvent
					local Map = workspace:FindFirstChild("Map")

					if Map then
						for _, descendant in pairs(Map:GetDescendants()) do
							if descendant.Name == "VaultPointInUse" then
								pcall(function()
									VaultCompleteEvent:FireServer(descendant.Parent, false)
								end)
							elseif descendant.Name == "PalletPointSlideInUse" then
								pcall(function()
									PalletSlideCompleteEvent:FireServer(descendant.Parent, false)
								end)
							end
						end
					end

					return
				end

				local VaultEvent = game:GetService("ReplicatedStorage").Remotes.Window.VaultEvent
				local PalletSlideEvent = game:GetService("ReplicatedStorage").Remotes.Pallet.PalletSlideEvent
				local Map = workspace:FindFirstChild("Map")

				if Map then
					for _, descendant in pairs(Map:GetDescendants()) do
						if descendant.Name == "VaultTrigger" then
							pcall(function()
								VaultEvent:FireServer(descendant, true)
							end)
						end

						if descendant.Name == "PalletPointSlide" and descendant:IsA("BasePart") then
							pcall(function()
								PalletSlideEvent:FireServer(descendant, true)
							end)
						end
					end
				end

				task.spawn(function()
					local Map2 = workspace:FindFirstChild("Map")

					if not Map2 then
						return
					end

					local t100 = {}

					watchPallet = function(p534)
						if p534:IsA("BasePart") and p534.Name == "PalletPoint" then
							local connection = p534:GetPropertyChangedSignal("Name"):Connect(function()
								if not _G.Neox.BlockPalletEnabled then
									return
								end

								if p534.Name == "PalletPointSlide" then
									task.wait(0.1)
									pcall(function()
										PalletSlideEvent:FireServer(p534, true)
									end)
								end
							end)

							table.insert(t100, connection)
						end
					end

					for _, descendant in pairs(Map2:GetDescendants()) do
						watchPallet(descendant)
					end

					local connection = Map2.DescendantAdded:Connect(function(descendant)
						watchPallet(descendant)
					end)

					table.insert(t100, connection)

					while _G.Neox.BlockPalletEnabled do
						task.wait(0.5)
					end

					for _, v in pairs(t100) do
						v:Disconnect()
					end

					t100 = {}
				end)
				spilled.v323:Notify({
					Title = "Anti Looping",
					Description = "Enabled!",
					Duration = 2
				})
			end)
			EspTab = spilled.v331:CreateTab("Visual", false, false)
			EspPage = EspTab:CreatePage("ESP")
			EspMasterCard = EspPage:CreateSection("ESP Settings", "eye")

			do
				EspMasterToggle = EspMasterCard:AddToggle("Enable ESP", false, function(p535)
					_G.Neox.ESPConfig.Master = p535

					if p535 then
						ForceRefreshMap()
						spilled.v323:Notify({
							Title = "ESP",
							Description = "Enabled",
							Duration = 2
						})
					else
						ClearAllESP()
						spilled.v323:Notify({
							Title = "ESP",
							Description = "Disabled",
							Duration = 2
						})
					end
				end, {
					Flag = "EnableEspMaster"
				})
			end
		end
	end

	EspMasterToggle:AddKeyPicker("EspKey", {
		Default = "None",
		Text = "ESP Key",
		Mode = "Toggle"
	})
	EspMasterCard:AddSlider("ESP Max Distance", 100, 5000, 1000, function(p536)
		_G.Neox.ESPConfig.MaxDistance = p536
	end, {
		Increment = 100,
		Flag = "EspMaxDistance"
	})

	do
		do
			PlayerToggle = EspMasterCard:AddCheckbox("Player ESP", false, function(p537)
				_G.Neox.ESPConfig.Player = p537

				if _G.Neox.ESPConfig.Master then
					if p537 then
						ScanMapESP()
					else
						ClearESP("Player")
					end
				end
			end, {
				Flag = "PlayerEsp"
			})
		end
	end

	PlayerToggle:AddColorPicker(_G.Neox.ESPColors.Player, {
		Flag = "EspPlayer_Color",
		Title = "Player ESP Color",
		Callback = function(p538)
			_G.Neox.ESPColors.Player = p538

			if _G.Neox.ESPConfig.Master then
				UpdatePlayerESP()
			end
		end
	})
end

KillerToggle = EspMasterCard:AddCheckbox("Killer ESP", false, function(p539)
	_G.Neox.ESPConfig.Killer = p539

	if _G.Neox.ESPConfig.Master then
		if p539 then
			ScanMapESP()
		else
			ClearESP("Killer")
		end
	end
end, {
	Flag = "KillerEsp"
})
KillerToggle:AddColorPicker(_G.Neox.ESPColors.Killer, {
	Flag = "EspKiller_Color",
	Title = "Killer ESP Color",
	Callback = function(p540)
		_G.Neox.ESPColors.Killer = p540

		if _G.Neox.ESPConfig.Master then
			UpdatePlayerESP()
		end
	end
})
NameToggle = EspMasterCard:AddCheckbox("ESP Name", false, function(p541)
	_G.Neox.ESPConfig.Name = p541

	if _G.Neox.ESPConfig.Master then
		ScanMapESP()
	else
		ClearAllESP()
	end
end, {
	Flag = "EspName"
})
DistToggle = EspMasterCard:AddCheckbox("ESP Distance", false, function(p542)
	_G.Neox.ESPConfig.Distance = p542

	if _G.Neox.ESPConfig.Master then
		UpdatePlayerESP()
	end
end, {
	Flag = "EspDistancw"
})
StatusToggle = EspMasterCard:AddCheckbox("ESP Status survivors", false, function(p543)
	_G.Neox.ESPConfig.Status = p543

	if _G.Neox.ESPConfig.Master then
		UpdatePlayerESP()
	end
end, {
	Flag = "EspStatus"
})

do
	IconToggle = EspMasterCard:AddCheckbox("ESP Item Icon", false, function(p544)
		_G.Neox.ESPConfig.ItemIcon = p544

		if _G.Neox.ESPConfig.Master then
			UpdatePlayerESP()
		end
	end, {
		Flag = "EspItemIcon"
	})
	WarnToggle = EspMasterCard:AddCheckbox("ESP Killer Warn", false, function(p545)
		_G.Neox.ESPConfig.KillerWarn = p545

		if not p545 then
			local HumanoidRootPart = spilled.LocalPlayer.Character and spilled.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			if HumanoidRootPart and HumanoidRootPart:FindFirstChild("KillerWarn") then
				HumanoidRootPart.KillerWarn:Destroy()
			end
		end
	end, {
		Flag = "KillerWarn"
	})
	OutlineToggle = EspMasterCard:AddCheckbox("ESP Outline Mode", false, function(p546)
		_G.Neox.ESPConfig.Outline = p546
	end, {
		Flag = "EspOutlineMode"
	})
	HookCountToggle = EspMasterCard:AddCheckbox("ESP Hook Count", false, function(p547)
		_G.Neox.ESPConfig.HookCount = p547

		if p547 then
			UpdateHookData()
			UpdatePlayerESP()
			UpdateHookUICounter()
			spilled.v323:Notify({
				Title = "Hook ESP",
				Description = "Enabled",
				Duration = 2
			})
		else
			ClearHookESP()
			ClearHookUICounter()
			UpdatePlayerESP()
			spilled.v323:Notify({
				Title = "Hook ESP",
				Description = "Disabled",
				Duration = 2
			})
		end
	end, {
		Flag = "EspHookCount"
	})
	PerfCard = EspPage:CreateSection("World Effects", "flashlight")

	do
		do
			do
				FullBrightToggle = PerfCard:AddToggle("Full Bright", false, function(p548)
					_G.Neox.FullBright = p548

					local Lighting = game:GetService("Lighting")

					if not Lighting then
						return
					end

					if p548 then
						StartLightingGuard()
						ReapplyPerformanceDelayed()
						spilled.v323:Notify({
							Title = "Full Bright",
							Description = "Enabled",
							Duration = 2
						})
					else
						Lighting.Brightness = 1
						Lighting.ClockTime = 14
						Lighting.FogEnd = 1000
						Lighting.Ambient = Color3.fromRGB(128, 128, 128)
						Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
						StopLightingGuard()
						spilled.v323:Notify({
							Title = "Full Bright",
							Description = "Disabled",
							Duration = 2
						})
					end
				end, {
					Flag = "FullBright"
				})
			end

			do
				do
					PerfCard:AddSlider("Time Of Day", 0, 24, 14, function(p549)
						_G.Neox.TimeOfDayValue = p549

						if _G.Neox.FullBright then
							local Lighting = game:GetService("Lighting")

							if Lighting then
								Lighting.ClockTime = p549
							end
						end
					end, {
						Increment = 1,
						Flag = "TimeOfDay"
					})
				end
			end

			NoFogToggle = PerfCard:AddToggle("No Fog", false, function(p550)
				_G.Neox.NoFog = p550

				if p550 then
					StartLightingGuard()
					ApplyNoFog()
					spilled.v323:Notify({
						Title = "No Fog",
						Description = "Enabled - Fog removed",
						Duration = 3
					})
				else
					local Lighting = game:GetService("Lighting")

					if Lighting then
						Lighting.FogStart = 0
						Lighting.FogEnd = 1000

						local Atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")

						if Atmosphere then
							Atmosphere.Density = 0.35
						end
					end

					StopLightingGuard()
					spilled.v323:Notify({
						Title = "No Fog",
						Description = "Disabled",
						Duration = 2
					})
				end
			end, {
				Flag = "NoFog"
			})

			do
				do
					NoShadowToggle = PerfCard:AddToggle("No Shadow", false, function(p551)
						_G.Neox.NoShadow = p551

						if p551 then
							StartLightingGuard()
							ApplyNoShadow()
							spilled.v323:Notify({
								Title = "No Shadow",
								Description = "Enabled - Shadows removed",
								Duration = 2
							})
						else
							ApplyNoShadow()
							StopLightingGuard()
							spilled.v323:Notify({
								Title = "No Shadow",
								Description = "Disabled",
								Duration = 2
							})
						end
					end, {
						Flag = "NoShadow"
					})
				end
			end

			LowGFXToggle = PerfCard:AddToggle("Remove Texture (Low GFX)", false, function(p552)
				ToggleLowGFX(p552)
			end, {
				Flag = "RemoveTexture"
			})
			LowGFXToggle:AddKeyPicker("None")
			MapCard = EspPage:CreateSection("Map ESP", "map")

			do
				GenToggle = MapCard:AddCheckbox("Generator ESP", false, function(p553)
					_G.Neox.ESPConfig.Generator = p553

					if _G.Neox.ESPConfig.Master then
						if p553 then
							ScanMapESP()
						else
							ClearESP("Generator")
						end
					end
				end, {
					Flag = "GeneratorEsp"
				})
			end
		end

		GenToggle:AddColorPicker(_G.Neox.ESPColors.Generator, {
			Flag = "Generator_Color",
			Title = "Generator Color",
			Callback = function(p554)
				_G.Neox.ESPColors.Generator = p554

				if _G.Neox.ESPConfig.Master then
					UpdateStaticESP()
				end
			end
		})
		GenNameToggle = MapCard:AddCheckbox("Generator Name & Progress", true, function(p555)
			_G.Neox.ESPConfig.GeneratorName = p555

			if _G.Neox.ESPConfig.Master then
				ScanMapESP()
			end
		end, {
			Flag = "GeneratorName"
		})
		MapCard:AddColorPicker("Gen Done Color", _G.Neox.ESPColors.GeneratorDone, {
			Flag = "GeneratorDone_Color",
			Title = "Finished Generator Color",
			Callback = function(p556)
				_G.Neox.ESPColors.GeneratorDone = p556

				if _G.Neox.ESPConfig.Master then
					UpdateStaticESP()
				end
			end
		})
		PalletToggle = MapCard:AddCheckbox("Pallet ESP", false, function(p557)
			_G.Neox.ESPConfig.Pallet = p557

			if _G.Neox.ESPConfig.Master then
				if p557 then
					ScanMapESP()
				else
					ClearESP("Pallet")
				end
			end
		end, {
			Flag = "EspPallet"
		})

		do
			do
				PalletToggle:AddColorPicker(_G.Neox.ESPColors.Pallet, {
					Flag = "Pallet_Color",
					Title = "Pallet Color",
					Callback = function(p558)
						_G.Neox.ESPColors.Pallet = p558

						if _G.Neox.ESPConfig.Master then
							UpdateStaticESP()
						end
					end
				})
			end
		end

		WindowToggle = MapCard:AddCheckbox("Window ESP", false, function(p559)
			_G.Neox.ESPConfig.Window = p559

			if _G.Neox.ESPConfig.Master then
				if p559 then
					ScanMapESP()
				else
					ClearESP("Window")
				end
			end
		end, {
			Flag = "EspWindow"
		})
	end

	WindowToggle:AddColorPicker(_G.Neox.ESPColors.Window, {
		Flag = "Window_Color",
		Title = "Window Color",
		Callback = function(p560)
			_G.Neox.ESPColors.Window = p560

			if _G.Neox.ESPConfig.Master then
				UpdateStaticESP()
			end
		end
	})
	HookToggle = MapCard:AddCheckbox("Hook ESP", false, function(p561)
		_G.Neox.ESPConfig.Hook = p561

		if _G.Neox.ESPConfig.Master then
			if p561 then
				ScanMapESP()
			else
				ClearESP("Hook")
			end
		end
	end, {
		Flag = "HookEsp"
	})

	do
		HookToggle:AddColorPicker(_G.Neox.ESPColors.Hook, {
			Flag = "Hook_Color",
			Title = "Hook Color",
			Callback = function(p562)
				_G.Neox.ESPColors.Hook = p562

				if _G.Neox.ESPConfig.Master then
					UpdateStaticESP()
				end
			end
		})
		GateToggle = MapCard:AddCheckbox("Gate ESP", false, function(p563)
			_G.Neox.ESPConfig.Gate = p563

			if _G.Neox.ESPConfig.Master then
				if p563 then
					ScanMapESP()
				else
					ClearESP("Gate")
				end
			end
		end, {
			Flag = "GateEsp"
		})
		GateToggle:AddColorPicker(_G.Neox.ESPColors.Gate, {
			Flag = "Gate_Color",
			Title = "Gate Color",
			Callback = function(p564)
				_G.Neox.ESPColors.Gate = p564

				if _G.Neox.ESPConfig.Master then
					UpdateStaticESP()
				end
			end
		})

		do
			SCPToggle = MapCard:AddCheckbox("SCP ESP", false, function(p565)
				_G.Neox.ESPConfig.SCP = p565

				if _G.Neox.ESPConfig.Master then
					if p565 then
						ScanMapESP()
					else
						ClearESP("SCP")
					end
				end
			end, {
				Flag = "EspScp"
			})
		end
	end

	SCPToggle:AddColorPicker(_G.Neox.ESPColors.SCP, {
		Flag = "ScpEsp_Color",
		Title = "SCP Color",
		Callback = function(p566)
			_G.Neox.ESPColors.SCP = p566

			if _G.Neox.ESPConfig.Master then
				UpdateSCPESP()
			end
		end
	})

	do
		do
			MapCard:AddButton("Refresh Map", function()
				ForceRefreshMap()
				spilled.v323:Notify({
					Title = "Map",
					Description = "Refreshed!",
					Duration = 2
				})
			end)
		end
	end

	NextKillerCard = EspPage:CreateSection("Information", "info")
	NextKillerToggle = NextKillerCard:AddToggle("Next Killer Display", false, function(p567)
		v1554(p567)
	end, {
		Flag = "NextKillerDisplay"
	})
	MapPredictToggle = NextKillerCard:AddToggle("Next Map Prediction", false, function(p568)
		v1555(p568)
	end, {
		Flag = "NextMapPredict"
	})
	KillerPerksToggle = NextKillerCard:AddToggle("Killer Perks Display", false, function(p569)
		v1556(p569)
	end, {
		Flag = "KillerPerkDisplay"
	})

	do
		do
			StunToggle = NextKillerCard:AddToggle("Killer Stun Indicator", false, function(p570)
				v1557(p570)
			end, {
				Flag = "KillerStunIndicator"
			})
		end
	end

	SpectatorToggle = NextKillerCard:AddToggle("Spectator info", false, function(p571)
		spilled.v1201(p571)
	end, {
		Flag = "SpectatorInfo"
	})
	TeleportTab = spilled.v331:CreateTab("Teleport", false, false)
	T_Page = TeleportTab:CreatePage("Teleport")
	TeleportMapCard = T_Page:CreateSection("Teleport Map", "map")
	TeleportMapCard:AddButton("Refresh Map Cache", function()
		spilled.v1156()
		_G.Neox.Teleport.GenIndex = 1
		_G.Neox.Teleport.HookIndex = 1
		_G.Neox.Teleport.GateIndex = 1
		_G.Neox.Teleport.PalletIndex = 1
		_G.Neox.Teleport.WindowIndex = 1
		spilled.v323:Notify({
			Title = "Refresh",
			Description = "Map cache refreshed!",
			Duration = 2
		})
	end)

	do
		TeleportMapCard:AddButton("Teleport To Generator", function()
			if #spilled.t48.Generators == 0 then
				spilled.v1156()
			end

			if _G.Neox.Teleport.GenIndex > #spilled.t48.Generators then
				_G.Neox.Teleport.GenIndex = 1
			end

			local v2576 = spilled.t48.Generators[_G.Neox.Teleport.GenIndex]

			if v2576 and v2576.part then
				spilled.v1166(v2576.part)
				spilled.v323:Notify({
					Title = "TP Generator",
					Description = "Generator " .. _G.Neox.Teleport.GenIndex,
					Duration = 1.2
				})
			else
				spilled.v323:Notify({
					Title = "TP Generator",
					Description = "Generator not found!",
					Duration = 2
				})
			end

			_G.Neox.Teleport.GenIndex += 1
		end)
	end
end

TeleportMapCard:AddButton("Teleport To Hook", function()
	if #spilled.t48.Hooks == 0 then
		spilled.v1156()
	end

	if _G.Neox.Teleport.HookIndex > #spilled.t48.Hooks then
		_G.Neox.Teleport.HookIndex = 1
	end

	local v2577 = spilled.t48.Hooks[_G.Neox.Teleport.HookIndex]
	local HookPoint = v2577

	if v2577 then
		HookPoint = v2577:FindFirstChild("HookPoint") or v2577:FindFirstChildWhichIsA("BasePart")
	end

	if HookPoint then
		spilled.v1166(HookPoint)
		spilled.v323:Notify({
			Title = "TP Hook",
			Description = "Hook " .. _G.Neox.Teleport.HookIndex,
			Duration = 1.2
		})
	end

	_G.Neox.Teleport.HookIndex += 1
end)
TeleportMapCard:AddButton("Teleport To Gate", function()
	if #spilled.t48.Gates == 0 then
		spilled.v1156()
	end

	if _G.Neox.Teleport.GateIndex > #spilled.t48.Gates then
		_G.Neox.Teleport.GateIndex = 1
	end

	local v2579 = spilled.t48.Gates[_G.Neox.Teleport.GateIndex]
	local BasePart = v2579 and v2579:FindFirstChildWhichIsA("BasePart")

	if BasePart then
		spilled.v1166(BasePart)
		spilled.v323:Notify({
			Title = "TP Gate",
			Description = "Gate " .. _G.Neox.Teleport.GateIndex,
			Duration = 1.2
		})
	end

	_G.Neox.Teleport.GateIndex += 1
end)
TeleportMapCard:AddButton("Teleport To Pallet", function()
	if #spilled.t48.Pallets == 0 then
		spilled.v1156()
	end

	if _G.Neox.Teleport.PalletIndex > #spilled.t48.Pallets then
		_G.Neox.Teleport.PalletIndex = 1
	end

	local v2581 = spilled.t48.Pallets[_G.Neox.Teleport.PalletIndex]
	local PrimaryPartPallet = v2581

	if v2581 then
		PrimaryPartPallet = v2581:FindFirstChild("PrimaryPartPallet") or v2581:FindFirstChildWhichIsA("BasePart")
	end

	if PrimaryPartPallet then
		spilled.v1166(PrimaryPartPallet)
		spilled.v323:Notify({
			Title = "TP Pallet",
			Description = "Pallet " .. _G.Neox.Teleport.PalletIndex,
			Duration = 1.2
		})
	end

	_G.Neox.Teleport.PalletIndex += 1
end)

do
	TeleportMapCard:AddButton("Teleport To Window", function()
		if #spilled.t48.Windows == 0 then
			spilled.v1156()
		end

		if _G.Neox.Teleport.WindowIndex > #spilled.t48.Windows then
			_G.Neox.Teleport.WindowIndex = 1
		end

		local v2583 = spilled.t48.Windows[_G.Neox.Teleport.WindowIndex]
		local Bottom = v2583

		if v2583 then
			Bottom = v2583:FindFirstChild("Bottom") or v2583:FindFirstChildWhichIsA("BasePart")
		end

		if Bottom then
			spilled.v1166(Bottom)
			spilled.v323:Notify({
				Title = "TP Window",
				Description = "Window " .. _G.Neox.Teleport.WindowIndex,
				Duration = 1.2
			})
		end

		_G.Neox.Teleport.WindowIndex += 1
	end)
	PlayerCard = T_Page:CreateSection("Teleport Player", "users")

	local u2585
	local t101 = {}

	local function v2587()
		t101 = {}

		for _, player in pairs(spilled.Players:GetPlayers()) do
			if player ~= spilled.LocalPlayer and player.Character then
				table.insert(t101, player.Name)
			end
		end

		table.sort(t101)
	end

	do
		do
			v2587()
			PlayerDropdown = PlayerCard:AddDropdown("Select Player", t101, false, function(p572)
				u2585 = p572
			end)

			do
				do
					PlayerCard:AddButton("Refresh Player List", function()
						v2587()
						pcall(function()
							if PlayerDropdown.Refresh then
								PlayerDropdown:Refresh(t101)
							elseif PlayerDropdown.SetValues then
								PlayerDropdown:SetValues(t101)
							elseif PlayerDropdown.SetOptions then
								PlayerDropdown:SetOptions(t101)
							elseif PlayerDropdown.Update then
								PlayerDropdown:Update(t101)
							end
						end)
						spilled.v323:Notify({
							Title = "Refresh",
							Description = "Player list refreshed! (" .. #t101 .. " player)",
							Duration = 2
						})
					end)
				end
			end

			spilled.Players.PlayerAdded:Connect(function()
				task.wait(0.3)
				v2587()
				pcall(function()
					if PlayerDropdown.Refresh then
						PlayerDropdown:Refresh(t101)
					end
				end)
			end)

			do
				spilled.Players.PlayerRemoving:Connect(function()
					task.wait(0.1)
					v2587()
					pcall(function()
						if PlayerDropdown.Refresh then
							PlayerDropdown:Refresh(t101)
						end
					end)
				end)
			end
		end
	end

	PlayerCard:AddButton("Teleport To Player", function()
		if not u2585 or u2585 == "" then
			spilled.v323:Notify({
				Title = "Error",
				Description = "Select a player first!",
				Duration = 3
			})

			return
		end

		local v2590 = spilled.Players:FindFirstChild(u2585)

		if v2590 and v2590.Character then
			if v2590.Character:FindFirstChild("HumanoidRootPart") then
				local Character = spilled.LocalPlayer.Character

				if Character and Character:FindFirstChild("HumanoidRootPart") then
					Character.HumanoidRootPart.CFrame = v2590.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
					spilled.v323:Notify({
						Title = "Teleport",
						Description = "To " .. u2585,
						Duration = 2
					})
				end
			else
				spilled.v323:Notify({
					Title = "Error",
					Description = "Invalid target!",
					Duration = 2
				})
			end
		else
			spilled.v323:Notify({
				Title = "Error",
				Description = "Invalid target!",
				Duration = 2
			})

			return
		end
	end)
end

spilled.v323.NX.Engine.late()
spilled.v323.NX.State = _G.Neox
spilled.v323:Finish()
task.spawn(function()
	task.wait(2)
	spilled.v1156()
end)
spilled.LocalPlayer.CharacterAdded:Connect(function()
	_G.Neox.State.busy = false
	_G.Neox.State.RandomMode_IsNormal = false

	if _G.Neox.Auto.SkillCheck then
		task.wait(1)
		spilled.v1260()
	end
end)
spilled.LocalPlayer.CharacterAdded:Connect(function()
	task.wait(1.5)

	if _G.Neox.NoSlowdownEnabled then
		local Character = spilled.LocalPlayer.Character

		if Character then
			local Humanoid = Character:FindFirstChildOfClass("Humanoid")

			if Humanoid then
				Humanoid.WalkSpeed = 16
			end
		end
	end
end)
spilled.LocalPlayer.CharacterAdded:Connect(function()
	task.wait(1.5)

	if _G.Neox.BypassLeapEnabled then
		v325()
	end
end)
spilled.UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end

	if input.UserInputType == Enum.UserInputType.MouseButton2 and _G.Neox.Config.Surv_Aimbot_Enabled and GetRole() == "Survivor" then
		_G.Neox.isAimbotHolding = true
		_G.Neox.lockedAimbotTarget = getBestAimbotTarget()
	end
end)

do
	spilled.UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton2 then
			_G.Neox.isAimbotHolding = false
			_G.Neox.lockedAimbotTarget = nil

			if _G.Neox.survivorAimbotHighlight then
				_G.Neox.survivorAimbotHighlight.Parent = nil
			end
		end
	end)

	do
		task.spawn(function()
			while _G.Neox.ScriptAlive do
				task.wait(1)

				if not _G.Neox.ScriptAlive then
					break
				end

				if _G.Neox.Config.Surv_Aimbot_Enabled and GetRole() == "Survivor" and spilled.UserInputService.TouchEnabled then
					local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")

					if PlayerGui then
						local SurvivorMob = PlayerGui:FindFirstChild("Survivor-mob")

						if SurvivorMob then
							local Controls = SurvivorMob:FindFirstChild("Controls")

							if Controls then
								local attack = Controls:FindFirstChild("attack") or Controls:FindFirstChild("Gui-mob")

								if attack and attack.Visible then
									if not _G.Neox.isAimbotHolding then
										_G.Neox.isAimbotHolding = true
										_G.Neox.lockedAimbotTarget = getBestAimbotTarget()
									end
								elseif _G.Neox.isAimbotHolding then
									_G.Neox.isAimbotHolding = false
									_G.Neox.lockedAimbotTarget = nil

									if _G.Neox.survivorAimbotHighlight then
										_G.Neox.survivorAimbotHighlight.Parent = nil
									end
								end
							end
						end
					end
				elseif _G.Neox.isAimbotHolding and spilled.UserInputService.TouchEnabled then
					_G.Neox.isAimbotHolding = false
					_G.Neox.lockedAimbotTarget = nil

					if _G.Neox.survivorAimbotHighlight then
						_G.Neox.survivorAimbotHighlight.Parent = nil
					end
				end
			end
		end)
	end
end

local u2598

do
	spilled.UserInputService.InputBegan:Connect(function(input, gameProcessed)
		local v2599 = input.UserInputType == Enum.UserInputType.Touch
		local v2600 = GetRole()

		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			if gameProcessed then
				return
			end

			if v2600 == "Killer" and _G.Neox.Config.Killer_Aimbot_Enabled then
				_G.Neox.lockedKillerAimbotTarget = getBestKillerAimbotTarget()

				if _G.Neox.lockedKillerAimbotTarget then
					_G.Neox.isKillerAimbotHolding = true
				end
			end
		end

		if v2599 and v2600 == "Killer" and _G.Neox.Config.Killer_Aimbot_Enabled then
			local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")
			local v2602

			if PlayerGui then
				for _, child in pairs(PlayerGui:GetChildren()) do
					if string.sub(child.Name, -4) == "-mob" and child.Name ~= "Survivor-mob" then
						v2602 = child

						break
					end
				end
			end

			local attack = v2602 and v2602:FindFirstChild("Controls") and v2602.Controls:FindFirstChild("attack")

			if attack and attack.Visible then
				local Position = input.Position
				local AbsolutePosition = attack.AbsolutePosition
				local AbsoluteSize = attack.AbsoluteSize

				if AbsolutePosition.X <= Position.X and Position.X <= AbsolutePosition.X + AbsoluteSize.X and AbsolutePosition.Y <= Position.Y and Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y then
					_G.Neox.lockedKillerAimbotTarget = getBestKillerAimbotTarget()

					if _G.Neox.lockedKillerAimbotTarget then
						_G.Neox.isKillerAimbotHolding = true
						u2598 = input
					end
				end
			end
		end
	end)
end

do
	spilled.UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			_G.Neox.isKillerAimbotHolding = false
			_G.Neox.lockedKillerAimbotTarget = nil

			if _G.Neox.killerAimbotHighlight then
				_G.Neox.killerAimbotHighlight.Parent = nil
			end
		end

		if input.UserInputType == Enum.UserInputType.Touch and input == u2598 then
			_G.Neox.isKillerAimbotHolding = false
			_G.Neox.lockedKillerAimbotTarget = nil
			u2598 = nil

			if _G.Neox.killerAimbotHighlight then
				_G.Neox.killerAimbotHighlight.Parent = nil
			end
		end
	end)
end

spilled.LocalPlayer.CharacterAdded:Connect(function()
	task.wait(1.5)
	ReapplyPerformanceDelayed()
end)
workspace.ChildAdded:Connect(function(child)
	if child.Name == "Map" then
		task.wait(1)
		ReapplyPerformanceDelayed()
	end
end)
task.spawn(function()
	task.wait(2)
	ReapplyPerformanceDelayed()
end)