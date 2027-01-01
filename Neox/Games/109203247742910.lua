local v1
local v2
local vector3
local v4
local v5
local v6
local v7
local v8
local State
local u10
local v11
local v12
local v13
local v14
local v15
local v16
local v17
local v18
local v19
local v20
local LocalPlayer
local NeoxHubSwingForEggs
local v23
local v24
local thread
local v26
local v27
local v28
local v29
local v30
local v31
local v32
local v33
local v34
local v35
local v36
local v37
local v38
local v39
local v40
local CoreGui
local v42
local v43
local v44
local v45
local v46
local v47
local v48
local v49
local v50
local v51
local v52
local v53
local v54
local v55
local v56

local function setEnabled(p1)
	if p1 then
		v51(v5, v49)
	else
		v13(v5)
	end
end
local function v58()
	local attribute = LocalPlayer:GetAttribute("EquippedTreadmill")

	if type(attribute) ~= "string" then
		local GetEquippedTreadmill, v61 = v32("GetEquippedTreadmill")

		attribute = GetEquippedTreadmill and type(v61) == "string" and v61 or nil
	end

	local v62 = v16()
	local v63 = attribute == nil

	for _, v in ipairs(v62) do
		if v63 then
			return v
		end

		if v.Name == attribute then
			v63 = true
		end
	end

	return nil
end
local function setMode(p2)
	v35.mode = p2 == "Equipped" and "Equipped" or "Inventory"
end
local function setEnabled2(p3)
	if p3 then
		v51(v35, v28)
	else
		v13(v35)
	end
end
local function v68()
	local v69 = v30()

	if not v69 then
		return
	end

	local v70 = v36()
	local targets = v18.targets
	local v72 = next(targets) ~= nil

	for _, v in ipairs(v48()) do
		if not v11() or v18.stopped then
			break
		end

		local v75 = v69[v.Name] ~= true and v.Price > 0

		if v75 then
			v75 = not v72 or targets[v.Name]
		end

		if v75 and v.Price <= v70 then
			local SuitShopAction, v77 = v32("SuitShopAction", "Buy", v.Name)

			if SuitShopAction and v77 then
				v15("Bought " .. v.Name)
				u10("Bought " .. v.Name)
				v70 = v36()
				task.wait(0.4)
			end
		end
	end
end
local function v78(p4, p5)
	local Events = v37:FindFirstChild("Events")
	local v80 = Events
	local v81

	if v80 then
		v80 = Events:FindFirstChild(p4)
		v81 = v80
	else
		v81 = v80
	end

	if v80 and v81:IsA(p5) then
		return v81
	end

	return nil
end
local function v82()
	local t1 = {}

	for _, v in ipairs(v48()) do
		table.insert(t1, v.Name)
	end

	return t1
end
local function v86()
	local GetIndexData, v88 = v32("GetIndexData")
	local v89 = not GetIndexData
	local n1

	if v89 then
		n1 = 1
	else
		n1 = 0
	end

	local v91 = 367 * n1 + 1700 * (1 - n1)
	local v92 = 3916 * n1 + 430 * (1 - n1)

	if (v91 * 2970 + v92 * 827 + v91 * v92) % 16777213 ~= 5765694 then
		v89 = type(v88) ~= "table"
	end

	if v89 then
		return
	end

	local IndexRewardAction, v94 = v32("IndexRewardAction", "GetClaims")

	if not IndexRewardAction or type(v94) ~= "table" then
		v94 = {}
	end

	local AnimalConfigurations = v38("AnimalConfigurations")
	local Animals = AnimalConfigurations and type(AnimalConfigurations.Animals) == "table" and AnimalConfigurations.Animals or nil

	if not Animals then
		return
	end

	local n2 = 0

	for k, v in pairs(v88) do
		if not v11() or v34.stopped then
			break
		end

		if v == true and v94[k] ~= true and Animals[k] then
			local IndexRewardAction2, v101 = v32("IndexRewardAction", "Claim", k)

			if IndexRewardAction2 and type(v101) == "table" and v101.Success then
				n2 += 1
				task.wait(0.2)
			end
		end
	end

	if n2 > 0 then
		v15("Claimed " .. n2 .. " index reward" .. (n2 == 1 and "" or "s"))
		u10("Claimed " .. n2 .. " index reward" .. (n2 == 1 and "" or "s"))
	end
end

local setEnabled3, v103, v104, v105, v106, v107, setDelay, setDelay2, v110, v111
local setEnabled4, v113, v114, v115, v116, setZones, setDelay3, setEnabled5, v120, v121
local setEnabled6, v123, v124, v125, v126, v127, v128, v129, v130, v131
local v132, setDelay4, v134, setRarities, v136, v137, v138, v139, setEnabled7, v141
local setEnabled8, v143, setMinimum, setRarities2, v146, v147, v148, v149, v150, v151
local setTeleport, v153, setTargets, setDelay5

do
	setEnabled3 = function(p6)
		if p6 then
			v51(v54, v46)
		else
			v13(v54)
		end
	end
	v103 = function()
		return not NeoxHubSwingForEggs.Unloaded
	end
	v104 = function()
		return v42:FindFirstChild("Plot_" .. LocalPlayer.Name)
	end
	v105 = function(p7)
		local Shell = p7:FindFirstChild("Shell")
		local ProximityPrompt = Shell and Shell:FindFirstChildWhichIsA("ProximityPrompt") or nil
		local v158 = ProximityPrompt

		if ProximityPrompt and v158.Enabled and v158.ActionText == "Hatch" then
			return true
		end

		local v159 = v29(p7)

		if not v159 then
			return false
		end

		local v160 = tonumber(p7:GetAttribute("HatchStartTime")) or 0

		return v42:GetServerTimeNow() - v160 >= v159
	end
	v106 = function()
		v13(v5)

		if v5.EndFloat then
			pcall(v5.EndFloat)
		end

		v13(v1)
		v13(v54)
		v13(v4)
		v13(v34)
		v13(v18)
		v13(v35)
		v13(v23)
		v13(v19)
	end
	v107 = function()
		local SuitConfigurations = v38("SuitConfigurations")
		local v162 = not SuitConfigurations
		local t2 = {}

		if v162 or type(SuitConfigurations.Suits) ~= "table" then
			return t2
		end

		for _, suit in ipairs(SuitConfigurations.Suits) do
			if type(suit) == "table" and type(suit.Name) == "string" then
				table.insert(t2, {
					Name = suit.Name,
					Price = tonumber(suit.Price) or 0
				})
			end
		end

		table.sort(t2, function(p8, p9)
			return p8.Price < p9.Price
		end)

		return t2
	end
	setDelay = function(p10)
		v1.interval = math.max(tonumber(p10) or 2, 0.5)
	end
	setDelay2 = function(p11)
		v35.interval = math.max(tonumber(p11) or 30, 1)
	end
	v110 = function()
		local PlotConfigurations = v38("PlotConfigurations")

		return tonumber(PlotConfigurations and PlotConfigurations.MaxEggsOnPlot) or 30
	end
	v111 = function(p12, p13)
		local Eggs = v42:FindFirstChild("Eggs")
		local t3 = {}

		if not Eggs then
			return t3
		end

		local v169 = p12 and next(p12) ~= nil
		local v170 = p13 and next(p13) ~= nil

		for _, child in ipairs(Eggs:GetChildren()) do
			local isFolder = child:IsA("Folder")

			if isFolder then
				isFolder = not v169 or p12[child.Name]
			end

			if isFolder then
				for _, child2 in ipairs(child:GetChildren()) do
					local SpawnedEgg = child2:FindFirstChild("SpawnedEgg")
					local v177 = SpawnedEgg and v24(SpawnedEgg) or nil
					local v178 = v177

					if v177 and v178.Enabled then
						local attribute = SpawnedEgg:GetAttribute("EggName")
						local v180 = v20(attribute)
						local v181 = not v170

						if not v181 then
							v181 = v180 and p13[v180]
						end

						if v181 then
							local v182 = v2(SpawnedEgg)

							if v182 then
								table.insert(t3, {
									Model = SpawnedEgg,
									Prompt = v178,
									Position = v182,
									Name = tostring(attribute or "Egg"),
									Rarity = v180
								})
							end
						end
					end
				end
			end
		end

		return t3
	end
	setEnabled4 = function(p14)
		if p14 then
			v51(v34, v40)
		else
			v13(v34)
		end
	end
	v113 = function(p15)
		local v183 = v8()
		local Position = v183 and v183.Position or Vector3.zero
		local v185
		local v186

		for _, v in ipairs(p15) do
			local Magnitude = (v.Position - Position).Magnitude

			if not v186 or Magnitude < v186 then
				v185 = v
				v186 = Magnitude
			end
		end

		return v185, v186 or 0
	end
	v114 = function()
		while v11() do
			pcall(v47, true)
			task.wait(15)
		end
	end
	v115 = function()
		local SuitShopAction, v191 = v32("SuitShopAction", "GetData")

		if SuitShopAction and type(v191) == "table" and type(v191.Owned) == "table" then
			return v191.Owned
		end

		return nil
	end
	v116 = function(p16)
		local EggHatch = p16 or v6()

		EggHatch = EggHatch and EggHatch:FindFirstChild("EggHatch")

		local v193 = EggHatch

		if EggHatch and v193:IsA("BasePart") then
			return v193
		end

		return nil
	end
	setZones = function(p17, p18)
		local zones = {}

		for k in pairs(v31(p17)) do
			zones[p18 and p18[k] or k] = true
		end

		v5.zones = zones
	end
	setDelay3 = function(p19)
		v4.interval = math.max(tonumber(p19) or 12, 10)
	end
	setEnabled5 = function(p20)
		if p20 then
			v51(v1, v26)
		else
			v13(v1)
		end
	end
	v120 = function(p21)
		if not p21 then
			return nil
		end

		local PromptAnchor = p21:FindFirstChild("PromptAnchor", true)

		return PromptAnchor and PromptAnchor:FindFirstChildWhichIsA("ProximityPrompt") or nil
	end
	v121 = function()
		local v197 = v14()
		local n3 = 0

		for _, v in ipairs(v197) do
			if not v11() or v54.stopped then
				break
			end

			if v.Parent and v56(v) and v52("RequestHatch", v) then
				n3 += 1
				task.wait(0.35)
			end
		end

		if n3 > 0 then
			u10("Hatched " .. n3 .. " egg" .. (n3 == 1 and "" or "s"))
		end
	end
	setEnabled6 = function(p22)
		if p22 then
			v51(v19, v17)
		else
			v13(v19)
		end
	end
	v123 = function(p23)
		p23.stopped = true
		p23.generation = (p23.generation or 0) + 1
	end

	local function v201()
		return CoreGui
	end

	v124 = function()
		if coroutine.status(thread) ~= "dead" then
			pcall(task.cancel, thread)
		end
	end
	v125 = function()
		local Character = LocalPlayer.Character

		return Character ~= nil and Character:GetAttribute("CarryingEgg") == true
	end
	v126 = function(p24)
		local EggConfigurations = v38("EggConfigurations")
		local v204 = type(p24) ~= "string" or not EggConfigurations
		local n4

		if v204 then
			n4 = 1
		else
			n4 = 0
		end

		local v206 = 2139 * n4 + 2878 * (1 - n4)
		local v207 = 1196 * n4 + 2018 * (1 - n4)

		if (v206 * 3841 + v207 * 3519 + v206 * v207) % 16777213 ~= 14982867 then
			v204 = type(EggConfigurations.EggDrops) ~= "table"
		end

		if v204 then
			return false
		end

		return EggConfigurations.EggDrops[p24] ~= nil
	end
	v127 = function()
		local Character = LocalPlayer.Character

		return Character and Character:FindFirstChild("HumanoidRootPart") or nil
	end
	v128 = function()
		local v209 = v7()

		if not v209 then
			u10("Treadmill is fully upgraded")

			return
		end

		if v36() < v209.Price then
			return
		end

		local RequestTreadmillUpgrade, v211 = v32("RequestTreadmillUpgrade")

		RequestTreadmillUpgrade = RequestTreadmillUpgrade and type(v211) == "table"

		if RequestTreadmillUpgrade and v211.Success then
			v15("Upgraded to " .. v209.Name)
			u10("Upgraded to " .. v209.Name)
		end
	end
	v129 = function()
		local TreadmillConfigurations = v38("TreadmillConfigurations")
		local v213 = not TreadmillConfigurations
		local t4 = {}

		v213 = v213 or type(TreadmillConfigurations.Treadmills) ~= "table"

		if v213 then
			return t4
		end

		for k, treadmill in pairs(TreadmillConfigurations.Treadmills) do
			if type(treadmill) == "table" and tonumber(treadmill.Price) then
				table.insert(t4, {
					Name = k,
					Price = tonumber(treadmill.Price)
				})
			end
		end

		table.sort(t4, function(p25, p26)
			return p25.Price < p26.Price
		end)

		return t4
	end
	v130 = function(p27)
		local v217 = tonumber(p27:GetAttribute("HatchTimeOverride"))

		if v217 then
			return v217
		end

		local EggConfigurations = v38("EggConfigurations")
		local EggSizeSystem = v38("EggSizeSystem")
		local GlobalEvents = v38("GlobalEvents")
		local v221 = not EggConfigurations
		local n5

		if v221 then
			n5 = 1
		else
			n5 = 0
		end

		local v223 = 449 * n5 + 3804 * (1 - n5)
		local v224 = 2814 * n5 + 1686 * (1 - n5)

		if (v223 * 3637 + v224 * 1204 + v223 * v224) % 16777213 ~= 6284555 then
			v221 = not EggSizeSystem
		end

		local n6

		if v221 then
			n6 = 1
		else
			n6 = 0
		end

		local v226 = 846 * n6 + 4025 * (1 - n6)
		local v227 = 1051 * n6 + 2652 * (1 - n6)

		if (v226 * 1836 + v227 * 1121 + v226 * v227) % 16777213 ~= 3620573 then
			v221 = not v53(EggSizeSystem.GetHatchTime)
		end

		if v221 then
			return nil
		end

		local v228 = type(EggConfigurations.EggSettings) == "table" and EggConfigurations.EggSettings[p27:GetAttribute("OriginalName")] or nil
		local ok, result = pcall(EggSizeSystem.GetHatchTime, tonumber(v228 and v228.HatchTime) or 5, p27:GetAttribute("EggSize") or "Normal")

		if not ok or not tonumber(result) then
			return nil
		end

		local v231 = GlobalEvents
		local n7 = 1

		if v231 and v53(GlobalEvents.GetHatchMultiplier) then
			local ok2, result2 = pcall(GlobalEvents.GetHatchMultiplier)

			if ok2 and tonumber(result2) and tonumber(result2) > 0 then
				n7 = tonumber(result2)
			end
		end

		return tonumber(result) / n7
	end
	v131 = function()
		local PlotConfigurations = v38("PlotConfigurations")
		local v236 = v47(true)

		if v236 <= 0 then
			return
		end

		local v237 = tonumber(PlotConfigurations and PlotConfigurations.MaxSlots) or 0

		if v237 > 0 and v237 <= v236 then
			u10("Pet slots are maxed out")

			return
		end

		local v238

		if PlotConfigurations and type(PlotConfigurations.Upgrades) == "table" then
			v238 = tonumber(PlotConfigurations.Upgrades[v236 + 1])
		end

		if v238 and v36() < v238 then
			return
		end

		local RequestPlotUpgrade, v240 = v32("RequestPlotUpgrade")

		if RequestPlotUpgrade and type(v240) == "table" and v240.Success then
			v47(true)
			v15("Unlocked pet slot " .. tostring(v236 + 1))
			u10("Unlocked pet slot " .. tostring(v236 + 1))
		end
	end
	v132 = function(p28)
		local v241 = v43[p28]

		if v241 ~= nil then
			if v241 == false then
				return nil
			end

			return v241
		end

		local Modules = v37:FindFirstChild("Modules")
		local v243 = Modules and Modules:FindFirstChild(p28)

		if not v243 or not v243:IsA("ModuleScript") then
			v43[p28] = false

			return nil
		end

		local ok, result = pcall(require, v243)

		if not ok or type(result) ~= "table" then
			v43[p28] = false

			return nil
		end

		v43[p28] = result

		return result
	end
	setDelay4 = function(p29)
		local v246 = tonumber(p29)
		local n8

		if v246 then
			n8 = 1
		else
			n8 = 0
		end

		local v248 = 2316 * n8 + 644 * (1 - n8)
		local v249 = 3283 * n8 + 706 * (1 - n8)

		if (v248 * 1944 + v249 * 344 + v248 * v249) % 16777213 ~= 13235084 then
			v246 = 0.6
		end

		v5.interval = math.max(v246, 0.1)
	end
	v134 = function(p30)
		local t5 = {}

		if type(p30) == "table" then
			for k, v in pairs(p30) do
				if v == true and type(k) == "string" then
					t5[k] = true
				elseif type(v) == "string" then
					t5[v] = true
				end
			end
		end

		return t5
	end
	setRarities = function(p31)
		v1.rarities = v31(p31)
	end
	v136 = function(p32)
		if p32 then
			if p32:IsA("ProximityPrompt") and p32.Enabled then
				if v53(fireproximityprompt) then
					return (pcall(fireproximityprompt, p32))
				end

				return false
			end
		end

		return false
	end
	v137 = function()
		if not v12() then
			return false
		end

		u10("Delivering the egg")

		local n9

		if v44(vector3, 0) then
			n9 = 0
		else
			n9 = 1
		end

		if n9 == 1 then
			return false
		end

		local v254 = os.clock() + 4

		while v11() and v12() and os.clock() < v254 do
			v44(vector3, 0)
			task.wait(0.2)
		end

		return not v12()
	end
	v138 = function(p33)
		return type(p33) == "function"
	end
	v139 = function(p34)
		if typeof(cloneref) == "function" and typeof(p34) == "Instance" then
			return cloneref(p34)
		end

		return p34
	end
	setEnabled7 = function(p35)
		if p35 then
			v51(v4, v50)
		else
			v13(v4)
		end
	end
	v141 = function(p36)
		local v255 = tonumber(State.CapacityStamp)
		local v256 = not p36

		if v256 ~= false then
			local PlotCapacity = State.PlotCapacity
			local n10

			if PlotCapacity then
				n10 = 1
			else
				n10 = 0
			end

			local v259 = 2430 * n10 + 156 * (1 - n10)
			local v260 = 3069 * n10 + 2526 * (1 - n10)

			if (v259 * 2441 + v260 * 2942 + v259 * v260) % 16777213 ~= 5641085 then
				PlotCapacity = 0
			end

			v256 = PlotCapacity > 0
		end

		if v256 and v255 and os.clock() - v255 < 20 then
			return State.PlotCapacity
		end

		local GetPlotCapacity, v262 = v32("GetPlotCapacity")
		local v263 = v262

		if GetPlotCapacity and tonumber(v263) then
			State.PlotCapacity = tonumber(v263)
			State.CapacityStamp = os.clock()
		end

		return State.PlotCapacity or 0
	end
	setEnabled8 = function(p37)
		if p37 then
			v51(v18, v27)
		else
			v13(v18)
		end
	end
	v143 = function(p38)
		local v264 = v39(p38)
		local t6 = {}
		local t7 = {}

		if not v264 then
			return t6, t7
		end

		for _, child in ipairs(v264:GetChildren()) do
			if child:IsA("Model") then
				if child:GetAttribute("IsEgg") == true then
					table.insert(t6, child)
				elseif child:GetAttribute("ItemUUID") then
					table.insert(t7, child)
				end
			end
		end

		return t6, t7
	end
	setMinimum = function(p39)
		v35.minimum = math.max(math.floor(tonumber(p39) or 1), 1)
	end
	setRarities2 = function(p40)
		v5.rarities = v31(p40)
	end
	v146 = function(p41)
		local v269 = p41 == ""
		local v270 = type(p41) ~= "string"
		local n11

		if v270 then
			n11 = 1
		else
			n11 = 0
		end

		local v272 = 199 * n11 + 1646 * (1 - n11)
		local v273 = 1890 * n11 + 331 * (1 - n11)

		if (v272 * 3336 + v273 * 3485 + v272 * v273) % 16777213 ~= 7626624 then
			v270 = v269
		end

		if v270 then
			return nil
		end

		local AnimalConfigurations = v38("AnimalConfigurations")
		local Animals = AnimalConfigurations and type(AnimalConfigurations.Animals) == "table" and AnimalConfigurations.Animals or nil
		local v276 = Animals
		local v277 = Animals and v276[p41]

		if type(v277) == "table" and type(v277.Rarity) == "string" then
			return v277.Rarity
		end

		local EggConfigurations = v38("EggConfigurations")
		local v279 = EggConfigurations and type(EggConfigurations.EggDrops) == "table"
		local v280 = v279 and EggConfigurations.EggDrops[p41]
		local n12

		if v280 then
			n12 = 1
		else
			n12 = 0
		end

		local v282 = 874 * n12 + 1120 * (1 - n12)
		local v283 = 2420 * n12 + 4013 * (1 - n12)

		if (v282 * 4062 + v283 * 184 + v282 * v283) % 16777213 ~= 6110548 then
			v280 = nil
		end

		local v284 = v280
		local v285 = not v276

		if type(v284) ~= "table" or v285 then
			return nil
		end

		local v286

		for k in pairs(v284) do
			local v288 = v276[k]
			local Rarity = type(v288) == "table" and v288.Rarity or nil

			if type(Rarity) == "string" then
				if v286 then
					if not ((v45[v286] or 0) < (v45[Rarity] or 0)) then
						continue
					end
				end

				v286 = Rarity
			end
		end

		return v286
	end
	v147 = function()
		local SellNPC = v42:FindFirstChild("SellNPC")
		local ProxPart = SellNPC and SellNPC:FindFirstChild("ProxPart")
		local v292 = ProxPart

		if ProxPart and v292:IsA("BasePart") then
			return v292
		end

		return nil
	end
	v148 = function(p42, p43)
		if not v11() then
			return
		end

		table.insert(State.Notifications, {
			text = tostring(p42),
			time = p43 or 5
		})

		if #State.Notifications > 12 then
			table.remove(State.Notifications, 1)
		end
	end
	v149 = function()
		local v293 = v39()

		if not v293 then
			return nil
		end

		local v294 = v293.Size * 0.5
		local v295 = math.max(v294.X - 6, 1)
		local v296 = math.max(v294.Z - 6, 1)

		return v293.Position + Vector3.new((math.random() * 2 - 1) * v295, v294.Y, (math.random() * 2 - 1) * v296)
	end
	v150 = function(p44)
		local v297 = os.clock() + 8

		while State.MoveBusy and v11() and os.clock() < v297 do
			task.wait(0.1)
		end

		if State.MoveBusy or not v11() then
			return false
		end

		State.MoveBusy = true

		local ok, result = pcall(p44)

		State.MoveBusy = false

		if ok then
			return result
		end

		warn("[NEOX HUB] movement error: " .. tostring(result))

		return false
	end
	v151 = function(p45)
		State.Status = tostring(p45)
	end
	setTeleport = function(p46)
		v35.teleport = p46 == true
	end
	v153 = function(p47)
		local ZoneConfigurations = v38("ZoneConfigurations")
		local v301 = ZoneConfigurations and ZoneConfigurations[p47]

		if type(v301) == "table" and type(v301.DisplayName) == "string" then
			return v301.DisplayName
		end

		return p47
	end
	setTargets = function(p48)
		v18.targets = v31(p48)
	end
	setDelay5 = function(p49)
		v54.interval = math.max(tonumber(p49) or 3, 0.5)
	end
end

local function setEnabled9(p50)
	if p50 then
		v51(v23, v33)
	else
		v13(v23)
	end
end
local function v303()
	local stats = LocalPlayer:FindFirstChild("stats")
	local Money = stats and stats:FindFirstChild("Money")

	return Money and tonumber(Money.Value) or 0
end
local function v306()
	local n13

	if v52("EquipBestPets") then
		n13 = 1
	else
		n13 = 0
	end

	if n13 == 1 then
		u10("Equipped your best pets")
	end
end
local function v308()
	local t8 = {}
	local t9 = {}
	local Eggs = v42:FindFirstChild("Eggs")
	local t10 = {}

	if Eggs then
		for _, child in ipairs(Eggs:GetChildren()) do
			if child:IsA("Folder") and child.Name:match("^Zone%d+$") then
				table.insert(t10, child.Name)
			end
		end
	end

	if #t10 == 0 then
		local ZoneConfigurations = v38("ZoneConfigurations")

		if type(ZoneConfigurations) == "table" then
			for k in pairs(ZoneConfigurations) do
				if type(k) == "string" and k:match("^Zone%d+$") then
					table.insert(t10, k)
				end
			end
		end
	end

	table.sort(t10, function(p51, p52)
		local v317 = tonumber(p51:match("%d+")) or 0

		return v317 < (tonumber(p52:match("%d+")) or 0)
	end)

	for _, v in ipairs(t10) do
		local v320 = v:gsub("Zone", "Zone ") .. " - " .. v55(v)

		table.insert(t8, v320)
		t9[v320] = v
	end

	return t8, t9
end

v5 = nil
v52 = nil
v46 = nil
v37 = nil
v28 = nil
v17 = nil
v7 = nil
v55 = nil
v48 = nil
v39 = nil
v31 = nil
LocalPlayer = nil
v11 = nil
v33 = nil
thread = nil
v13 = nil
v51 = nil
v44 = nil
v27 = nil
v15 = nil
v6 = nil
v53 = nil
v29 = nil
v19 = nil
State = nil
v50 = nil
CoreGui = nil
v32 = nil
v23 = nil
vector3 = nil
v35 = nil
v26 = nil
v14 = nil
v47 = nil
v38 = nil
v18 = nil
v8 = nil
v56 = nil
v49 = nil
v40 = nil
NeoxHubSwingForEggs = nil
v12 = nil
v2 = nil
v43 = nil
v34 = nil
v4 = nil
v45 = nil
v36 = nil
v16 = nil
v54 = nil
v30 = nil
v20 = nil
u10 = nil
v1 = nil
v42 = nil
v24 = nil

if not game:IsLoaded() then
	game.Loaded:Wait()
end

CoreGui = nil
LocalPlayer = nil

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")
local HttpService = game:GetService("HttpService")
local GuiService = game:GetService("GuiService")

CoreGui = game:GetService("CoreGui")

local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

LocalPlayer = Players.LocalPlayer
NeoxHubSwingForEggs = nil
v37 = nil
v42 = nil
v45 = nil
v53 = nil
v11 = nil

local function v331(p53)
	local v332 = p53 ~= ""

	assert(type(p53) == "string" and v332, "A namespace is required")
	assert(type(getgenv) == "function", "getgenv is unavailable")

	local genv = getgenv()

	assert(type(genv) == "table", "getgenv did not return a table")

	local v334 = genv[p53]

	if v334 ~= nil then
		assert(type(v334) == "table" and type(v334.Unload) == "function", "Namespace is occupied")
		v334.Unload()
		assert(genv[p53] == nil, "Previous instance did not release its namespace")
	end

	local t11 = {}
	local t12 = {
		State = {},
		Unloaded = false
	}

	t12.Track = function(p54)
		assert(type(p54) == "function", "Cleanup must be callable")

		if t12.Unloaded then
			p54()
		else
			table.insert(t11, p54)
		end

		return p54
	end
	t12.Unload = function()
		if t12.Unloaded then
			return
		end

		t12.Unloaded = true

		local t13 = {}
		local v338 = #t11

		while v338 >= 1 do
			local v339 = table.remove(t11, v338)
			local ok, result = pcall(v339)

			if not ok then
				table.insert(t13, tostring(result))
			end

			v338 += -1
		end

		table.clear(t12.State)

		if #t13 > 0 then
			error("Cleanup incomplete: " .. table.concat(t13, "; "), 0)
		end

		if genv[p53] == t12 then
			genv[p53] = nil
		end
	end
	genv[p53] = t12

	return t12
end
local function v342(p55, p56)
	local v343 = type(p55) == "table" and type(p55.Track) == "function"

	assert(v343, "FeatureAPI required")
	assert(type(p56) == "table" and type(p56.OnUnload) == "function", "UI library required")
	assert(type(p56.Unload) == "function", "UI unload required")
	p55.Track(function()
		if not p56.Unloaded then
			p56:Unload()
		end
	end)
	p56:OnUnload(function()
		p55.Unload()
	end)
end

NeoxHubSwingForEggs = v331("NeoxHubSwingForEggs")
v53 = v138
v11 = v103
v37 = v139(ReplicatedStorage)
v42 = v139(Workspace)

local t14 = {
	"Common",
	"Uncommon",
	"Rare",
	"Epic",
	"Legendary",
	"Mythical",
	"Secret",
	"Divine",
	"Eternal",
	"Cosmic",
	"Hacker"
}

if v11 then
end

if v11 then
end

v45 = {}

for i, v in ipairs(t14) do
	v45[v] = i
end

vector3 = nil
State = nil
v43 = nil
v5 = nil
v1 = nil
v54 = nil
v4 = nil
v34 = nil
v18 = nil
v35 = nil
v23 = nil
v19 = nil
v15 = nil
u10 = nil
v38 = nil
v52 = nil
v32 = nil
v36 = nil
v6 = nil
v39 = nil
v14 = nil
v20 = nil
v55 = nil
v8 = nil
v44 = nil
v12 = nil
v24 = nil
v2 = nil
v47 = nil
v29 = nil
v56 = nil
v16 = nil
v7 = nil
v48 = nil
v30 = nil
v51 = nil
v13 = nil
v31 = nil
v49 = nil
v26 = nil
v46 = nil
v50 = nil
v40 = nil
v27 = nil
v28 = nil
v33 = nil
v17 = nil
vector3 = Vector3.new(31, 3, 134)
State = NeoxHubSwingForEggs.State
State.Notifications = {}
State.Status = "Idle"
State.PlotCapacity = 0
State.MoveBusy = false
v15 = v148
u10 = v151
v43 = {}
v38 = v132

local v347 = v78

v52 = function(p57, ...)
	local remoteEvent = v347(p57, "RemoteEvent")

	if remoteEvent then
		local v349 = table.pack(...)

		return (pcall(function()
			remoteEvent:FireServer(table.unpack(v349, 1, v349.n))
		end))
	end

	return false
end
v32 = function(p58, ...)
	local remoteFunction = v347(p58, "RemoteFunction")

	if not remoteFunction then
		return false, "remote unavailable"
	end

	local v351 = table.pack(...)
	local v352 = table.pack(pcall(function()
		return remoteFunction:InvokeServer(table.unpack(v351, 1, v351.n))
	end))

	if v352[1] then
		return true, table.unpack(v352, 2, v352.n)
	end

	return false, "remote rejected"
end
v36 = v303
v6 = v104
v39 = v116
v14 = v143
v20 = v146

local v353 = v126

v55 = v153

local v354 = v308
local v355 = v136

v8 = v127
v44 = function(p59, p60)
	if typeof(p59) ~= "Vector3" then
		return false
	end

	local v356 = v8()

	if not v356 then
		return false
	end

	local v357 = p60 or 4
	local v358 = p59 + Vector3.new(0, v357, 0)

	return (pcall(function()
		v356.CFrame = CFrame.new(v358)
		v356.AssemblyLinearVelocity = Vector3.zero
	end))
end
v12 = v125

local v359 = v137
local v360 = v150

v24 = v120
v2 = function(p61)
	if not p61 then
		return nil
	end

	if p61:IsA("BasePart") then
		return p61.Position
	end

	local ok, result = pcall(function()
		return p61:GetPivot()
	end)

	if ok and typeof(result) == "CFrame" then
		return result.Position
	end

	return nil
end

local v363 = v111
local v364 = v113

local function v365()
	local Backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
	local Character = LocalPlayer.Character
	local t15 = {}

	local function v369(p62)
		if not p62 then
			return
		end

		for _, child in ipairs(p62:GetChildren()) do
			if child:IsA("Tool") then
				local attribute = child:GetAttribute("OriginalName")

				if type(attribute) == "string" then
					table.insert(t15, {
						Tool = child,
						Name = attribute,
						IsEgg = v353(attribute),
						Rarity = v20(attribute)
					})
				end
			end
		end
	end

	v369(Backpack)
	v369(Character)

	return t15
end

v47 = v141

local v373 = v110
local v374 = v149

local function v375(p63)
	local Character = LocalPlayer.Character
	local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
	local v378 = Humanoid

	if not v378 or not p63 then
		return false
	end

	if p63.Parent ~= Character then
		return (pcall(function()
			v378:EquipTool(p63)
		end))
	end

	return true
end

v29 = v130
v56 = v105
v16 = v129
v7 = v58
v48 = v107

local v379 = v82

v30 = v115

local v380 = v147

v1 = {
	interval = 2,
	rarities = {}
}
v54 = {
	interval = 3
}
v4 = {
	interval = 12
}
v34 = {
	interval = 15
}
v18 = {
	interval = 10,
	targets = {}
}
v35 = {
	interval = 30,
	mode = "Inventory",
	minimum = 1,
	teleport = true
}
v23 = {
	interval = 10
}
v19 = {
	interval = 10
}
v51 = function(p64, p65)
	local generation = p64.generation or 0

	p64.generation = generation + 1
	p64.stopped = false

	local generation2 = p64.generation

	task.spawn(function()
		while true do
			if v11() and not p64.stopped and p64.generation == generation2 then
				local ok, result = pcall(p65)

				if not ok then
					warn("[NEOX HUB] loop error: " .. tostring(result))
				end

				if v11() and not p64.stopped and p64.generation == generation2 then
					task.wait(p64.interval)

					continue
				end
			end

			break
		end
	end)
end
v13 = v123
v31 = v134
v5 = {
	interval = 0.6,
	zones = {},
	rarities = {},
	mode = "Instant",
	tweenSpeed = 500,
	float = {
		active = false
	},
	skip = {}
}
v5.BeginFloat = function()
	local float = v5.float

	if float.active then
		return true
	end

	local Character = LocalPlayer.Character
	local v387 = v8()
	local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

	if not Character or not v387 or not Humanoid or Humanoid.Health <= 0 then
		return false
	end

	local _, v390 = v387.CFrame:ToOrientation()

	float.active = true
	float.root = v387
	float.humanoid = Humanoid
	float.character = Character
	float.yaw = v390
	float.rot = CFrame.Angles(0, v390, 0)
	float.pos = v387.Position
	float.goal = v387.Position
	float.arrived = true
	float.speedNow = 0
	float.prevPlatformStand = Humanoid.PlatformStand
	float.collide = {}
	Humanoid.PlatformStand = true
	float.conn = RunService.Stepped:Connect(function(time, dt)
		if not float.active then
			return
		end

		if not NeoxHubSwingForEggs.Unloaded and v387.Parent then
			if not (Humanoid.Health <= 0) and LocalPlayer.Character == Character then
				for _, descendant in ipairs(Character:GetDescendants()) do
					if descendant:IsA("BasePart") then
						if float.collide[descendant] == nil then
							float.collide[descendant] = descendant.CanCollide
						end

						descendant.CanCollide = false
					end
				end

				Humanoid.PlatformStand = true

				local v393 = math.max(v5.tweenSpeed, 5)
				local v394 = float.goal - float.pos
				local Magnitude = v394.Magnitude

				if Magnitude > 0.05 then
					float.speedNow = math.min(v393, float.speedNow + v393 * dt * 4)

					local v396 = math.max(Magnitude * 6, 10)
					local v397 = math.min(float.speedNow, v396) * dt

					if Magnitude <= v397 then
						float.pos = float.goal
						float.arrived = true
					else
						float.pos += v394.Unit * v397
						float.arrived = false
					end

					if math.sqrt(v394.X * v394.X + v394.Z * v394.Z) > 1 then
						float.yaw = math.atan2(-v394.X, -v394.Z)
					end
				else
					float.pos = float.goal
					float.arrived = true
					float.speedNow = 0
				end

				float.rot = CFrame.Angles(0, float.yaw, 0)
				v387.CFrame = CFrame.new(float.pos) * float.rot
				v387.AssemblyLinearVelocity = Vector3.zero
				v387.AssemblyAngularVelocity = Vector3.zero

				return
			end
		end

		v5.EndFloat()
	end)

	return true
end
v5.EndFloat = function()
	local float = v5.float

	if not float.active then
		return
	end

	float.active = false

	if float.conn then
		float.conn:Disconnect()
		float.conn = nil
	end

	local collide = float.collide or {}

	for k, v in pairs(collide) do
		if k.Parent then
			k.CanCollide = v
		end
	end

	local root = float.root
	local humanoid = float.humanoid

	if root and root.Parent then
		root.CFrame = CFrame.new(root.Position) * CFrame.Angles(0, float.yaw or 0, 0)
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
	end

	if humanoid and humanoid.Parent then
		humanoid.PlatformStand = float.prevPlatformStand == true
		pcall(function()
			humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
		end)
	end
end
v5.MoveTo = function(p66, p67, p68)
	if not p67 then
		v44(p66, 0)
		RunService.Heartbeat:Wait()

		return true
	end

	local float = v5.float

	if not float.active then
		return false
	end

	float.goal = p66
	float.arrived = false

	local v405 = os.clock() + 120

	while v11() and not v5.stopped and float.active and not float.arrived and os.clock() < v405 do
		if p68 then
			if p68() then
				float.goal = float.pos

				return false
			end
		end

		RunService.Heartbeat:Wait()
	end

	return float.arrived
end
v5.Fire = function(p69, p70)
	if not v355(p69) or p70 % 2 == 0 then
		pcall(function()
			p69:InputHoldBegin()
			task.wait(0.06)
			p69:InputHoldEnd()
		end)
	end
end
v5.Grab = function(p71, p72)
	local Prompt = p71.Prompt
	local t16

	pcall(function()
		t16 = {
			HoldDuration = Prompt.HoldDuration,
			MaxActivationDistance = Prompt.MaxActivationDistance,
			RequiresLineOfSight = Prompt.RequiresLineOfSight
		}
		Prompt.HoldDuration = 0
		Prompt.MaxActivationDistance = math.max(Prompt.MaxActivationDistance, 20)
		Prompt.RequiresLineOfSight = false
	end)

	local t17 = {
		3,
		1.5,
		0,
		4.5,
		2.5
	}
	local v409 = os.clock() + 10
	local n14 = 0
	local v411 = false

	while v11() and not v5.stopped and os.clock() < v409 and not v12() do
		if not p71.Model.Parent or not Prompt.Parent or not Prompt.Enabled then
			v411 = true

			break
		end

		n14 += 1

		local Position = v2(p71.Model) or p71.Position
		local v413 = t17[(n14 - 1) % #t17 + 1]

		v5.MoveTo(Position + Vector3.new(0, v413, 0), p72, function()
			return v12() or not p71.Model.Parent
		end)

		local v414 = Position + Vector3.new(0, v413, 0)
		local v415 = os.clock() + (n14 == 1 and 0.3 or 0.2)

		while v11() and not (v5.stopped or not (os.clock() < v415) or v12()) do
			if not p72 then
				v44(v414, 0)
			end

			task.wait(0.05)
		end

		if not v12() then
			if p71.Model.Parent and Prompt.Parent and Prompt.Enabled then
				v5.Fire(Prompt, n14)
			end

			local v416 = os.clock() + 0.7
			local v417 = os.clock() + 0.15

			while v11() and not (v5.stopped or not (os.clock() < v416) or v12()) do
				if not p72 and v417 <= os.clock() and p71.Model.Parent then
					v417 = os.clock() + 0.15
					v44(v414, 0)
				end

				task.wait(0.03)
			end

			continue
		end

		break
	end

	if t16 then
		pcall(function()
			if Prompt.Parent then
				Prompt.HoldDuration = t16.HoldDuration
				Prompt.MaxActivationDistance = t16.MaxActivationDistance
				Prompt.RequiresLineOfSight = t16.RequiresLineOfSight
			end
		end)
	end

	return v12(), v411
end
v5.Deliver = function(p73)
	if not v12() then
		return false
	end

	if not p73 then
		return v359()
	end

	if not v5.BeginFloat() then
		return false
	end

	u10("Delivering the egg")
	v5.MoveTo(vector3, true, function()
		return not v12()
	end)
	v5.EndFloat()

	local v418 = os.clock() + 5
	local n15 = 0

	while v11() and not v5.stopped and v12() and os.clock() < v418 do
		n15 += 1

		local vector32 = n15 % 3 == 0 and Vector3.new(1.5, 0, 0)

		v44(vector3 + (vector32 or n15 % 3 == 2 and Vector3.new(-1.5, 0, 0) or Vector3.zero), 0)
		task.wait(0.25)
	end

	return not v12()
end
v5.Steal = function(p74, p75)
	if not p74.Model.Parent then
		return false
	end

	if p75 and not v5.BeginFloat() then
		return false
	end

	u10("Collecting " .. p74.Name)
	v5.MoveTo((v2(p74.Model) or p74.Position) + Vector3.new(0, 3, 0), p75, function()
		return v12() or not p74.Model.Parent or not p74.Prompt.Enabled
	end)

	local v421, v422 = v5.Grab(p74, p75)

	if v421 then
		return v5.Deliver(p75)
	end

	if not v422 then
		v5.skip[p74.Model] = os.clock() + 30
	end

	u10(v422 and "Egg was taken, looking for another" or "Could not grab the egg, retrying")

	return false
end
v49 = function()
	local v423 = v5.mode == "Tween"

	if v12() then
		v360(function()
			local ok, result = pcall(v5.Deliver, v423)

			v5.EndFloat()

			if ok then
				return result
			end

			warn("[NEOX HUB] steal error: " .. tostring(result))

			return false
		end)

		return
	end

	local v426 = v363(v5.zones, v5.rarities)
	local now = os.clock()

	for k, v in pairs(v5.skip) do
		if v <= now or not k.Parent then
			v5.skip[k] = nil
		end
	end

	for i = #v426, 1, -1 do
		if v5.skip[v426[i].Model] then
			table.remove(v426, i)
		end
	end

	if #v426 == 0 then
		u10("No egg matches the filters right now")

		return
	end

	local v431 = v364(v426)

	if not v431 then
		return
	end

	v360(function()
		local ok, result = pcall(v5.Steal, v431, v423)

		v5.EndFloat()

		if ok then
			return result
		end

		warn("[NEOX HUB] steal error: " .. tostring(result))

		return false
	end)
end
v5.SetMode = function(p76)
	if type(p76) == "table" then
		p76 = p76.Title or p76[1]
	end

	v5.mode = p76 == "Tween" and "Tween" or "Instant"
end
v5.SetTweenSpeed = function(p77)
	v5.tweenSpeed = math.clamp(tonumber(p77) or 500, 5, 2000)
end
v5.SetEnabled = setEnabled
v5.SetDelay = setDelay4
v5.SetZones = setZones
v5.SetRarities = setRarities2
v26 = function()
	local v434 = v39()

	if not v434 then
		u10("Your plot is not loaded")

		return
	end

	local v435 = v365()

	if #v435 == 0 then
		return
	end

	local v436 = next(v1.rarities) ~= nil
	local v437 = v14()
	local u438 = v373() - #v437

	if os.clock() < (v1.waitUntil or 0) then
		return
	end

	local v439 = false

	for _, v in ipairs(v435) do
		if (not v436 or v.Rarity and v1.rarities[v.Rarity]) and (not v.IsEgg or not (u438 <= 0)) then
			v439 = true

			break
		end
	end

	if not v439 then
		return
	end

	local u442 = false
	local n16 = 0

	v360(function()
		local v444 = v2(v434)

		if v444 and not v44(v444, 8) then
			return false
		end

		task.wait(0.3)

		for _, v in ipairs(v435) do
			if not v11() or v1.stopped or u442 then
				break
			end

			if v.Tool.Parent then
				local v447 = v436

				if v447 then
					v447 = not (v.Rarity and v1.rarities[v.Rarity])
				end

				if not (v447 or not not v.IsEgg and u438 <= 0) then
					local v448 = v374()

					if v448 and v375(v.Tool) then
						task.wait(0.15)

						if v52("PlaceItemAtCursor", v448) then
							task.wait(0.45)

							if v.Tool.Parent then
								u442 = true
							else
								n16 += 1

								if v.IsEgg then
									u438 -= 1
								end
							end
						end
					end
				end
			end
		end

		return true
	end)

	if n16 > 0 then
		v47(true)
		u10("Placed " .. n16 .. " item" .. (n16 == 1 and "" or "s") .. " on your plot")
	else
		local v449 = u442
		local n17

		if v449 then
			n17 = 1
		else
			n17 = 0
		end

		local v451 = 1626 * n17 + 2081 * (1 - n17)
		local v452 = 2111 * n17 + 2714 * (1 - n17)

		if (v451 * 1498 + v452 * 3306 + v451 * v452) % 16777213 ~= 12847200 then
			v449 = u438 <= 0
		end

		if v449 then
			v1.waitUntil = os.clock() + 15
			u10("Your plot will not take any more")
		end
	end
end
v1.SetEnabled = setEnabled5
v1.SetRarities = setRarities
v1.SetDelay = setDelay
v46 = v121
v54.SetEnabled = setEnabled3
v54.SetDelay = setDelay5
v50 = v306
v4.SetEnabled = setEnabled7
v4.SetDelay = setDelay3
v40 = v86
v34.SetEnabled = setEnabled4
v27 = v68
v18.SetEnabled = setEnabled8
v18.SetTargets = setTargets
v35.SellNow = function(p78)
	local v453 = p78 == "Equipped" and "Equipped" or "Inventory"

	local function v454()
		local teleport = v35.teleport and v380() or nil

		if not teleport then
			return v52("RequestSell", v453)
		end

		local v456 = v8()
		local CFrame_ = v456 and v456.CFrame

		if not v44(teleport.Position, 4) then
			return false
		end

		task.wait(0.3)

		local RequestSell = v52("RequestSell", v453)

		task.wait(0.6)

		if CFrame_ and v456.Parent then
			if v456 == v8() then
				pcall(function()
					v456.CFrame = CFrame_
					v456.AssemblyLinearVelocity = Vector3.zero
				end)
			end
		end

		return RequestSell
	end

	return v360(v454)
end
v28 = function()
	local v459 = v35.mode == "Equipped" and "Equipped" or "Inventory"

	if v459 ~= "Inventory" then
		local _, v461 = v14()

		if v35.minimum > #v461 then
			return
		end
	elseif v35.minimum > #v365() then
		return
	end

	if v35.SellNow(v459) then
		u10("Sold your " .. string.lower(v459))
	end
end
v35.SetEnabled = setEnabled2
v35.SetDelay = setDelay2
v35.SetMode = setMode
v35.SetMinimum = setMinimum
v35.SetTeleport = setTeleport
v33 = v128
v23.SetEnabled = setEnabled9
v17 = v131
v19.SetEnabled = setEnabled6
NeoxHubSwingForEggs.Track(v106)
thread = nil
thread = task.spawn(v114)
NeoxHubSwingForEggs.Track(v124)

local function v462()
	local v463 = typeof(readfile) == "function" and typeof(writefile) == "function" and typeof(isfile) == "function" and typeof(isfolder) == "function"

	v463 = v463 and typeof(makefolder) == "function"

	local function v464(p79)
		if not v463 then
			return
		end

		pcall(function()
			if not isfolder("NeoxHub") then
				makefolder("NeoxHub")
			end

			writefile("NeoxHub/WindUI.lua", p79)
		end)
	end
	local function v465(p80)
		if type(p80) == "string" then
			if not (#p80 < 10000) then
				local chunk = loadstring(p80)

				if not chunk then
					return nil
				end

				local ok, result = pcall(chunk)

				return ok and type(result) == "table" and type(result.CreateWindow) == "function" and result or nil
			end
		end

		return nil
	end

	local lua

	if v463 then
		pcall(function()
			if isfile("NeoxHub/WindUI.lua") then
				lua = readfile("NeoxHub/WindUI.lua")
			end
		end)
	end

	local v470
	local v471 = v465(lua)

	if v471 then
		task.spawn(function()
			task.wait(15)

			local ok, result = pcall(function()
				return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
			end)

			if ok then
				if type(result) == "string" and #result > 10000 and result ~= lua then
					v464(result)
				end
			end
		end)
	else
		for i = 1, 4 do
			local ok, result = pcall(function()
				return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
			end)
			local v477 = ok and v465(result) or nil

			if v477 then
				v471 = v477
				v464(result)

				break
			end

			v470 = ok and "bad source" or result

			if i < 4 then
				task.wait(2)
			end
		end
	end

	if not v471 then
		warn("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v470))
		pcall(NeoxHubSwingForEggs.Unload)

		return
	end

	pcall(function()
		v471:AddTheme({
			Name = "NEOX",
			Background = Color3.fromHex("#0f0f1a"),
			Dialog = Color3.fromHex("#161624"),
			Accent = Color3.fromHex("#7c3aed"),
			Outline = Color3.fromHex("#7c3aed"),
			Button = Color3.fromHex("#3b2f6e"),
			Text = Color3.fromHex("#f0eeff"),
			Placeholder = Color3.fromHex("#9d8ec7"),
			Icon = Color3.fromHex("#c4b5fd"),
			Slider = Color3.fromHex("#7c3aed")
		})
	end)

	local v478 = v471:CreateWindow({
		Title = "NEOX HUB - Swing For Eggs",
		Icon = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
		Folder = "NEOX HUB",
		Size = UDim2.fromOffset(600, 450),
		Theme = "NEOX",
		KeySystem = false
	})

	pcall(function()
		v478:SetToggleKey(Enum.KeyCode.Q)
	end)
	pcall(function()
		v471:SetNotificationLower(true)
	end)

	local u479 = false

	pcall(function()
		v478:OnDestroy(function()
			u479 = true
			pcall(NeoxHubSwingForEggs.Unload)
		end)
	end)
	NeoxHubSwingForEggs.Track(function()
		if not u479 then
			u479 = true
			pcall(function()
				v478:Destroy()
			end)
		end
	end)

	local t18 = {
		alerts = true
	}
	local t19 = {}
	local t20 = {}
	local t21 = {
		delivered = 0,
		placed = 0,
		hatched = 0,
		sold = 0,
		index = 0,
		suits = 0,
		upgrades = 0
	}

	local function v484(p81, p82, p83, p84)
		pcall(function()
			v471:Notify({
				Title = p81,
				Content = tostring(p82),
				Duration = p84 or 3,
				Icon = p83 or "info"
			})
		end)
	end
	local function v485(p85, p86, p87)
		if t18.alerts then
			v484("NEOX HUB", p85, p87 or "bell", p86 or 4)
		end
	end
	local function v486(p88, p89)
		local setclipboard_ = setclipboard or toclipboard

		if type(setclipboard_) == "function" then
			if pcall(setclipboard_, p88) then
				v484("Copied", p89, "check")

				return true
			end
		end

		v484("Clipboard", "Your executor does not support the clipboard.", "triangle-alert")

		return false
	end
	local function v488(p90, p91, p92, p93)
		if p90 and p91[p92] ~= p93 then
			p91[p92] = p93
			pcall(function()
				p90:SetDesc(p93)
			end)
		end
	end
	local function v489(p94, p95, p96, p97)
		if p96 ~= nil then
			table.insert(t20, {
				key = p94,
				kind = p95,
				element = p96,
				default = p97
			})
		end

		return p96
	end
	local function v490(p98, p99, p100, p101, p102)
		t19[p99] = p101

		local _

		return v489(p99, "Toggle", p98:Toggle({
			Title = p100,
			Value = p101,
			Callback = function(p103)
				local v494 = p103 == true

				t19[p99] = v494

				if p102 then
					p102(v494)
				end
			end
		}), p101)
	end
	local function v495(p104, p105, p106, p107, p108, p109, p110, p111)
		t19[p105] = p109

		local _

		return v489(p105, "Slider", p104:Slider({
			Title = p106,
			Step = p110,
			Value = {
				Min = p107,
				Max = p108,
				Default = p109
			},
			Callback = function(p112)
				local v498 = math.floor((tonumber(p112) or p109) * 100 + 0.5) / 100

				t19[p105] = v498

				if p111 then
					p111(v498)
				end
			end
		}), p109)
	end
	local function v499(p113, p114, p115, p116, p117, p118, p119)
		t19[p114] = p117

		return v489(p114, "Dropdown", p113:Dropdown({
			Title = p115,
			Values = p116,
			Value = p117,
			Multi = p118,
			AllowNone = p118,
			Callback = function(p120)
				if not p118 then
					if type(p120) == "table" then
						p120 = p120.Title or p120[1]
					end
				end

				t19[p114] = p120

				if p119 then
					p119(p120)
				end
			end
		}), p117)
	end

	local ok = pcall(function()
		return Workspace.QueryDescendants
	end)

	local function v501(p121, p122)
		if ok then
			local ok2, result = pcall(function()
				return p121:QueryDescendants(p122)
			end)

			if ok2 and type(result) == "table" then
				return result
			end
		end

		local t22 = {}
		local t23 = {}

		for match in string.gmatch(p122, "[^,]+") do
			table.insert(t23, match)
		end

		for _, descendant in ipairs(p121:GetDescendants()) do
			for _, v in ipairs(t23) do
				if descendant:IsA(v) then
					table.insert(t22, descendant)

					break
				end
			end
		end

		return t22
	end
	local function v511(p123)
		return p123 == "Glide" and "Tween" or "Instant"
	end
	local function v512(p124)
		return p124 == "Plot Pets" and "Equipped" or "Inventory"
	end

	local v513 = u10

	u10 = function(p125)
		local v514 = tostring(p125)
		local v515 = tonumber(string.match(v514, "^Hatched (%d+)"))

		if v515 then
			t21.hatched += v515
		end

		local v516 = tonumber(string.match(v514, "^Placed (%d+)"))

		if v516 then
			t21.placed += v516
		end

		local v517 = tonumber(string.match(v514, "^Claimed (%d+)"))

		if v517 then
			t21.index += v517
		end

		if string.find(v514, "^Sold your") then
			t21.sold += 1
		end

		if string.find(v514, "^Bought ") then
			t21.suits += 1

			if string.find(v514, "^Upgraded to ") then
				t21.upgrades += 1
			elseif string.find(v514, "^Unlocked pet slot") then
				t21.upgrades += 1

				return v513(v514)
			end
		elseif string.find(v514, "^Upgraded to ") then
			t21.upgrades += 1

			return v513(v514)
		elseif string.find(v514, "^Unlocked pet slot") then
			t21.upgrades += 1

			return v513(v514)
		end

		return v513(v514)
	end

	local Deliver = v5.Deliver

	v5.Deliver = function(...)
		local v519 = Deliver(...)

		if v519 then
			t21.delivered += 1
		end

		return v519
	end
	NeoxHubSwingForEggs.Track(function()
		u10 = v513
		v5.Deliver = Deliver
	end)

	local v520, v521 = v354()
	local v522 = v379()

	local function v523(p126)
		local t24 = {
			start = os.clock(),
			fps = 0,
			frames = 0,
			fpsAt = 0,
			PREMIUM_URL = "www.neoxsoftworks.eu/getneox",
			executor = "Unknown",
			support = "Ready",
			cache = {}
		}
		local ok2, result = pcall(function()
			return getgenv()
		end)

		t24.genv = function(p127)
			if not ok2 or type(result) ~= "table" then
				return nil
			end

			local ok3, result2 = pcall(function()
				return result[p127]
			end)
			local v529 = ok3 and result2 or nil

			return v529
		end
		t24.dur = function(p128)
			local v530 = math.max(0, math.floor(p128))

			if v530 < 60 then
				return v530 .. "s"
			end

			if v530 < 3600 then
				return string.format("%dm %ds", v530 // 60, v530 % 60)
			end

			if v530 < 86400 then
				return string.format("%dh %dm", v530 // 3600, v530 % 3600 // 60)
			end

			return string.format("%dd %dh", v530 // 86400, v530 % 86400 // 3600)
		end
		t24.isPremium = function()
			local neoxKeyType = t24.genv("NEOX_KEY_TYPE")

			return neoxKeyType == "lifetime" or neoxKeyType == "1month"
		end
		t24.keyType = function()
			local neoxKeyType = t24.genv("NEOX_KEY_TYPE")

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
		t24.timeLeft = function()
			if t24.genv("NEOX_KEY_IS_LIFETIME") then
				return "Never"
			end

			local neoxKeyExpiry = t24.genv("NEOX_KEY_EXPIRY")

			if type(neoxKeyExpiry) ~= "number" then
				return "Unknown"
			end

			local v534 = math.floor(neoxKeyExpiry - os.time())

			if v534 <= 0 then
				return "Expired"
			end

			return t24.dur(v534)
		end
		t24.expiresOn = function()
			if t24.genv("NEOX_KEY_IS_LIFETIME") then
				return "Never"
			end

			local neoxKeyExpiry = t24.genv("NEOX_KEY_EXPIRY")

			if type(neoxKeyExpiry) == "number" then
				return os.date("%Y-%m-%d %H:%M", neoxKeyExpiry)
			end

			return "Unknown"
		end
		t24.field = function(p129, p130, p131)
			return string.format("<font color=\"rgb(%d,%d,%d)\">%s:</font> %s", math.floor(p131.R * 255), math.floor(p131.G * 255), math.floor(p131.B * 255), p129, tostring(p130))
		end
		pcall(function()
			if type(identifyexecutor) == "function" then
				local v536, v537 = identifyexecutor()

				if type(v536) == "string" and v536 ~= "" then
					t24.executor = type(v537) == "string" and v537 ~= "" and v536 .. " " .. v537 or v536
				end
			end
		end)
		pcall(function()
			local t25 = {}

			if type(fireproximityprompt) ~= "function" then
				table.insert(t25, "stealing")
			end

			if not v347("PlaceItemAtCursor", "RemoteEvent") then
				table.insert(t25, "planting")
			end

			if not v347("RequestHatch", "RemoteEvent") then
				table.insert(t25, "hatching")
			end

			if not v347("IndexRewardAction", "RemoteFunction") then
				table.insert(t25, "index")
			end

			if not v347("SuitShopAction", "RemoteFunction") then
				table.insert(t25, "suits")
			end

			if not v347("RequestTreadmillUpgrade", "RemoteFunction") or not v347("RequestPlotUpgrade", "RemoteFunction") then
				table.insert(t25, "upgrades")
			end

			if not v347("RequestSell", "RemoteEvent") then
				table.insert(t25, "selling")
			end

			if #t25 > 0 then
				t24.support = "Limited (" .. table.concat(t25, ", ") .. ")"
			end
		end)

		if t24.isPremium() then
			p126:Paragraph({
				Title = "NEOX HUB | PREMIUM ACTIVE",
				Desc = "Thank you for supporting NEOX HUB!\nNo ads, no key resets. Enjoy farming.",
				Image = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
				ImageSize = 60
			})
		else
			p126:Paragraph({
				Title = "NEOX HUB | GO PREMIUM",
				Desc = "You are on the free 10 hour key.\n\n" .. "With Premium you get:\n" .. "  - No ads, no new key every 10 hours\n" .. "  - Farm all night without your key running out\n" .. "  - Monthly or Lifetime (never expires)\n" .. "  - You support new features and fixes\n\n" .. "Get it at: " .. t24.PREMIUM_URL,
				Image = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
				ImageSize = 60
			})
			p126:Button({
				Title = "Copy Premium Link",
				Callback = function()
					if not v486("https://" .. t24.PREMIUM_URL, "Premium link copied! Paste it in your browser.") then
						v484("Premium", "Go to " .. t24.PREMIUM_URL, "link", 6)
					end
				end
			})
		end

		p126:Divider()
		p126:Section({
			Title = "Account"
		})

		local connection = RunService.Heartbeat:Connect(function()
			t24.frames += 1

			local now = os.clock()

			if now - t24.fpsAt >= 1 then
				t24.fps = t24.frames
				t24.frames = 0
				t24.fpsAt = now
			end
		end)

		NeoxHubSwingForEggs.Track(function()
			connection:Disconnect()
		end)
		t24.sessionDesc = function()
			local field = t24.field
			local color3 = Color3.fromRGB(100, 230, 160)
			local color32 = Color3.fromRGB(120, 180, 255)
			local color33 = Color3.fromRGB(160, 165, 180)
			local color34 = Color3.fromRGB(255, 175, 90)
			local v546 = tostring(game.JobId)

			if #v546 > 18 then
				v546 = string.sub(v546, 1, 18) .. "..."
			end

			local neoxKeyUsageCount = t24.genv("NEOX_KEY_USAGE_COUNT")
			local neoxKeyDiscord = t24.genv("NEOX_KEY_DISCORD")
			local neoxActiveHwid = t24.genv("NEOX_ACTIVE_HWID")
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
			local Executor = field("Executor", t24.executor, color3)
			local Support = field("Support", t24.support, color3)
			local Game = field("Game", "Swing For Eggs" .. " [" .. tostring(game.PlaceId) .. "]", color32)
			local Server = field("Server", v546, color33)
			local Players2 = field("Players", #Players:GetPlayers() .. "/" .. tostring(Players.MaxPlayers), color33)
			local sessionTime = field("Session time", t24.dur(os.clock() - t24.start), color34)
			local keyType = field("Key Type", t24.keyType(), color32)
			local timeLeft = field("Time Left", t24.timeLeft(), color34)
			local expiresOn = field("Expires On", t24.expiresOn(), color33)
			local Usage = field("Usage", type(neoxKeyUsageCount) == "number" and tostring(neoxKeyUsageCount) or "-", color33)
			local Discord = field("Discord", type(neoxKeyDiscord) == "string" and neoxKeyDiscord ~= "" and neoxKeyDiscord or "Not Linked", color32)
			local v565 = field
			local s3 = "HWID"
			local v567 = type(neoxActiveHwid) == "string" and #neoxActiveHwid >= 4 and "****" .. string.sub(neoxActiveHwid, -4) or "Unknown"

			return User .. "\n" .. Executor .. "\n" .. Support .. "\n" .. Game .. "\n" .. Server .. "\n" .. Players2 .. "\n" .. sessionTime .. "\n" .. keyType .. "\n" .. timeLeft .. "\n" .. expiresOn .. "\n" .. Usage .. "\n" .. Discord .. "\n" .. v565(s3, v567, color33) .. "\n" .. field("Ping", s1, color3) .. "\n" .. field("FPS", tostring(t24.fps), color3) .. "\n" .. field("Account Age", s2, color33)
		end
		t24.session = p126:Paragraph({
			Title = "Session",
			Desc = t24.sessionDesc()
		})
		p126:Divider()
		p126:Section({
			Title = "Live Status"
		})
		t24.status = p126:Paragraph({
			Title = "Active Features",
			Desc = "Loading..."
		})
		p126:Divider()
		p126:Section({
			Title = "Session Stats"
		})
		t24.stats = p126:Paragraph({
			Title = "Stats",
			Desc = "Loading..."
		})
		p126:Button({
			Title = "Reset Session Stats",
			Callback = function()
				t24.start = os.clock()

				for k in pairs(t21) do
					t21[k] = 0
				end

				v484("Stats Reset", "Session stats and timer have been reset.", "check")
			end
		})
		p126:Divider()
		p126:Section({
			Title = "Community"
		})
		p126:Button({
			Title = "Copy Discord Invite",
			Callback = function()
				if not v486("https://neoxsoftworks.eu/discord", "Discord invite has been copied to your clipboard.") then
					v484("Discord", "neoxsoftworks.eu/discord", "link", 5)
				end
			end
		})
		task.spawn(function()
			local function v569(p132)
				return p132 and "ON" or "OFF"
			end

			while not NeoxHubSwingForEggs.Unloaded do
				task.wait(1)

				if NeoxHubSwingForEggs.Unloaded then
					break
				end

				pcall(function()
					v488(t24.session, t24.cache, "session", t24.sessionDesc())
				end)
				pcall(function()
					v488(t24.status, t24.cache, "status", "Auto Steal: " .. v569(t19.AutoSteal) .. "\nAuto Plant: " .. v569(t19.AutoPlace) .. "\nAuto Hatch: " .. v569(t19.AutoHatch) .. "\nAuto Equip Best: " .. v569(t19.AutoEquipBest) .. "\nAuto Sell: " .. v569(t19.AutoSell) .. "\nAuto Index: " .. v569(t19.AutoIndex) .. "\nAuto Treadmill: " .. v569(t19.AutoTreadmill) .. "\nAuto Pet Slots: " .. v569(t19.AutoSlots) .. "\nAuto Suits: " .. v569(t19.AutoSuits))
				end)
				pcall(function()
					local v570, v571 = v14()

					v488(t24.stats, t24.cache, "stats", "Session: " .. t24.dur(os.clock() - t24.start) .. "\nEggs Stolen: " .. t21.delivered .. "\nItems Planted: " .. t21.placed .. "\nEggs Hatched: " .. t21.hatched .. "\nTimes Sold: " .. t21.sold .. "\nIndex Rewards: " .. t21.index .. "\nSuits Bought: " .. t21.suits .. "\nUpgrades Bought: " .. t21.upgrades .. "\nPlot Eggs: " .. #v570 .. "/" .. tostring(v373()) .. "\nPlot Pets: " .. #v571 .. "/" .. tostring(State.PlotCapacity or 0))
				end)
			end
		end)
		task.spawn(function()
			if t24.isPremium() then
				return
			end

			task.wait(20)

			local t26 = {}
			local now = os.clock()

			local function v574(p133, p134, p135)
				if t26[p133] then
					return
				end

				t26[p133] = true
				v484(p134, p135 .. "\nCopy the link in Home > Copy Premium Link.", "crown", 8)
			end

			while not NeoxHubSwingForEggs.Unloaded do
				local neoxKeyExpiry = t24.genv("NEOX_KEY_EXPIRY")
				local v576 = type(neoxKeyExpiry) == "number" and math.floor(neoxKeyExpiry - os.time()) or nil

				if v576 and v576 > 0 then
					if v576 <= 900 then
						v574("15m", "Key Expiring Soon", "Your free key ends in about " .. math.max(1, math.floor(v576 / 60)) .. " minutes. Premium never stops your farm.")
					elseif v576 <= 3600 then
						v574("60m", "Key Ends In 1 Hour", "Your free key has about 1 hour left. With Premium you never need a new key.")
					end
				end

				if os.clock() - now >= 1800 then
					v574("farm", "Nice Session!", "You've been farming for 30+ minutes. Premium keeps it going all night with no key resets.")
				end

				task.wait(30)
			end
		end)
	end
	local function v577(p136)
		local t27 = {}
		local v579 = p136:Paragraph({
			Title = "Farm Status",
			Desc = tostring(State.Status)
		})

		p136:Section({
			Title = "Egg Stealer"
		})
		v490(p136, "AutoSteal", "Auto Steal Eggs", false, function(p137)
			v5.SetEnabled(p137)
		end)
		v499(p136, "StealRarities", "Steal Rarities", t14, {}, true, function(p138)
			v5.SetRarities(p138)
		end)

		if #v520 > 0 then
			v499(p136, "StealZones", "Steal From Zones", v520, {}, true, function(p139)
				v5.SetZones(p139, v521)
			end)
		end

		v495(p136, "StealDelay", "Steal Cooldown", 0.1, 10, 0.6, 0.1, function(p140)
			v5.SetDelay(p140)
		end)
		p136:Section({
			Title = "Travel"
		})
		v499(p136, "StealMode", "Travel Mode", {
			"Teleport",
			"Glide"
		}, "Teleport", false, function(p141)
			v5.SetMode(v511(p141))
		end)
		v495(p136, "TweenSpeed", "Glide Speed", 10, 2000, 500, 10, function(p142)
			v5.SetTweenSpeed(p142)
		end)

		local thread2 = task.spawn(function()
			if not NeoxHubSwingForEggs.Unloaded then
				repeat
					pcall(function()
						local v581, v582 = v14()

						v488(v579, t27, "farm", string.format("Eggs %d/%d  |  Pets %d/%d  |  %s", #v581, v373(), #v582, State.PlotCapacity or 0, tostring(State.Status)))
					end)

					while State.Notifications and #State.Notifications > 0 do
						local v583 = table.remove(State.Notifications, 1)

						v485(v583.text, v583.time)
					end

					task.wait(0.3)
				until NeoxHubSwingForEggs.Unloaded
			end
		end)

		NeoxHubSwingForEggs.Track(function()
			if coroutine.status(thread2) ~= "dead" then
				pcall(task.cancel, thread2)
			end
		end)
	end
	local function v584(p143)
		p143:Section({
			Title = "Hatching"
		})
		v490(p143, "AutoHatch", "Auto Hatch Eggs", false, function(p144)
			v54.SetEnabled(p144)
		end)
		v495(p143, "HatchDelay", "Hatch Check Cooldown", 0.5, 30, 3, 0.1, function(p145)
			v54.SetDelay(p145)
		end)
		p143:Section({
			Title = "Planting"
		})
		v490(p143, "AutoPlace", "Auto Plant Eggs", false, function(p146)
			v1.SetEnabled(p146)
		end)
		v499(p143, "PlaceRarities", "Plant Rarities", t14, {}, true, function(p147)
			v1.SetRarities(p147)
		end)
		v495(p143, "PlaceDelay", "Plant Cooldown", 0.5, 30, 2, 0.1, function(p148)
			v1.SetDelay(p148)
		end)
		p143:Section({
			Title = "Pets"
		})
		v490(p143, "AutoEquipBest", "Auto Equip Best Pets", false, function(p149)
			v4.SetEnabled(p149)
		end)
		v495(p143, "EquipBestDelay", "Equip Cooldown", 10, 120, 12, 1, function(p150)
			v4.SetDelay(p150)
		end)
	end
	local function v585(p151)
		local u586 = false

		p151:Section({
			Title = "Auto Sell"
		})
		v490(p151, "AutoSell", "Auto Sell", false, function(p152)
			v35.SetEnabled(p152)
		end)
		v499(p151, "SellMode", "Sell From", {
			"Backpack",
			"Plot Pets"
		}, "Backpack", false, function(p153)
			v35.SetMode(v512(p153))
		end)
		v495(p151, "SellMinimum", "Min Items Before Selling", 1, 30, 1, 1, function(p154)
			v35.SetMinimum(p154)
		end)
		v495(p151, "SellDelay", "Sell Cooldown", 1, 300, 30, 1, function(p155)
			v35.SetDelay(p155)
		end)
		v490(p151, "SellTeleport", "Teleport To Seller", true, function(p156)
			v35.SetTeleport(p156)
		end)
		p151:Section({
			Title = "Manual"
		})
		p151:Button({
			Title = "Sell Now",
			Callback = function()
				if u586 then
					return
				end

				u586 = true
				task.spawn(function()
					local v587 = v35.mode == "Equipped" and "Equipped" or "Inventory"
					local ok2, result = pcall(v35.SellNow, v587)

					u586 = false

					if ok2 and result then
						u10("Sold your " .. string.lower(v587))
						v485("Sold your " .. string.lower(v587), 3, "check")
					else
						v485("Could not sell right now. Try again.", 4, "x")
					end
				end)
			end
		})
	end
	local function v590(p157)
		p157:Section({
			Title = "Progression"
		})
		v490(p157, "AutoTreadmill", "Auto Buy Treadmill Upgrades", false, function(p158)
			v23.SetEnabled(p158)
		end)
		v490(p157, "AutoSlots", "Auto Buy Pet Slots", false, function(p159)
			v19.SetEnabled(p159)
		end)
		v490(p157, "AutoIndex", "Auto Claim Index Rewards", false, function(p160)
			v34.SetEnabled(p160)
		end)
		p157:Section({
			Title = "Suit Shop"
		})
		v490(p157, "AutoSuits", "Auto Buy Suits", false, function(p161)
			v18.SetEnabled(p161)
		end)

		if #v522 > 0 then
			v499(p157, "SuitTargets", "Suits To Buy", v522, {}, true, function(p162)
				v18.SetTargets(p162)
			end)
		end
	end
	local function v591(p163)
		local t28 = {}
		local t29 = {}
		local t30 = {}
		local t31 = {}
		local t32 = {}

		local function v597()
			for k, v in t28, nil, nil do
				if k.Parent then
					k.CanCollide = v
				end
			end

			table.clear(t28)
		end
		local function v600()
			for k, v in t29, nil, nil do
				if k.Parent and k.WalkSpeed == t19.WalkSpeed then
					k.WalkSpeed = v
				end
			end

			table.clear(t29)
		end
		local function v603()
			for k, v in t30, nil, nil do
				if k.Parent then
					k.PlatformStand = v
				end
			end

			table.clear(t30)
		end
		local function v606(p164)
			if not p164:IsA("ProximityPrompt") then
				return
			end

			if t31[p164] == nil then
				t31[p164] = {
					HoldDuration = p164.HoldDuration,
					MaxActivationDistance = p164.MaxActivationDistance,
					RequiresLineOfSight = p164.RequiresLineOfSight
				}
			end

			p164.HoldDuration = 0
			p164.MaxActivationDistance = math.max(t31[p164].MaxActivationDistance, 50)
			p164.RequiresLineOfSight = false
		end
		local function v607()
			for k, v in t31, nil, nil do
				if k.Parent then
					k.HoldDuration = v.HoldDuration
					k.MaxActivationDistance = v.MaxActivationDistance
					k.RequiresLineOfSight = v.RequiresLineOfSight
				end
			end

			table.clear(t31)
		end

		p163:Section({
			Title = "Movement"
		})
		v490(p163, "WalkSpeedEnabled", "Speed Boost", false, function(p165)
			if not p165 then
				v600()
			end
		end)
		v495(p163, "WalkSpeed", "Walk Speed", 16, 250, 32, 1)
		v490(p163, "InfJump", "Infinite Jump", false)
		v490(p163, "NoClip", "Noclip", false, function(p166)
			if not p166 then
				v597()
			end
		end)
		p163:Section({
			Title = "Flight"
		})
		v490(p163, "Fly", "Fly", false, function(p167)
			if not p167 then
				v603()
			end
		end)
		v495(p163, "FlySpeed", "Fly Speed", 10, 400, 60, 1)
		p163:Section({
			Title = "Interaction"
		})
		v490(p163, "InstantProximityPrompt", "Instant Prompts", false, function(p168)
			if p168 then
				for _, v in ipairs(v501(Workspace, "ProximityPrompt")) do
					pcall(v606, v)
				end
			else
				v607()
			end
		end)
		table.insert(t32, Workspace.DescendantAdded:Connect(function(descendant)
			if t19.InstantProximityPrompt then
				pcall(v606, descendant)
			end
		end))
		table.insert(t32, RunService.Stepped:Connect(function()
			if not NeoxHubSwingForEggs.Unloaded then
				if t19.NoClip then
					local Character = LocalPlayer.Character

					if Character then
						for _, v in ipairs(v501(Character, "BasePart")) do
							if t28[v] == nil then
								t28[v] = v.CanCollide
							end

							v.CanCollide = false
						end
					end

					return
				end
			end
		end))
		table.insert(t32, UserInputService.JumpRequest:Connect(function()
			if NeoxHubSwingForEggs.Unloaded or not t19.InfJump then
				return
			end

			local Character = LocalPlayer.Character
			local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

			if Humanoid then
				Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
			end
		end))
		table.insert(t32, RunService.RenderStepped:Connect(function(dt)
			if NeoxHubSwingForEggs.Unloaded or not (t19.WalkSpeedEnabled or t19.Fly) then
				return
			end

			local Character = LocalPlayer.Character
			local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
			local CurrentCamera = Workspace.CurrentCamera

			if t19.WalkSpeedEnabled and Humanoid then
				if t29[Humanoid] == nil then
					t29[Humanoid] = Humanoid.WalkSpeed
				end

				Humanoid.WalkSpeed = t19.WalkSpeed
			end

			if t19.Fly and HumanoidRootPart and Humanoid and CurrentCamera then
				if t30[Humanoid] == nil then
					t30[Humanoid] = Humanoid.PlatformStand
				end

				Humanoid.PlatformStand = true

				local vector32 = Vector3.zero

				if not UserInputService:GetFocusedTextBox() then
					if UserInputService:IsKeyDown(Enum.KeyCode.W) then
						vector32 += CurrentCamera.CFrame.LookVector
					end

					if UserInputService:IsKeyDown(Enum.KeyCode.S) then
						vector32 -= CurrentCamera.CFrame.LookVector
					end

					if UserInputService:IsKeyDown(Enum.KeyCode.A) then
						vector32 -= CurrentCamera.CFrame.RightVector
					end

					if UserInputService:IsKeyDown(Enum.KeyCode.D) then
						vector32 += CurrentCamera.CFrame.RightVector
					end

					if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
						vector32 += Vector3.new(0, 1, 0)
					end

					if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
						vector32 -= Vector3.new(0, 1, 0)
					end
				end

				local MoveDirection = Humanoid.MoveDirection

				if vector32.Magnitude == 0 and MoveDirection.Magnitude > 0 then
					local LookVector = CurrentCamera.CFrame.LookVector
					local vector33 = Vector3.new(LookVector.X, 0, LookVector.Z)

					vector32 = MoveDirection + Vector3.new(0, LookVector.Y * (vector33.Magnitude > 0 and MoveDirection:Dot(vector33.Unit) or 0), 0)
				end

				HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero

				if vector32.Magnitude > 0 then
					HumanoidRootPart.CFrame += vector32.Unit * t19.FlySpeed * dt
				end
			end
		end))
		NeoxHubSwingForEggs.Track(function()
			for _, v in t32, nil, nil do
				v:Disconnect()
			end

			v597()
			v600()
			v603()
			v607()
		end)
	end
	local function v627(p169)
		local t33 = {}
		local t34 = {}
		local u630
		local idleKicksBlocked = 0
		local now = os.clock()
		local u633 = false
		local n18 = 0
		local v635

		local function v636()
			local CurrentCamera = Workspace.CurrentCamera

			if not CurrentCamera then
				return false
			end

			if not pcall(function()
				VirtualUser:CaptureController()
				VirtualUser:ClickButton2(Vector2.new(0, 0), CurrentCamera.CFrame)
			end) then
				return false
			end

			idleKicksBlocked += 1
			now = os.clock()

			if v635 then
				pcall(function()
					v635:SetDesc("Idle kicks blocked: " .. idleKicksBlocked)
				end)
			end

			return true
		end
		local function v638(p170)
			pcall(function()
				GuiService:SetGameplayPausedNotificationEnabled(not p170)
			end)
			pcall(function()
				local RobloxNetworkPauseNotification = CoreGui:FindFirstChild("RobloxNetworkPauseNotification")

				if RobloxNetworkPauseNotification then
					RobloxNetworkPauseNotification.Enabled = not p170
				end
			end)

			if p170 then
				pcall(function()
					if sethiddenproperty then
						sethiddenproperty(LocalPlayer, "GameplayPaused", false)
					else
						LocalPlayer.GameplayPaused = false
					end
				end)

				return
			end
		end

		local t35 = {
			ParticleEmitter = true,
			Trail = true,
			Smoke = true,
			Fire = true,
			Sparkles = true,
			Explosion = true,
			Beam = true
		}

		local function v641(p171)
			if t35[p171.ClassName] then
				if t34[p171] == nil then
					t34[p171] = p171.Enabled
				end

				pcall(function()
					p171.Enabled = false
				end)
			end
		end
		local function v642()
			for k, v in t34, nil, nil do
				if k.Parent then
					pcall(function()
						k.Enabled = v
					end)
				end
			end

			table.clear(t34)

			if u630 then
				pcall(function()
					settings().Rendering.QualityLevel = u630.Quality
				end)
				Lighting.GlobalShadows = u630.Shadows
				Lighting.FogEnd = u630.Fog
				u630 = nil
			end
		end
		local function v645(p172)
			if not (u633 or NeoxHubSwingForEggs.Unloaded) then
				if t19.AutoReconnect then
					u633 = true

					local v646 = n18

					if not pcall(function()
						if p172 then
							TeleportService:Teleport(game.PlaceId, LocalPlayer)
						else
							TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
						end
					end) then
						u633 = false

						if not (p172 or v646 ~= n18) then
							task.delay(1.5, function()
								if v646 == n18 then
									v645(true)
								end
							end)
						end
					end

					return
				end
			end
		end

		p169:Section({
			Title = "Protection"
		})
		v490(p169, "AntiAfk", "Anti AFK", true)
		v635 = p169:Paragraph({
			Title = "AFK Counter",
			Desc = "Idle kicks blocked: 0"
		})
		v490(p169, "AntiGameplayPause", "Block Gameplay Paused", true, function(p173)
			v638(p173)
		end)
		v490(p169, "AutoReconnect", "Auto Rejoin On Kick", false)
		p169:Section({
			Title = "Performance"
		})
		v490(p169, "FpsBoost", "FPS Boost", false, function(p174)
			if p174 then
				if not u630 then
					u630 = {
						Quality = settings().Rendering.QualityLevel,
						Shadows = Lighting.GlobalShadows,
						Fog = Lighting.FogEnd
					}
				end

				pcall(function()
					settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
				end)
				Lighting.GlobalShadows = false
				Lighting.FogEnd = 9e9

				for _, v in ipairs(v501(Workspace, "ParticleEmitter,Trail,Smoke,Fire,Sparkles,Beam")) do
					pcall(v641, v)
				end
			else
				v642()
			end
		end)
		v490(p169, "Disable3D", "Disable 3D Rendering", false, function(p175)
			pcall(function()
				RunService:Set3dRenderingEnabled(not p175)
			end)
		end)
		p169:Section({
			Title = "Server"
		})
		p169:Button({
			Title = "Rejoin Server",
			Callback = function()
				pcall(function()
					if #Players:GetPlayers() <= 1 then
						TeleportService:Teleport(game.PlaceId, LocalPlayer)
					else
						TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
					end
				end)
			end
		})
		p169:Button({
			Title = "Copy Job ID",
			Callback = function()
				v486(tostring(game.JobId), "Job ID copied.")
			end
		})
		table.insert(t33, LocalPlayer.Idled:Connect(function()
			if t19.AntiAfk and not NeoxHubSwingForEggs.Unloaded then
				v636()
			end
		end))
		table.insert(t33, Workspace.DescendantAdded:Connect(function(descendant)
			if t19.FpsBoost then
				v641(descendant)
			end
		end))
		table.insert(t33, TeleportService.TeleportInitFailed:Connect(function(p176)
			if p176 == LocalPlayer and u633 then
				u633 = false

				local v649 = n18

				task.delay(3, function()
					if v649 == n18 then
						v645(true)
					end
				end)
			end
		end))
		task.spawn(function()
			local RobloxPromptGui = CoreGui:WaitForChild("RobloxPromptGui", 30)
			local promptOverlay = RobloxPromptGui and RobloxPromptGui:WaitForChild("promptOverlay", 30)

			if NeoxHubSwingForEggs.Unloaded or not promptOverlay then
				return
			end

			table.insert(t33, promptOverlay.ChildAdded:Connect(function(child)
				if child.Name == "ErrorPrompt" then
					v645(false)
				end
			end))
		end)

		local thread2 = task.spawn(function()
			while not NeoxHubSwingForEggs.Unloaded do
				if t19.AntiGameplayPause then
					v638(true)
				end

				if t19.AntiAfk and os.clock() - now >= 60 then
					v636()
				end

				task.wait(1)
			end
		end)

		NeoxHubSwingForEggs.Track(function()
			n18 += 1

			for _, v in t33, nil, nil do
				v:Disconnect()
			end

			pcall(task.cancel, thread2)
			v638(false)
			v642()
			pcall(function()
				RunService:Set3dRenderingEnabled(true)
			end)
		end)

		return v638
	end
	local function v655(p177)
		local t36 = {
			DIR = "NEOX HUB/Swing For Eggs",
			current = nil,
			savedAt = nil,
			savedText = nil,
			selected = nil,
			typed = "",
			importText = "",
			autoSave = false,
			resetArmed = 0,
			building = true
		}

		t36.PROFILES = t36.DIR .. "/profiles"
		t36.AUTOLOAD = t36.DIR .. "/autoload.txt"
		t36.canFiles = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
		t36.ensureFolders = function()
			if type(makefolder) ~= "function" then
				return false
			end

			for _, v in ipairs({
				"NEOX HUB",
				t36.DIR,
				t36.PROFILES
			}) do
				pcall(function()
					if type(isfolder) ~= "function" or not isfolder(v) then
						makefolder(v)
					end
				end)
			end

			return true
		end
		t36.clean = function(p178)
			return (string.gsub(string.gsub(string.gsub(tostring(p178 or ""), "[^%w%-_ ]", ""), "^%s+", ""), "%s+$", ""))
		end
		t36.path = function(p179)
			return t36.PROFILES .. "/" .. p179 .. ".json"
		end

		local s4 = "list"

		local function v660()
			local t37 = {}

			if type(listfiles) ~= "function" then
				return t37
			end

			local ok2, result = pcall(listfiles, t36.PROFILES)

			if not ok2 or type(result) ~= "table" then
				return t37
			end

			for _, v in ipairs(result) do
				local v666 = string.match(tostring(v), "([^/\\]+)%.json$")

				if v666 then
					table.insert(t37, v666)
				end
			end

			table.sort(t37)

			return t37
		end

		t36[s4] = v660

		local function v667(p180, p181)
			local kind = type(p180)

			if kind == "boolean" or kind == "number" or kind == "string" then
				return true
			end

			if kind == "table" then
				if (p181 or 0) < 2 then
					for k, v in pairs(p180) do
						if type(k) ~= "string" and type(k) ~= "number" then
							return false
						end

						if v667(v, (p181 or 0) + 1) then
							continue
						end

						return false
					end

					return true
				end
			end

			return false
		end

		t36.payload = function()
			local t38 = {}

			for _, v in ipairs(t20) do
				local default = t19[v.key]

				if default == nil then
					default = v.default
				end

				if default ~= nil and v667(default) then
					t38[v.key] = {
						kind = v.kind,
						value = default
					}
				end
			end

			return t38
		end

		local t39 = {
			Dropdown = 1,
			Slider = 2,
			Toggle = 3
		}

		t36.apply = function(p182)
			if type(p182) ~= "table" then
				return 0
			end

			local t40 = {}

			for _, v in ipairs(t20) do
				t40[v.key] = v
			end

			local t41 = {}

			for k, v in pairs(p182) do
				local v682 = t40[k]

				if v682 and type(v) == "table" and v.value ~= nil then
					table.insert(t41, {
						entry = v682,
						value = v.value
					})
				end
			end

			table.sort(t41, function(p183, p184)
				local v683 = t39[p183.entry.kind] or 4
				local v684 = t39[p184.entry.kind] or 4

				if v683 == v684 then
					return p183.entry.key < p184.entry.key
				end

				return v683 < v684
			end)

			local n19 = 0

			for _, v in ipairs(t41) do
				local entry = v.entry
				local value = v.value

				if pcall(function()
					if entry.kind == "Toggle" then
						entry.element:Set(value == true)
					elseif entry.kind == "Slider" then
						entry.element:Set(tonumber(value) or entry.default)
					else
						entry.element:Select(value)
					end
				end) then
					n19 += 1
				end
			end

			return n19
		end
		t36.encode = function(p185)
			local ok2, result = pcall(function()
				return HttpService:JSONEncode(p185)
			end)
			local v692 = ok2 and result or nil

			return v692
		end
		t36.decode = function(p186)
			local ok2, result = pcall(function()
				return HttpService:JSONDecode(p186)
			end)
			local v695 = ok2 and result or nil

			return v695
		end
		t36.ago = function(p187)
			if not p187 then
				return "never"
			end

			local v696 = math.max(0, math.floor(os.clock() - p187))

			if v696 < 60 then
				return v696 .. "s ago"
			end

			if v696 < 3600 then
				return math.floor(v696 / 60) .. "m ago"
			end

			return math.floor(v696 / 3600) .. "h ago"
		end
		t36.autoName = function()
			if not t36.canFiles then
				return nil
			end

			local ok2, result = pcall(isfile, t36.AUTOLOAD)

			if not ok2 or not result then
				return nil
			end

			local ok3, result2 = pcall(readfile, t36.AUTOLOAD)
			local v701 = ok3 and t36.clean(result2) or ""

			return v701 ~= "" and v701 or nil
		end
		t36.status = function()
			if not t36.statusRef then
				return
			end

			local v703 = "Current: " .. (t36.current or "none loaded")
			local v704 = "Last saved: " .. t36.ago(t36.savedAt)
			local autoLoad = t36.autoName() or "off"
			local t42 = {
				v703,
				v704,
				"Auto load: " .. autoLoad
			}

			if not t36.canFiles then
				t42 = {
					"Your executor cannot save files.",
					"Use Export / Import with the clipboard instead."
				}
			end

			pcall(function()
				t36.statusRef:SetDesc(table.concat(t42, "\n"))
			end)
		end
		t36.refresh = function(p188)
			if not t36.drop then
				return
			end

			local v706 = t36.list()

			pcall(function()
				t36.drop:Refresh(v706)
			end)

			if p188 and table.find(v706, p188) then
				t36.selected = p188
				pcall(function()
					t36.drop:Select(p188)
				end)
			end
		end

		local s5 = "save"

		local function v708(p189, p190)
			local v709 = t36.clean(p189)

			if v709 == "" then
				v484("Config", "Type a config name first.", "triangle-alert")

				return false
			end

			local v710 = t36.encode(t36.payload())

			if not t36.canFiles or not v710 or not t36.ensureFolders() or not pcall(writefile, t36.path(v709), v710) then
				v484("Save Failed", t36.canFiles and "Could not write the config file." or "Your executor does not support saving files.", "triangle-alert")

				return false
			end

			t36.current = v709
			t36.savedAt = os.clock()
			t36.savedText = v710

			if not p190 then
				v484("Config Saved", "Saved as \"" .. v709 .. "\".", "check")
			end

			t36.refresh(v709)
			t36.status()

			return true
		end

		t36[s5] = v708
		t36.load = function(p191, p192)
			local v711 = t36.clean(p191)
			local ok2, result = pcall(readfile, t36.path(v711))
			local v714 = ok2 and t36.decode(result) or nil

			if type(v714) ~= "table" then
				if not p192 then
					v484("Load Failed", "Could not read \"" .. v711 .. "\".", "triangle-alert")
				end

				return false
			end

			local v715 = t36.apply(v714)

			t36.current = v711
			t36.savedText = t36.encode(t36.payload())

			if not p192 then
				v484("Config Loaded", "\"" .. v711 .. "\": applied " .. v715 .. " settings.", "check")
			end

			t36.status()

			return true, v715
		end

		local function v716()
			if t36.selected then
				return true
			end

			v484("Config", "Pick a config in Select Config first.", "triangle-alert")

			return false
		end

		p177:Section({
			Title = "Status"
		})
		t36.statusRef = p177:Paragraph({
			Title = "Config",
			Desc = ""
		})
		p177:Section({
			Title = "My Configs"
		})
		t36.drop = p177:Dropdown({
			Title = "Select Config",
			Values = t36.list(),
			Value = nil,
			Callback = function(p193)
				local v717 = type(p193) == "table" and p193[1] or p193

				t36.selected = v717 and t36.clean(v717) or nil
			end
		})
		p177:Input({
			Title = "Config Name",
			Value = "",
			Placeholder = "e.g. AFK Farm",
			Callback = function(p194)
				t36.typed = tostring(p194 or "")
			end
		})
		p177:Button({
			Title = "Save As New / Update",
			Callback = function()
				local selected = t36.clean(t36.typed)

				if selected == "" then
					selected = t36.selected or ""
				end

				t36.save(selected)
			end
		})
		p177:Button({
			Title = "Load Selected",
			Callback = function()
				if v716() then
					t36.load(t36.selected)
				end
			end
		})
		p177:Button({
			Title = "Overwrite Selected",
			Callback = function()
				if v716() then
					t36.save(t36.selected)
				end
			end
		})
		p177:Button({
			Title = "Rename Selected",
			Callback = function()
				if not v716() then
					return
				end

				local selected = t36.selected
				local v720 = t36.clean(t36.typed)

				if v720 == "" or v720 == selected then
					v484("Config", "Type the new name in Config Name first.", "triangle-alert")

					return
				end

				local ok2, result = pcall(readfile, t36.path(selected))

				if not ok2 or type(result) ~= "string" or not pcall(writefile, t36.path(v720), result) then
					v484("Rename Failed", "Could not rename that config.", "triangle-alert")

					return
				end

				if type(delfile) == "function" then
					pcall(delfile, t36.path(selected))
				end

				if t36.autoName() == selected then
					pcall(writefile, t36.AUTOLOAD, v720)
				end

				if t36.current == selected then
					t36.current = v720
				end

				v484("Config", "Renamed to \"" .. v720 .. "\".", "check")
				t36.refresh(v720)
				t36.status()
			end
		})
		p177:Button({
			Title = "Delete Selected",
			Callback = function()
				if not v716() then
					return
				end

				local selected = t36.selected
				local ok2, result = pcall(isfile, t36.path(selected))

				if not t36.canFiles or type(delfile) ~= "function" or not ok2 or not result then
					v484("Delete Failed", "Could not delete that config.", "triangle-alert")

					return
				end

				pcall(delfile, t36.path(selected))

				if t36.autoName() == selected then
					pcall(delfile, t36.AUTOLOAD)
				end

				if t36.current == selected then
					t36.current = nil
				end

				v484("Config", "Deleted \"" .. selected .. "\".", "check")
				t36.selected = nil
				t36.refresh()
				t36.status()
			end
		})
		p177:Section({
			Title = "Automatic"
		})
		p177:Toggle({
			Title = "Auto Load Selected Config On Start",
			Value = t36.autoName() ~= nil,
			Callback = function(p195)
				if t36.building then
					return
				end

				if p195 and t36.autoName() and not (t36.selected or t36.current) then
					return
				end

				if p195 then
					local selected = t36.selected or t36.current

					if not selected then
						v484("Config", "Pick or save a config first, then turn this on.", "triangle-alert")

						return
					end

					t36.ensureFolders()
					pcall(writefile, t36.AUTOLOAD, selected)
					v484("Config", "\"" .. selected .. "\" will load when the script starts.", "check")
				elseif t36.canFiles and type(delfile) == "function" then
					pcall(delfile, t36.AUTOLOAD)
				end

				t36.status()
			end
		})
		p177:Toggle({
			Title = "Auto Save Current Config",
			Value = false,
			Callback = function(p196)
				if t36.building then
					return
				end

				t36.autoSave = p196 == true

				if t36.autoSave and not t36.current then
					v484("Config", "Load or save a config first; auto save keeps that one up to date.", "info")
				end
			end
		})
		p177:Section({
			Title = "Clipboard"
		})
		p177:Button({
			Title = "Export Settings To Clipboard",
			Callback = function()
				local v727 = t36.encode(t36.payload())
				local setclipboard_ = setclipboard or toclipboard

				if not v727 or type(setclipboard_) ~= "function" or not pcall(setclipboard_, v727) then
					v484("Export Failed", "Your executor does not support the clipboard.", "triangle-alert")

					return
				end

				v484("Exported", "Settings copied to clipboard.", "check")
			end
		})
		p177:Input({
			Title = "Paste Settings",
			Value = "",
			Placeholder = "Paste exported settings here",
			Callback = function(p197)
				t36.importText = tostring(p197 or "")
			end
		})
		p177:Button({
			Title = "Import Pasted Settings",
			Callback = function()
				local v729 = string.match(tostring(t36.importText or ""), "^%s*(.-)%s*$")

				if v729 == "" then
					v484("Import Failed", "Paste exported settings into the box first.", "triangle-alert")

					return
				end

				local v730 = t36.decode(v729)

				if type(v730) ~= "table" then
					v484("Import Failed", "That is not valid exported settings.", "triangle-alert")

					return
				end

				local v731 = t36.apply(v730)

				if v731 ~= 0 then
					v484("Imported", "Applied " .. v731 .. " settings. Save them as a config to keep them.", "check")

					return
				end

				v484("Import Failed", "Nothing in there matched this script.", "triangle-alert")
			end
		})
		p177:Section({
			Title = "Reset"
		})
		p177:Button({
			Title = "Reset All Settings To Default",
			Callback = function()
				if os.clock() - t36.resetArmed > 4 then
					t36.resetArmed = os.clock()
					v484("Reset", "Tap again within 4 seconds to reset every setting to default.", "triangle-alert")

					return
				end

				t36.resetArmed = 0

				local t43 = {}

				for _, v in ipairs(t20) do
					if v.default ~= nil then
						t43[v.key] = {
							kind = v.kind,
							value = v.default
						}
					end
				end

				local v735 = t36.apply(t43)

				t36.current = nil
				t36.status()
				v484("Reset", "Reset " .. v735 .. " settings to default.", "check")
			end
		})
		t36.building = false
		t36.status()
		task.spawn(function()
			while true do
				if NeoxHubSwingForEggs.Unloaded then
					return
				end

				task.wait(60)

				if NeoxHubSwingForEggs.Unloaded then
					return
				end

				if t36.autoSave and t36.current and t36.canFiles then
					break
				end

				t36.status()
			end

			local exitTo

			repeat
				local v737 = t36.encode(t36.payload())

				if v737 then
					if v737 ~= t36.savedText then
						t36.save(t36.current, true)
					end
				end

				exitTo = nil

				while true do
					t36.status()

					if NeoxHubSwingForEggs.Unloaded then
						break
					end

					task.wait(60)

					if NeoxHubSwingForEggs.Unloaded then
						break
					end

					if t36.autoSave and t36.current and t36.canFiles then
						exitTo = 1

						break
					end
				end
			until exitTo ~= 1
		end)

		return t36
	end
	local function v738(p198)
		p198:Section({
			Title = "Appearance"
		})

		local t44 = {}

		pcall(function()
			local t45 = {}

			for k, v in pairs(v471:GetThemes()) do
				local Name = type(k) == "string" and k or type(v) == "string" and v or type(v) == "table" and v.Name or nil

				if not (type(Name) ~= "string" or t45[Name]) then
					t45[Name] = true
					table.insert(t44, Name)
				end
			end
		end)
		table.sort(t44)

		if not table.find(t44, "NEOX") then
			table.insert(t44, 1, "NEOX")
		end

		v499(p198, "Theme", "Theme", t44, "NEOX", false, function(p199)
			pcall(function()
				v471:SetTheme(p199)
			end)
		end)
		v490(p198, "SeeThrough", "See-Through Window", false, function(p200)
			pcall(function()
				v478:ToggleTransparency(p200)
			end)
		end)
		v495(p198, "MenuScale", "Menu Size", 0.7, 1.3, 1, 0.05, function(p201)
			pcall(function()
				v478:SetUIScale(p201)
			end)
		end)
		v499(p198, "MenuKey", "Menu Key", {
			"Q",
			"E",
			"R",
			"T",
			"F",
			"G",
			"H",
			"Z",
			"X",
			"C",
			"K",
			"RightShift",
			"LeftAlt",
			"RightAlt",
			"RightControl",
			"Insert",
			"Home",
			"End",
			"Delete",
			"F6",
			"F7",
			"F8"
		}, "Q", false, function(p202)
			local v744 = typeof(p202) == "EnumItem" and p202 or Enum.KeyCode[tostring(p202)]

			if v744 then
				pcall(function()
					v478:SetToggleKey(v744)
				end)
			end
		end)
		v490(p198, "Alerts", "Pop-up Alerts", true, function(p203)
			t18.alerts = p203
		end)
		p198:Section({
			Title = "About"
		})
		p198:Paragraph({
			Title = "NEOX HUB - Swing For Eggs",
			Desc = "Toggle the window with the key selected above (default: Q).",
			Image = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
			ImageSize = 40
		})
		p198:Button({
			Title = "Unload Script",
			Callback = function()
				pcall(NeoxHubSwingForEggs.Unload)
			end
		})
	end

	local v745 = v478:Tab({
		Title = "Home",
		Icon = "house"
	})

	v523(v745)
	task.wait()
	v577(v478:Tab({
		Title = "Farm",
		Icon = "egg"
	}))
	task.wait()
	v584(v478:Tab({
		Title = "Plot",
		Icon = "sprout"
	}))
	task.wait()
	v585(v478:Tab({
		Title = "Sell",
		Icon = "coins"
	}))
	task.wait()
	v590(v478:Tab({
		Title = "Upgrades",
		Icon = "trending-up"
	}))
	task.wait()
	v591(v478:Tab({
		Title = "Player",
		Icon = "user"
	}))
	task.wait()

	local v746 = v627(v478:Tab({
		Title = "Misc",
		Icon = "wrench"
	}))

	task.wait()

	local v747 = v655(v478:Tab({
		Title = "Config",
		Icon = "save"
	}))

	task.wait()
	v738(v478:Tab({
		Title = "Settings",
		Icon = "settings"
	}))

	if NeoxHubSwingForEggs.Unloaded then
		return
	end

	v5.SetMode(v511(t19.StealMode))
	v5.SetTweenSpeed(t19.TweenSpeed)
	v5.SetDelay(t19.StealDelay)
	v5.SetZones(t19.StealZones, v521)
	v5.SetRarities(t19.StealRarities)
	v1.SetRarities(t19.PlaceRarities)
	v1.SetDelay(t19.PlaceDelay)
	v54.SetDelay(t19.HatchDelay)
	v35.SetMode(v512(t19.SellMode))
	v35.SetMinimum(t19.SellMinimum)
	v35.SetDelay(t19.SellDelay)
	v35.SetTeleport(t19.SellTeleport)
	v18.SetTargets(t19.SuitTargets)
	v4.SetDelay(t19.EquipBestDelay)
	v5.SetEnabled(t19.AutoSteal)
	v1.SetEnabled(t19.AutoPlace)
	v54.SetEnabled(t19.AutoHatch)
	v4.SetEnabled(t19.AutoEquipBest)
	v35.SetEnabled(t19.AutoSell)
	v34.SetEnabled(t19.AutoIndex)
	v18.SetEnabled(t19.AutoSuits)
	v23.SetEnabled(t19.AutoTreadmill)
	v19.SetEnabled(t19.AutoSlots)
	v746(t19.AntiGameplayPause)
	pcall(function()
		v478:SelectTab(1)
	end)
	v484("NEOX HUB - Swing For Eggs", "Loaded Successfully!", "square-check-big", 5)
	task.delay(1, function()
		if NeoxHubSwingForEggs.Unloaded then
			return
		end

		local v748 = v747.autoName()

		if not v748 then
			return
		end

		local v749, v750 = v747.load(v748, true)

		if v749 then
			v747.refresh(v748)
			v484("Config Auto-Loaded", "\"" .. v748 .. "\": applied " .. tostring(v750) .. " settings.", "check")
		end
	end)
end

v462()