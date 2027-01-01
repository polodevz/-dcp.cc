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

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local LocalPlayer = Players.LocalPlayer

local function v14()
	local ok, result = pcall(function()
		return getgenv()
	end)
	local v17 = ok and type(result) == "table" and result

	v17 = v17 or _G

	return v17
end

local v18 = v14()

if type(v18.NEOX_OBSES_Unload) == "function" then
	pcall(v18.NEOX_OBSES_Unload)
end

local function v19()
	local t1 = {
		"https://github.com/hassanxzayn-lua/Nucleus-UI/releases/latest/download/NucleusUI.lua",
		"https://github.com/hassanxzayn-lua/Nucleus-UI/releases/download/v4.14.1/NucleusUI.lua"
	}

	for i = 1, 4 do
		local ok, result = pcall(game.HttpGet, game, t1[(i - 1) % #t1 + 1])

		if ok and type(result) == "string" and #result > 1000 then
			local chunk = loadstring(result)

			if chunk then
				local ok2, result2 = pcall(chunk)

				if ok2 and type(result2) == "table" and result2.CreateWindow then
					return result2
				end
			end
		end

		task.wait(1)
	end

	return nil
end

local v27 = v19()

do
	if not v27 then
		pcall(function()
			game:GetService("StarterGui"):SetCore("SendNotification", {
				Title = "NEOX HUB",
				Text = "Could not download the UI. Check your internet and run the script again.",
				Duration = 10
			})
		end)

		return
	end
end

local t2 = {
	alive = true,
	fxHidden = {},
	tried = {},
	startClock = os.clock(),
	start = {},
	stages = 0,
	deaths = 0,
	teleports = 0,
	blocked = 0,
	trails = 0,
	lastStage = nil,
	lastBest = nil,
	milestone = nil
}
local t3 = {
	autoFarm = false,
	farmDelay = 1,
	stopAt = 0,
	farmFromBest = false,
	farmRespawn = false,
	autoTrails = false,
	equipBest = false,
	godMode = false,
	speedOn = false,
	speed = 32,
	jumpOn = false,
	jumpPower = 70,
	infJump = false,
	fly = false,
	flySpeed = 60,
	noclip = false,
	clickTp = false,
	antiVoid = false,
	gravityOn = false,
	gravity = 196,
	finishEsp = false,
	finishBeam = false,
	killEsp = false,
	checkpointEsp = false,
	fullBright = false,
	noFog = false,
	overlay = false,
	fovOn = false,
	fov = 90,
	noParticles = false,
	lowGraphics = false,
	bgNoRender = false,
	hidePlayers = false,
	hideBoards = false,
	webhook = "",
	hookStage = false,
	hookEvery = 10,
	hookDone = false,
	hookReport = false,
	reportEvery = 30,
	pingHop = false,
	hopPing = 400,
	antiAfk = false,
	autoReconnect = false,
	fpsCapOn = false,
	fps = 240
}

local function v30(p1)
	return t3[p1] == true
end

local t4 = {}
local t5 = {}

local function v33(p2, p3)
	local connection = p2:Connect(function(...)
		pcall(p3, ...)
	end)

	table.insert(t4, connection)

	return connection
end
local function v35(p4, p5, p6)
	if t5[p4] then
		return
	end

	local t6 = {}

	t5[p4] = t6
	task.spawn(function()
		while t2.alive and t5[p4] == t6 do
			pcall(p6)

			if t5[p4] ~= t6 then
				break
			end

			task.wait(p5 and p5 > 0 and p5 or nil)
		end
	end)
end
local function v37(p7)
	t5[p7] = nil
end
local function v38(p8, p9, p10)
	pcall(function()
		v27:Notify(p8, p9, p10 or "Info", 4)
	end)
end
local function v39(p11, p12)
	local v40 = t2.tried[p11]

	if v40 then
		if os.clock() < v40 then
			return true
		end
	end

	if p12 then
		t2.tried[p11] = os.clock() + p12
	end

	return false
end
local function v41(p13, p14)
	return tonumber(p13) or p14 or 0
end
local function v42(p15)
	local v43 = math.max(math.floor(p15), 0)
	local v44 = v43 // 3600
	local v45 = v43 % 3600 // 60
	local v46 = v43 % 60

	if v44 > 0 then
		return string.format("%dh %02dm", v44, v45)
	end

	return string.format("%dm %02ds", v45, v46)
end
local function v47()
	local Character = LocalPlayer.Character

	return Character and Character:FindFirstChild("HumanoidRootPart")
end
local function v49(p16)
	local v50 = tonumber(p16) or 0

	if v50 == v50 then
		if v50 ~= math.huge then
			local t7 = {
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
				"Dc",
				"Ud",
				"Dd",
				"Td",
				"Qad",
				"Qid",
				"Sxd",
				"Spd",
				"Ocd",
				"Nod",
				"Vg"
			}
			local n1 = 1

			while math.abs(v50) >= 1000 and n1 < #t7 do
				v50 /= 1000
				n1 += 1
			end

			if math.abs(v50) >= 1000 then
				return string.format("%.2e", v50)
			end

			if n1 == 1 then
				return tostring(math.floor(v50 + 0.5))
			end

			return string.format("%.2f", v50):gsub("%.?0+$", "") .. t7[n1]
		end
	end

	return "0"
end
local function v53()
	return LocalPlayer.Character
end
local function v54()
	local v55 = v53()

	return v55 and v55:FindFirstChildOfClass("Humanoid")
end

local t8 = {
	remote = function(p17)
		local Remotes = ReplicatedStorage:FindFirstChild("Remotes")

		return Remotes and Remotes:FindFirstChild(p17) or ReplicatedStorage:FindFirstChild(p17)
	end
}

do
	t8.fire = function(p18, ...)
		local v58 = t8.remote(p18)

		if v58 then
			if v58:IsA("RemoteEvent") then
				local v59 = table.pack(...)

				local function v60()
					v58:FireServer(table.unpack(v59, 1, v59.n))
				end

				return pcall(v60)
			end
		end

		return false
	end
end

t8.config = function()
	if t8.cfg then
		return t8.cfg
	end

	local Shared = ReplicatedStorage:FindFirstChild("Shared")
	local StageConfig = Shared and Shared:FindFirstChild("StageConfig")

	if StageConfig then
		local ok, cfg = pcall(require, StageConfig)

		if ok and type(cfg) == "table" then
			t8.cfg = cfg
		end
	end

	return t8.cfg
end
t8.trailConfig = function()
	if t8.tcfg then
		return t8.tcfg
	end

	local Shared = ReplicatedStorage:FindFirstChild("Shared")
	local TrailConfig = Shared and Shared:FindFirstChild("TrailConfig")

	if TrailConfig then
		local ok, tcfg = pcall(require, TrailConfig)

		if ok and type(tcfg) == "table" then
			t8.tcfg = tcfg
		end
	end

	return t8.tcfg or {}
end

do
	t8.stage = function()
		local attribute = LocalPlayer:GetAttribute("SelectedStage")

		return type(attribute) == "number" and attribute or nil
	end
end

t8.best = function()
	local leaderstats = LocalPlayer:FindFirstChild("leaderstats")
	local Stage = leaderstats and leaderstats:FindFirstChild("Stage")

	return Stage and tonumber(Stage.Value) or t8.stage() or 0
end
t8.stats = function()
	local t9 = {}
	local leaderstats = LocalPlayer:FindFirstChild("leaderstats")
	local children = leaderstats and leaderstats:GetChildren() or {}

	for _, child in ipairs(children) do
		if child:IsA("ValueBase") then
			table.insert(t9, {
				name = child.Name,
				value = child.Value
			})
		end
	end

	return t9
end

do
	t8.course = function(p19)
		local Checkpoints = workspace:FindFirstChild("Checkpoints")

		if Checkpoints then
			if p19 then
				local v78

				for _, child in ipairs(Checkpoints:GetChildren()) do
					local v81 = tonumber(child.Name)

					if v81 and v81 <= p19 and (not v78 or v78 < v81) then
						v78 = v81
					end
				end

				return v78
			end
		end

		return nil
	end
end

t8.last = function()
	local Checkpoints = workspace:FindFirstChild("Checkpoints")
	local n2 = 0
	local children = Checkpoints and Checkpoints:GetChildren() or {}

	for _, child in ipairs(children) do
		local v87 = tonumber(child.Name)

		if v87 and n2 < v87 then
			n2 = v87
		end
	end

	return n2
end
t8.finish = function(p20)
	local v88 = t8.course(p20 or t8.stage())
	local Finishes = workspace:FindFirstChild("Finishes")
	local v90 = v88 and Finishes and Finishes:FindFirstChild(tostring(v88))

	return v90 and v90:IsA("BasePart") and v90 or nil
end
t8.checkpoint = function(p21)
	local v91 = t8.course(p21 or t8.stage())
	local Checkpoints = workspace:FindFirstChild("Checkpoints")
	local v93 = v91 and Checkpoints and Checkpoints:FindFirstChild(tostring(v91))

	return v93 and v93:IsA("BasePart") and v93 or nil
end
t8.scale = function(p22)
	local v94 = t8.config()
	local v95 = p22 or t8.stage() or 0

	if v94 and type(v94.GetScale) == "function" then
		local ok, result = pcall(v94.GetScale, v95)

		if ok and tonumber(result) then
			return result
		end
	end

	return 1 / 1.05 ^ v95
end
t8.sizeText = function(p23)
	local v98 = t8.scale(p23)

	if v98 >= 0.1 then
		return string.format("%.2fx", v98)
	end

	if v98 >= 0.01 then
		return string.format("%.3fx", v98)
	end

	return string.format("%.4fx", v98)
end
t8.feet = function()
	local v99 = v54()
	local v100 = v47()

	if v99 and v100 then
		return v100.Size.Y / 2 + v99.HipHeight + (v99.RigType == Enum.HumanoidRigType.R6 and 2 or 0)
	end

	return 3
end
t8.alive = function()
	local v101 = v54()
	local v102 = v101 ~= nil and v101.Health > 0

	return v102 and v47() ~= nil
end
t8.place = function(p24)
	local v103 = v53()
	local v104 = v47()

	if not v103 or not v104 then
		return false
	end

	local v105 = v54()

	if v105 and v105.Sit then
		v105.Sit = false
	end

	pcall(function()
		v103:PivotTo(p24)
		v104.AssemblyLinearVelocity = Vector3.zero
		v104.AssemblyAngularVelocity = Vector3.zero
	end)
	t2.teleports += 1

	return true
end
t8.onTop = function(p25)
	return CFrame.new(p25.Position + Vector3.new(0, p25.Size.Y / 2 + t8.feet(), 0)) * p25.CFrame.Rotation
end

do
	t8.toFinish = function()
		local v106 = t8.finish()

		if v106 then
			return t8.place(t8.onTop(v106))
		end

		return false, "Can't find this stage's finish yet."
	end
end

t8.toCheckpoint = function()
	local v107 = t8.checkpoint()

	if v107 then
		return t8.place(t8.onTop(v107))
	end

	return false, "Can't find your checkpoint yet."
end
t8.touch = function(p26)
	local v108 = v47()

	if v108 then
		if p26 then
			if type(firetouchinterest) == "function" then
				pcall(firetouchinterest, v108, p26, 0)
				task.wait()
				pcall(firetouchinterest, v108, p26, 1)
			end

			return
		end
	end
end
t8.select = function(p27)
	local v109 = t8.stage()

	if not v109 then
		return false, "Your stage hasn't loaded yet."
	end

	local v110 = math.clamp(math.floor(p27), 0, t8.best())
	local v111 = v110 - v109

	if v111 == 0 then
		return true
	end

	local n3 = 0

	while v111 ~= 0 and n3 < 60 do
		if t2.alive then
			n3 += 1

			local v113 = math.clamp(v111, -10, 10)

			if math.abs(v113) >= 10 then
				v113 = v113 > 0 and 10 or -10
			end

			t8.fire("SelectStage", v113)

			local now = os.clock()
			local v115 = t8.stage()

			while os.clock() - now < 1.5 and t8.stage() == v115 do
				task.wait(0.05)
			end

			local v116 = t8.stage()

			if v116 ~= v115 then
				v111 = v110 - v116

				continue
			end
		end

		break
	end

	return t8.stage() == v110, t8.stage() ~= v110 and "The game didn't let you go there." or nil
end

local t10 = {
	note = "Off",
	busy = false
}

do
	t10.complete = function()
		if t10.busy then
			return false, "Already finishing a stage."
		end

		local v118 = t8.stage()

		if not v118 then
			return false, "Your stage hasn't loaded yet."
		end

		if t8.last() <= v118 then
			return false, "You already finished every stage."
		end

		if not t8.alive() then
			return false, "Wait for your character to spawn."
		end

		local v119 = t8.finish(v118)

		if not v119 then
			return false, "Can't find this stage's finish yet."
		end

		t10.busy = true

		local ok = pcall(function()
			t8.place(t8.onTop(v119))
			task.wait(0.05)

			local v121 = v47()

			if v121 then
				t8.place(CFrame.new(v119.Position + Vector3.new(0, v119.Size.Y / 2 + v121.Size.Y / 2 - 0.15, 0)) * v121.CFrame.Rotation)
			end

			t8.touch(v119)
			t8.fire("ReachFinish", v118)

			local now = os.clock()

			while os.clock() - now < 3 do
				if t8.stage() ~= v118 or not t2.alive then
					break
				end

				task.wait(0.05)
			end
		end)

		t10.busy = false

		if not ok then
			return false, "Something went wrong, trying again."
		end

		if t8.stage() == v118 then
			return false, "The game didn't count that finish yet."
		end

		return true
	end
end

do
	t10.step = function()
		if not v30("autoFarm") then
			return
		end

		local v123 = t8.stage()

		if not v123 then
			t10.note = "Waiting for your stage to load"

			return
		end

		if t8.last() <= v123 then
			t10.note = "You finished every stage!"

			return
		end

		local v124 = v41(t3.stopAt, 0)

		if v124 > 0 and v124 <= v123 then
			t10.note = "Reached stage " .. v123 .. ", stopped like you asked"

			return
		end

		if not t8.alive() then
			t10.note = "Waiting to respawn"

			return
		end

		local v125 = t8.best()

		if v30("farmFromBest") then
			if v123 < v125 and not v39("toBest", 5) then
				t10.note = "Going to your highest stage (" .. v125 .. ")"
				t8.select(v125)

				return
			end
		end

		t10.note = "Finishing stage " .. v123 .. "  (" .. t8.sizeText(v123) .. " world)"

		local v126, v127 = t10.complete()

		if v126 then
			t10.note = "Finished stage " .. v123 .. ", now on " .. tostring(t8.stage())
			task.wait(math.max(v41(t3.farmDelay, 1), 0.1))
		else
			t10.note = tostring(v127 or "Retrying")

			if v30("farmRespawn") and t8.alive() and not v39("farmRespawn", 15) then
				local v128 = v54()

				if v128 then
					v128.Health = 0
				end
			end

			task.wait(0.5)
		end
	end
end

local t11 = {
	owned = {},
	equipped = nil,
	stage = 0,
	synced = false,
	note = "Idle"
}

do
	t11.hook = function()
		if t11.bound then
			return
		end

		local TrailStateSync = ReplicatedStorage:FindFirstChild("TrailStateSync")

		if TrailStateSync then
			if TrailStateSync:IsA("RemoteEvent") then
				t11.bound = true
				v33(TrailStateSync.OnClientEvent, function(p28)
					if typeof(p28) == "table" then
						t11.owned = type(p28.owned) == "table" and p28.owned or {}
						t11.equipped = p28.equipped
						t11.stage = tonumber(p28.stage) or t11.stage
						t11.synced = true
					end
				end)
			end
		end

		local RequestTrailSync = ReplicatedStorage:FindFirstChild("RequestTrailSync")

		if RequestTrailSync and RequestTrailSync:IsA("RemoteEvent") then
			pcall(RequestTrailSync.FireServer, RequestTrailSync)
		end
	end
end

t11.list = function()
	local t12 = {}

	for k, v in pairs(t8.trailConfig()) do
		if type(v) == "table" then
			table.insert(t12, {
				name = k,
				kind = v.kind,
				unlock = tonumber(v.UnlockStage) or 0
			})
		end
	end

	table.sort(t12, function(p29, p30)
		if p29.kind == p30.kind then
			return p29.unlock < p30.unlock
		end

		return p29.kind == "stage"
	end)

	return t12
end

local function label(p31)
	local v136 = t8.trailConfig()[p31]

	if type(v136) == "table" then
		if v136.kind == "stage" then
			return "Stage " .. tostring(v136.UnlockStage) .. " Trail"
		end
	end

	return (tostring(p31):gsub("(%l)(%u)", "%1 %2"))
end

t11.label = label

do
	t11.claim = function()
		t11.hook()

		local n4 = 0
		local v138 = t8.best()

		for _, v in ipairs(t11.list()) do
			if v.kind == "stage" and v.unlock <= v138 and not t11.owned[v.name] and not v39("trail:" .. v.name, 20) then
				local ClaimTrail = ReplicatedStorage:FindFirstChild("ClaimTrail")

				if ClaimTrail then
					pcall(ClaimTrail.FireServer, ClaimTrail, v.name)
					n4 += 1
					t2.trails += 1
					task.wait(0.4)
				end
			end
		end

		if n4 > 0 then
			t11.note = "Claimed " .. n4 .. " trail" .. (n4 == 1 and "" or "s")
			task.delay(1, function()
				local RequestTrailSync = ReplicatedStorage:FindFirstChild("RequestTrailSync")

				if RequestTrailSync then
					pcall(RequestTrailSync.FireServer, RequestTrailSync)
				end
			end)
		end

		return n4
	end
end

t11.bestOwned = function()
	local name
	local n5 = -1

	for _, v in ipairs(t11.list()) do
		if t11.owned[v.name] then
			local unlock = v.kind == "gamepass" and 1000000 or v.unlock

			if n5 < unlock then
				name = v.name
				n5 = unlock
			end
		end
	end

	return name
end
t11.equip = function(p32)
	local EquipTrail = ReplicatedStorage:FindFirstChild("EquipTrail")

	if not EquipTrail then
		return false
	end

	pcall(EquipTrail.FireServer, EquipTrail, p32)
	t11.equipped = p32

	return true
end
t11.step = function()
	t11.hook()

	if v30("autoTrails") then
		t11.claim()
	end

	if v30("equipBest") then
		local v149 = t11.bestOwned()

		if v149 and not (t11.equipped == v149 or v39("equipTrail", 5)) then
			t11.equip(v149)
			t11.note = "Wearing " .. t11.label(v149)
		end
	end
end
t11.text = function()
	local n6 = 0
	local n7 = 0

	for _, v in ipairs(t11.list()) do
		n7 += 1

		if t11.owned[v.name] then
			n6 += 1
		end
	end

	return "Owned: " .. n6 .. " / " .. n7 .. "\nWearing: " .. (t11.equipped and t11.label(t11.equipped) or "Nothing") .. "\nNow: " .. t11.note
end

local t13 = {
	saved = {},
	parts = function()
		local t14 = {}
		local CurrentMap = workspace:FindFirstChild("CurrentMap")
		local t15 = {}
		local KillParts = CurrentMap and CurrentMap:FindFirstChild("KillParts")

		do
			local values = table.pack(KillParts, workspace:FindFirstChild("KillParts"))

			table.move(values, 1, values.n, 1, t15)
		end

		for _, v in ipairs(t15) do
			if v then
				for _, descendant in ipairs(v:GetDescendants()) do
					if descendant:IsA("BasePart") then
						table.insert(t14, descendant)
					end
				end
			end
		end

		return t14
	end
}

do
	t13.step = function()
		if v30("godMode") then
			for _, v in ipairs(t13.parts()) do
				if v.CanTouch then
					t13.saved[v] = true
					v.CanTouch = false
				end
			end
		else
			t13.restore()
		end
	end
end

t13.restore = function()
	local v166, v167, v168 = pairs(t13.saved)
	local v169 = geniter(v166, v167, v168)

	while true do
		local v170 = table.pack(v169())

		if not v170[1] then
			break
		end

		local v171 = v170[2]

		if v171.Parent then
			local exitTo

			repeat
				pcall(function()
					v171.CanTouch = true
				end)
				exitTo = nil

				while true do
					local v173 = table.pack(v169())

					if v173[1] then
						v171 = v173[2]

						if v171.Parent then
							exitTo = 1

							break
						end
					else
						break
					end
				end
			until exitTo ~= 1

			table.clear(t13.saved)

			return
		end
	end

	table.clear(t13.saved)
end

local t16 = {
	hooked = false,
	noclipped = {},
	speedSet = false,
	jumpSet = nil,
	flyVel = nil
}

do
	t16.stepped = function()
		if not t2.alive then
			return
		end

		local v175 = v53()
		local v176 = v54()
		local v177 = v47()

		if not v175 or not v176 or not v177 then
			return
		end

		if v30("speedOn") then
			local v178 = v41(t3.speed, 32)

			if v176.WalkSpeed ~= v178 then
				v176.WalkSpeed = v178
			end

			t16.speedSet = true
		elseif t16.speedSet then
			t16.speedSet = false
			v176.WalkSpeed = 16
		end

		if v30("jumpOn") then
			if not t16.jumpSet then
				t16.jumpSet = {
					use = v176.UseJumpPower,
					power = v176.JumpPower,
					height = v176.JumpHeight
				}
			end

			v176.UseJumpPower = true

			local v179 = v41(t3.jumpPower, 70)

			if v176.JumpPower ~= v179 then
				v176.JumpPower = v179
			end
		elseif t16.jumpSet then
			pcall(function()
				v176.UseJumpPower = t16.jumpSet.use
				v176.JumpPower = t16.jumpSet.power
				v176.JumpHeight = t16.jumpSet.height
			end)
			t16.jumpSet = nil
		end

		if v30("gravityOn") then
			local v180 = v41(t3.gravity, 196)

			if workspace.Gravity ~= v180 then
				t16.gravSaved = t16.gravSaved or workspace.Gravity
				workspace.Gravity = v180
			end
		elseif t16.gravSaved then
			workspace.Gravity = t16.gravSaved
			t16.gravSaved = nil
		end

		if v30("noclip") or v30("fly") then
			for _, descendant in ipairs(v175:GetDescendants()) do
				if descendant:IsA("BasePart") and descendant.CanCollide then
					t16.noclipped[descendant] = true
					descendant.CanCollide = false
				end
			end
		elseif next(t16.noclipped) then
			t16.unclip()
		end
	end
end

do
	t16.unclip = function()
		local v183, v184, v185 = pairs(t16.noclipped)
		local v186 = geniter(v183, v184, v185)

		while true do
			local v187 = table.pack(v186())

			if not v187[1] then
				break
			end

			local v188 = v187[2]

			if v188.Parent then
				local exitTo

				repeat
					pcall(function()
						v188.CanCollide = true
					end)
					exitTo = nil

					while true do
						local v190 = table.pack(v186())

						if v190[1] then
							v188 = v190[2]

							if v188.Parent then
								exitTo = 1

								break
							end
						else
							break
						end
					end
				until exitTo ~= 1

				table.clear(t16.noclipped)

				return
			end
		end

		table.clear(t16.noclipped)
	end
end

t16.key = function(p33)
	return not UserInputService:GetFocusedTextBox() and UserInputService:IsKeyDown(p33)
end
t16.flyStep = function()
	if not t2.alive or not v30("fly") then
		return
	end

	local v191 = v47()
	local v192 = v54()

	if v191 and v192 then
		if workspace.CurrentCamera then
			local vector3 = Vector3.zero
			local LookVector = workspace.CurrentCamera.CFrame.LookVector
			local RightVector = workspace.CurrentCamera.CFrame.RightVector

			if t16.key(Enum.KeyCode.W) then
				vector3 += LookVector
			end

			if t16.key(Enum.KeyCode.S) then
				vector3 -= LookVector
			end

			if t16.key(Enum.KeyCode.D) then
				vector3 += RightVector
			end

			if t16.key(Enum.KeyCode.A) then
				vector3 -= RightVector
			end

			if t16.key(Enum.KeyCode.Space) then
				vector3 += Vector3.yAxis
			end

			if t16.key(Enum.KeyCode.LeftShift) then
				vector3 -= Vector3.yAxis
			elseif t16.key(Enum.KeyCode.LeftControl) then
				vector3 -= Vector3.yAxis
			end

			if v192.MoveDirection.Magnitude > 0.1 and vector3.Magnitude < 0.1 then
				vector3 = v192.MoveDirection
			end

			local v196 = v41(t3.flySpeed, 60)

			v191.AssemblyLinearVelocity = vector3.Magnitude > 0.05 and vector3.Unit * v196 or Vector3.zero

			return
		end
	end
end
t16.hook = function()
	if t16.hooked then
		return
	end

	t16.hooked = true
	v33(RunService.Stepped, t16.stepped)
	v33(RunService.Heartbeat, t16.flyStep)
	v33(UserInputService.JumpRequest, function()
		if v30("infJump") then
			if not UserInputService:GetFocusedTextBox() then
				local v197 = v54()

				if v197 and v197.Health > 0 and not v39("jumpGap", 0.15) then
					task.defer(function()
						pcall(v197.ChangeState, v197, Enum.HumanoidStateType.Jumping)
					end)
				end

				return
			end
		end
	end)
	v33(UserInputService.InputBegan, function(p34, p35)
		if p35 or not v30("clickTp") then
			return
		end

		if p34.UserInputType == Enum.UserInputType.MouseButton1 then
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl) then
				local mouse = LocalPlayer:GetMouse()

				if mouse and mouse.Hit then
					t8.place(CFrame.new(mouse.Hit.Position + Vector3.new(0, t8.feet(), 0)))
				end
			end
		end
	end)
end

local t17

t17 = {
	lastSafe = nil,
	step = function()
		if not v30("antiVoid") then
			return
		end

		local v200 = v47()
		local v201 = t8.checkpoint()

		if not v200 or not v201 or not t8.alive() then
			return
		end

		local v202 = v54()
		local v203 = v200.Position.Y < workspace.FallenPartsDestroyHeight + 60
		local v204 = v200.Position.Y < v201.Position.Y - math.max(200, 120 / math.max(t8.scale(), 1e-06))

		if (v203 or v204) and v202 and v202:GetState() ~= Enum.HumanoidStateType.Seated then
			t8.toCheckpoint()
			t17.saves = (t17.saves or 0) + 1
		end
	end
}

local t18

t18 = {
	items = {},
	gui = nil,
	root = function()
		if t18.gui and t18.gui.Parent then
			return t18.gui
		end

		local Folder = Instance.new("Folder")

		Folder.Name = "NeoxObbyEsp"

		local hui

		pcall(function()
			hui = gethui()
		end)

		if not pcall(function()
			Folder.Parent = hui or game:GetService("CoreGui")
		end) or not Folder.Parent then
			Folder.Parent = LocalPlayer:WaitForChild("PlayerGui")
		end

		t18.gui = Folder

		return Folder
	end
}

do
	t18.label = function(p36, p37, p38, p39, p40)
		local v208 = t18.items[p36]

		if v208 and (v208.adornee ~= p37 or not v208.bb.Parent) then
			pcall(function()
				v208.bb:Destroy()

				if v208.hl then
					v208.hl:Destroy()
				end
			end)
			v208 = nil
		end

		if not v208 then
			local BillboardGui = Instance.new("BillboardGui")

			BillboardGui.AlwaysOnTop = true
			BillboardGui.LightInfluence = 0
			BillboardGui.Size = UDim2.fromOffset(220, 24)
			BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 0, 0)
			BillboardGui.Adornee = p37

			local TextLabel = Instance.new("TextLabel")

			TextLabel.BackgroundTransparency = 1
			TextLabel.Size = UDim2.fromScale(1, 1)
			TextLabel.Font = Enum.Font.GothamBold
			TextLabel.TextSize = 14
			TextLabel.TextStrokeTransparency = 0.3
			TextLabel.TextColor3 = p39
			TextLabel.Parent = BillboardGui
			BillboardGui.Parent = t18.root()

			local v211

			if p40 then
				local Highlight = Instance.new("Highlight")

				Highlight.FillColor = p39
				Highlight.OutlineColor = p39
				Highlight.FillTransparency = 0.6
				Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				Highlight.Adornee = p37
				Highlight.Parent = t18.root()
				v208 = {
					bb = BillboardGui,
					tl = TextLabel,
					hl = Highlight,
					adornee = p37
				}
				t18.items[p36] = v208

				if v208.tl.Text ~= p38 then
					v208.tl.Text = p38
				end
			else
				v208 = {
					bb = BillboardGui,
					tl = TextLabel,
					hl = v211,
					adornee = p37
				}
				t18.items[p36] = v208

				if v208.tl.Text ~= p38 then
					v208.tl.Text = p38
					v208.seen = true

					return
				end
			end
		elseif v208.tl.Text ~= p38 then
			v208.tl.Text = p38
			v208.seen = true

			return
		end

		v208.seen = true
	end
end

t18.clear = function()
	for _, item in pairs(t18.items) do
		pcall(function()
			item.bb:Destroy()

			if item.hl then
				item.hl:Destroy()
			end
		end)
	end

	table.clear(t18.items)

	if t18.beam then
		pcall(function()
			t18.beam:Destroy()
			t18.a0:Destroy()
			t18.a1:Destroy()
		end)
		t18.beam = nil
	end

	if t18.gui then
		t18.gui:Destroy()
		t18.gui = nil
	end
end
t18.any = function()
	return v30("finishEsp") or v30("finishBeam") or v30("killEsp") or v30("checkpointEsp")
end
t18.dist = function(p41)
	local v215 = v47()

	if v215 and p41 then
		return "  " .. v49(math.floor((p41.Position - v215.Position).Magnitude + 0.5)) .. "m"
	end

	return ""
end
t18.step = function()
	if not t18.any() then
		if t18.gui then
			t18.clear()
		end

		return
	end

	local v216, v217, v218 = pairs(t18.items)

	for _, v in v216, v217, v218 do
		v.seen = false
	end

	local v221 = t8.finish()

	if v30("finishEsp") and v221 then
		t18.label("finish", v221, "FINISH" .. t18.dist(v221), Color3.fromRGB(74, 222, 128), true)
	end

	if v30("checkpointEsp") then
		local v222 = t8.checkpoint()

		if v222 then
			t18.label("checkpoint", v222, "CHECKPOINT" .. t18.dist(v222), Color3.fromRGB(96, 165, 250), false)
		end
	end

	if v30("killEsp") then
		local v223, v224, v225 = ipairs(t13.parts())
		local v226 = geniter(v223, v224, v225)

		while true do
			local v227 = table.pack(v226())

			if v227[1] then
				local v228 = v227[3]

				if not (v227[2] > 60) then
					t18.label(v228, v228, "", Color3.fromRGB(255, 70, 70), true)

					continue
				end

				break
			end

			break
		end
	end

	local v229, v230, v231 = pairs(t18.items)

	for k, v in v229, v230, v231 do
		if not v.seen then
			pcall(function()
				v.bb:Destroy()

				if v.hl then
					v.hl:Destroy()
				end
			end)
			t18.items[k] = nil
		end
	end

	local v234 = v47()

	if v30("finishBeam") and v221 and v234 then
		if not t18.beam or not t18.beam.Parent or not t18.a1 or t18.a1.Parent ~= v221 or not t18.a0 or t18.a0.Parent ~= v234 then
			if t18.beam then
				pcall(function()
					t18.beam:Destroy()
					t18.a0:Destroy()
					t18.a1:Destroy()
				end)
			end

			t18.a0 = Instance.new("Attachment")
			t18.a0.Parent = v234
			t18.a1 = Instance.new("Attachment")
			t18.a1.Parent = v221

			local Beam = Instance.new("Beam")

			Beam.Attachment0 = t18.a0
			Beam.Attachment1 = t18.a1
			Beam.Color = ColorSequence.new(Color3.fromRGB(74, 222, 128))
			Beam.Width0 = 0.4
			Beam.Width1 = 0.4
			Beam.FaceCamera = true
			Beam.LightEmission = 1
			Beam.Transparency = NumberSequence.new(0.2)
			Beam.Parent = v234
			t18.beam = Beam
		end
	elseif t18.beam then
		pcall(function()
			t18.beam:Destroy()
			t18.a0:Destroy()
			t18.a1:Destroy()
		end)
		t18.beam = nil
	end
end

local t19

t19 = {
	list = function()
		local t20 = {}

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer then
				local attribute = player:GetAttribute("SelectedStage")
				local leaderstats = player:FindFirstChild("leaderstats")
				local Stage = leaderstats and leaderstats:FindFirstChild("Stage")

				table.insert(t20, {
					player = player,
					stage = type(attribute) == "number" and attribute or nil,
					best = Stage and tonumber(Stage.Value) or nil
				})
			end
		end

		table.sort(t20, function(p42, p43)
			return (p42.best or -1) > (p43.best or -1)
		end)

		return t20
	end,
	text = function()
		local t21 = {}

		for i, v in ipairs(t19.list()) do
			if i > 12 then
				break
			end

			table.insert(t21, v.player.DisplayName .. ": stage " .. tostring(v.stage or "?") .. "  (best " .. tostring(v.best or "?") .. ")")
		end

		return #t21 > 0 and table.concat(t21, "\n") or "You're alone in this server"
	end
}

do
	t19.proxy = function(p44)
		local PlayerProxies = workspace:FindFirstChild("PlayerProxies")
		local v247 = PlayerProxies and PlayerProxies:FindFirstChild(p44.Name)

		if v247 and v247:IsA("Model") then
			return v247
		end

		return nil
	end
end

local t22

t22 = {
	saved = {},
	set = function(p45, p46)
		if not p45 then
			return
		end

		for _, descendant in ipairs(p45:GetDescendants()) do
			if not p46 then
				local v251 = t22.saved[descendant]

				if v251 ~= nil then
					pcall(function()
						if descendant:IsA("BasePart") then
							descendant.LocalTransparencyModifier = v251
						elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
							descendant.Transparency = v251
						else
							descendant.Enabled = true
						end
					end)
					t22.saved[descendant] = nil
				end
			elseif descendant:IsA("BasePart") and descendant.LocalTransparencyModifier < 1 then
				t22.saved[descendant] = descendant.LocalTransparencyModifier
				descendant.LocalTransparencyModifier = 1
			elseif (descendant:IsA("Decal") or descendant:IsA("Texture")) and descendant.Transparency < 1 then
				t22.saved[descendant] = descendant.Transparency
				descendant.Transparency = 1
			elseif (descendant:IsA("BillboardGui") or descendant:IsA("SurfaceGui") or descendant:IsA("Trail")) and descendant.Enabled then
				t22.saved[descendant] = true
				descendant.Enabled = false
			end
		end
	end,
	step = function()
		if v30("hidePlayers") then
			t22.set(workspace:FindFirstChild("PlayerProxies"), true)
		end

		if v30("hideBoards") then
			t22.set(workspace:FindFirstChild("Leaderboards"), true)
		end
	end
}
t22.apply = function()
	t22.set(workspace:FindFirstChild("PlayerProxies"), v30("hidePlayers"))
	t22.set(workspace:FindFirstChild("Leaderboards"), v30("hideBoards"))
end
t22.clear = function()
	for k, v in pairs(t22.saved) do
		pcall(function()
			if k:IsA("BasePart") then
				k.LocalTransparencyModifier = v
			elseif k:IsA("Decal") or k:IsA("Texture") then
				k.Transparency = v
			else
				k.Enabled = true
			end
		end)
	end

	table.clear(t22.saved)
end

local t23 = {
	saved = nil
}

do
	t23.apply = function(p47)
		if p47 and not t23.saved then
			t23.saved = {
				shadows = Lighting.GlobalShadows
			}
			pcall(function()
				t23.saved.quality = settings().Rendering.QualityLevel
				settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			end)
			Lighting.GlobalShadows = false
		elseif not p47 and t23.saved then
			local saved = t23.saved

			t23.saved = nil
			Lighting.GlobalShadows = saved.shadows
			pcall(function()
				if saved.quality then
					settings().Rendering.QualityLevel = saved.quality
				end
			end)
		end
	end
end

local t24

t24 = {
	fovSaved = nil,
	fov = function()
		if not workspace.CurrentCamera then
			return
		end

		if v30("fovOn") then
			t24.fovSaved = t24.fovSaved or workspace.CurrentCamera.FieldOfView
			workspace.CurrentCamera.FieldOfView = v41(t3.fov, 90)
		elseif t24.fovSaved then
			workspace.CurrentCamera.FieldOfView = t24.fovSaved
			t24.fovSaved = nil
		end
	end
}

local t25 = {
	perHour = function(p48)
		return p48 / math.max(os.clock() - t2.startClock, 1) * 3600
	end
}

do
	t25.session = function()
		local t26 = {
			"Time: " .. v42(os.clock() - t2.startClock),
			"Stages Finished: " .. t2.stages .. "  (" .. v49(t25.perHour(t2.stages)) .. "/h)",
			"Highest Stage: " .. t8.best() .. " / " .. t8.last(),
			"Started At Stage: " .. tostring(t2.start.best or "?"),
			"Trails Claimed: " .. t2.trails,
			"Teleports: " .. t2.teleports,
			"Deaths: " .. t2.deaths
		}

		return table.concat(t26, "\n")
	end
end

t25.server = function()
	local n8 = 0

	pcall(function()
		n8 = math.floor(LocalPlayer:GetNetworkPing() * 1000 + 0.5)
	end)

	return "Players: " .. #Players:GetPlayers() .. " / " .. Players.MaxPlayers .. "\nPing: " .. n8 .. " ms\nJob Id: " .. string.sub(game.JobId, 1, 18) .. "..."
end

local t27 = {
	request = function()
		return type(request) == "function" and request or type(http_request) == "function" and http_request or type(syn) == "table" and syn.request or nil
	end
}

t27.send = function(p49, p50, p51)
	local v268 = tostring(t3.webhook or "")

	if not v268:match("^https://") then
		return false, "Paste your Discord webhook link first."
	end

	local v269 = t27.request()

	if not v269 then
		return false, "Your executor can't send webhooks."
	end

	local ok, result = pcall(v269, {
		Url = v268,
		Method = "POST",
		Headers = {
			["Content-Type"] = "application/json"
		},
		Body = HttpService:JSONEncode({
			embeds = { {
				title = p49,
				description = p50,
				color = p51 or 9133302,
				footer = {
					text = "NEOX HUB | Obby But You Shrink Every Stage"
				},
				timestamp = DateTime.now():ToIsoDate()
			} }
		})
	})

	if ok then
		return true
	end

	return false, tostring(result)
end
t27.progress = function()
	return "**Player:** " .. LocalPlayer.DisplayName .. "\n**Stage:** " .. tostring(t8.stage() or "?") .. "\n**World Size:** " .. t8.sizeText() .. "\n" .. t25.session():gsub("([^\n]+): ", "**%1:** ")
end

local t28

t28 = {
	lastReport = os.clock(),
	step = function()
		local v273 = t8.stage()
		local v274 = t8.best()

		if v273 and t2.lastStage and t2.lastStage < v273 then
			t2.stages += v273 - t2.lastStage
		end

		if v273 then
			t2.lastStage = v273
		end

		if t2.start.best == nil and v274 then
			t2.start.best = v274
		end

		if v274 and t2.lastBest and t2.lastBest < v274 then
			local v275 = math.max(v41(t3.hookEvery, 10), 1)

			if v30("hookStage") then
				local v276 = math.floor(v274 / v275)

				if math.floor(t2.lastBest / v275) < v276 then
					task.spawn(t27.send, "Stage " .. v274 .. " Reached", "**" .. LocalPlayer.DisplayName .. "** reached stage **" .. v274 .. "** of " .. t8.last() .. ".\n**World Size:** " .. t8.sizeText(v274), 2278750)
				end
			end

			if v30("hookDone") and t8.last() <= v274 and t2.lastBest < t8.last() then
				task.spawn(t27.send, "Obby Finished!", "**" .. LocalPlayer.DisplayName .. "** finished every stage (" .. v274 .. ").", 16436245)
			end
		end

		if v274 then
			t2.lastBest = v274
		end

		if v30("hookReport") then
			local v277 = os.clock() - t28.lastReport

			if math.max(v41(t3.reportEvery, 30), 5) * 60 <= v277 then
				t28.lastReport = os.clock()
				task.spawn(t27.send, "Progress Report", t27.progress())
			end
		end
	end
}

local function v278(p52)
	if p52 then
		if not t2.lightSaved then
			t2.lightSaved = {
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
				t2.atmo = t2.atmo or {}

				if t2.atmo[child] == nil then
					t2.atmo[child] = child.Density
				end

				child.Density = 0
			end
		end
	elseif t2.lightSaved then
		for k, v in pairs(t2.lightSaved) do
			pcall(function()
				Lighting[k] = v
			end)
		end

		t2.lightSaved = nil

		local pairs_ = pairs
		local atmo = t2.atmo or {}

		for k, v in pairs_(atmo) do
			if k.Parent then
				k.Density = v
			end
		end

		t2.atmo = nil
	end
end
local function v287(p53)
	if p53 then
		for _, descendant in ipairs(workspace:GetDescendants()) do
			if (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Beam") or descendant:IsA("Smoke") or descendant:IsA("Fire") or descendant:IsA("Sparkles")) and descendant.Enabled then
				t2.fxHidden[descendant] = true
				descendant.Enabled = false
			end
		end
	else
		for k in pairs(t2.fxHidden) do
			if k.Parent then
				pcall(function()
					k.Enabled = true
				end)
			end
		end

		table.clear(t2.fxHidden)
	end
end
local function v291(p54)
	local v292 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p54)
	local ok, result = pcall(function()
		return game:HttpGet(v292)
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
local function v297(p55)
	pcall(function()
		TeleportService:TeleportToPlaceInstance(game.PlaceId, p55, LocalPlayer)
	end)
end
local function v298(p56)
	local t29 = {}
	local v300 = v291
	local v301 = p56 and "Asc" or "Desc"

	for _, v in ipairs(v300(v301)) do
		if v.id ~= game.JobId then
			if (v.playing or 0) < (v.maxPlayers or 0) then
				if p56 then
					if not ((v.playing or 0) > 0) then
						continue
					end
				end

				table.insert(t29, v)
			end
		end
	end

	if #t29 == 0 then
		return false
	end

	local v304 = v297
	local v305 = p56

	v304(v305 and t29[1].id or t29[math.random(1, #t29)].id)

	return true
end
local function v306()
	if #Players:GetPlayers() <= 1 then
		pcall(function()
			TeleportService:Teleport(game.PlaceId, LocalPlayer)
		end)
	else
		v297(game.JobId)
	end
end
local function v307(p57)
	if type(setfpscap) ~= "function" then
		return false
	end

	pcall(setfpscap, p57)

	return true
end
local function v308(p58, p59)
	pcall(function()
		p58:Set(p59)
	end)
	pcall(function()
		local value = rawget(p58, "_frame")
		local Content = value and value:FindFirstChild("Content", true)

		if Content and Content:IsA("TextLabel") and Content.Text ~= p59 then
			Content.Text = p59
		end
	end)
end
local function v311(p60, p61, p62)
	local v312 = p62 or 0.5

	for _, v in ipairs(p61) do
		v.value = nil
		v.busy = false
		v.startedAt = 0
	end

	local function v315()
		local t30 = {}

		for _, v in ipairs(p61) do
			local value = v.value

			if v.busy and os.clock() - v.startedAt > 4 then
				value = "Not responding"
			end

			if value ~= false then
				table.insert(t30, (v.label and v.label .. ": " or "") .. tostring(value or "Checking..."))
			end
		end

		return table.concat(t30, "\n")
	end
	local function v320(p63)
		if p63.busy then
			if os.clock() - p63.startedAt < 4 then
				return
			end
		end

		local now = os.clock()

		p63.busy = true
		p63.startedAt = now
		task.spawn(function()
			local ok, result = pcall(p63.fn)

			if ok and result == false then
				p63.value = false
			elseif ok then
				p63.value = result ~= nil and tostring(result) or "None"
			else
				p63.value = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
			end

			p63.busy = false
		end)
	end

	local u324

	local function v325()
		if not t2.alive then
			return
		end

		for _, v in ipairs(p61) do
			v320(v)
		end

		local v328 = v315()

		if v328 ~= u324 then
			u324 = v328
			v308(p60, v328)
		end
	end

	v308(p60, v315())

	local n9 = 0
	local connection

	connection = RunService.Heartbeat:Connect(function()
		if not t2.alive then
			connection:Disconnect()

			return
		end

		if v312 <= os.clock() - n9 then
			n9 = os.clock()
			v325()
		end
	end)
	table.insert(t4, connection)
	task.spawn(function()
		while t2.alive do
			task.wait(v312 * 2)

			if v312 * 2 <= os.clock() - n9 then
				n9 = os.clock()
				v325()
			end
		end
	end)
end
local function v331(p64, p65, p66)
	v311(p64, { {
		fn = p65
	} }, p66)
end
local function v332(p67)
	local function v333(p68)
		if type(p68) == "table" then
			p68 = p68[1]
		end

		t3[p67] = p68
	end

	return v333
end

local t31 = {}

local function v335(p69, p70, p71, p72)
	local v336 = p69:Toggle({
		Title = p70,
		Value = false,
		Flag = p71,
		Callback = function(p73)
			pcall(p72, p73)
		end
	})

	if v336 and p70:sub(1, 5) == "Auto " then
		table.insert(t31, v336)
	end

	return v336
end
local function v337(p74, p75, p76, p77, p78, p79)
	local function v338(p80)
		if p79 then
			pcall(p79, p80)
		end

		if p80 then
			v35(p76, p77, p78)
		else
			v37(p76)
		end
	end

	return v335(p74, p75, p76, v338)
end
local function v339(p81, p82, p83, p84, p85, p86, p87, p88)
	local v340 = p81
	local Slider = p81.Slider
	local t32 = {
		Title = p82
	}
	local v343 = p87

	t32.Step = v343 or 1
	t32.Value = {
		Min = p84,
		Max = p85,
		Default = p86
	}
	t32.Flag = p83
	t32.Callback = function(p89)
		pcall(p88, p89)
	end

	return Slider(v340, t32)
end
local function v344(p90, p91, p92)
	local _

	return p90:Button({
		Title = p91,
		Callback = function()
			task.spawn(pcall, p92)
		end
	})
end
local function v348(p93, p94, p95)
	return p93:Paragraph({
		Title = p94,
		Content = p95
	})
end

local t33 = {}
local t34

t34 = {
	since = nil,
	step = function()
		local n10 = 0

		pcall(function()
			n10 = LocalPlayer:GetNetworkPing() * 1000
		end)

		if v41(t3.hopPing, 400) < n10 then
			t34.since = t34.since or os.clock()

			if os.clock() - t34.since > 20 then
				if not v39("pingHop", 60) then
					v38("Server", "Ping is too high, finding a better server...", "Warning")

					if not v298(false) then
						v38("Server", "No other server found.", "Warning")
					end
				end
			end
		else
			t34.since = nil
		end
	end
}

local t35

t35 = {
	gui = nil,
	body = nil,
	remove = function()
		if t35.gui then
			t35.gui:Destroy()
			t35.gui = nil
			t35.body = nil
		end
	end
}
t35.build = function()
	if t35.gui then
		return
	end

	local ScreenGui = Instance.new("ScreenGui")

	ScreenGui.Name = "NeoxInfo"
	ScreenGui.ResetOnSpawn = false
	ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ScreenGui.DisplayOrder = 50

	local hui

	pcall(function()
		hui = gethui()
	end)

	if not hui then
		pcall(function()
			hui = game:GetService("CoreGui")
		end)
	end

	if not pcall(function()
		ScreenGui.Parent = hui
	end) or not ScreenGui.Parent then
		ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
	end

	local Frame = Instance.new("Frame")

	Frame.Position = UDim2.new(0, 14, 0.32, 0)
	Frame.Size = UDim2.fromOffset(240, 0)
	Frame.AutomaticSize = Enum.AutomaticSize.Y
	Frame.BackgroundColor3 = Color3.fromRGB(16, 14, 26)
	Frame.BackgroundTransparency = 0.12
	Frame.BorderSizePixel = 0
	Frame.Active = true
	Frame.Parent = ScreenGui
	Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 8)

	local UIStroke = Instance.new("UIStroke", Frame)

	UIStroke.Color = Color3.fromRGB(139, 92, 246)
	UIStroke.Transparency = 0.3

	local UIPadding = Instance.new("UIPadding", Frame)

	UIPadding.PaddingTop = UDim.new(0, 8)
	UIPadding.PaddingBottom = UDim.new(0, 8)
	UIPadding.PaddingLeft = UDim.new(0, 10)
	UIPadding.PaddingRight = UDim.new(0, 10)

	local UIListLayout = Instance.new("UIListLayout", Frame)

	UIListLayout.Padding = UDim.new(0, 4)
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

	local TextLabel = Instance.new("TextLabel")

	TextLabel.BackgroundTransparency = 1
	TextLabel.Size = UDim2.new(1, 0, 0, 16)
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.TextSize = 13
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel.TextColor3 = Color3.fromRGB(168, 130, 255)
	TextLabel.Text = "NEOX HUB"
	TextLabel.LayoutOrder = 1
	TextLabel.Parent = Frame

	local TextLabel2 = Instance.new("TextLabel")

	TextLabel2.BackgroundTransparency = 1
	TextLabel2.Size = UDim2.new(1, 0, 0, 0)
	TextLabel2.AutomaticSize = Enum.AutomaticSize.Y
	TextLabel2.Font = Enum.Font.Gotham
	TextLabel2.TextSize = 12
	TextLabel2.TextWrapped = true
	TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel2.TextYAlignment = Enum.TextYAlignment.Top
	TextLabel2.TextColor3 = Color3.fromRGB(225, 225, 235)
	TextLabel2.Text = ""
	TextLabel2.LayoutOrder = 2
	TextLabel2.Parent = Frame

	local UserInputService2 = game:GetService("UserInputService")
	local u362 = false
	local u363
	local u364

	Frame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			local Position = Frame.Position
			local Position2 = input.Position

			u362 = true
			u363 = Position
			u364 = Position2
		end
	end)
	Frame.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			u362 = false
		elseif input.UserInputType == Enum.UserInputType.Touch then
			u362 = false

			return
		end
	end)
	table.insert(t4, UserInputService2.InputChanged:Connect(function(input)
		if u362 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local v367 = input.Position - u364

			Frame.Position = UDim2.new(u363.X.Scale, u363.X.Offset + v367.X, u363.Y.Scale, u363.Y.Offset + v367.Y)
		end
	end))
	t35.gui = ScreenGui
	t35.body = TextLabel2
end
t35.step = function()
	if not t35.body then
		return
	end

	local t36 = {
		"Stage: " .. tostring(t8.stage() or "?") .. "  |  Best: " .. t8.best() .. " / " .. t8.last(),
		"World Size: " .. t8.sizeText(),
		"Finished: " .. t2.stages .. "  (" .. v49(t25.perHour(t2.stages)) .. "/h)",
		"Time: " .. v42(os.clock() - t2.startClock)
	}

	if v30("autoFarm") then
		table.insert(t36, "Now: " .. tostring(t10.note))
	end

	t35.body.Text = table.concat(t36, "\n")
end
t35.sync = function(p96)
	if p96 then
		t35.build()
		v35("Overlay", 0.5, t35.step)
	else
		v37("Overlay")
		t35.remove()
	end
end

local function v373()
	if not t2.alive then
		return
	end

	t2.alive = false
	table.clear(t5)
	pcall(t35.remove)
	pcall(t18.clear)
	pcall(t13.restore)
	pcall(t16.unclip)
	pcall(t22.clear)
	pcall(function()
		if t16.gravSaved then
			workspace.Gravity = t16.gravSaved
		end

		local v374 = v54()

		if v374 then
			if t16.speedSet then
				v374.WalkSpeed = 16
			end

			if t16.jumpSet then
				v374.UseJumpPower = t16.jumpSet.use
				v374.JumpPower = t16.jumpSet.power
				v374.JumpHeight = t16.jumpSet.height
			end
		end
	end)
	t3.fovOn = false
	pcall(t24.fov)
	pcall(v278, false)
	pcall(v287, false)
	pcall(t23.apply, false)

	if t2.fpsSet then
		v307(0)
	end

	pcall(function()
		RunService:Set3dRenderingEnabled(true)
	end)

	for _, v in ipairs(t4) do
		pcall(function()
			v:Disconnect()
		end)
	end

	table.clear(t4)
	v18.NEOX_OBSES_Unload = nil
end

local v377 = v27:CreateWindow({
	Title = "NEOX HUB",
	Subtitle = "Obby But You Shrink Every Stage",
	Keybind = "RightControl",
	Size = UDim2.fromOffset(720, 480),
	ResetOnUnload = true,
	ErrorNotifications = false,
	Loading = {
		Title = "NEOX HUB",
		Text = "Loading Obby But You Shrink Every Stage"
	},
	ConfigurationSaving = {
		Enabled = true,
		FolderName = "NEOX HUB",
		FileName = "ObbyShrinkEveryStage",
		AutoLoad = false,
		AutoSave = false,
		PerGame = true
	},
	Premium = {
		Link = "https://www.neoxsoftworks.eu/getneox",
		Perks = {
			"No key system, no checkpoints",
			"Instant access every time you play",
			"Priority support on Discord"
		},
		PopupDelay = 600
	},
	Socials = {
		Title = "Community",
		Links = {
			{
				Title = "Discord",
				Link = "https://discord.gg/uC5e2NWFQX"
			},
			{
				Title = "Website",
				Link = "https://www.neoxsoftworks.eu"
			}
		}
	},
	Home = {
		Key = {
			Title = "Membership",
			TotalTime = 36000,
			TypeNames = {
				lifetime = "Lifetime",
				["1month"] = "Monthly",
				monthly = "Monthly",
				default = "Standard 10H",
				weekly = "Weekly",
				free = "Free"
			},
			PremiumLink = "https://www.neoxsoftworks.eu/getneox",
			DiscordLink = "https://discord.gg/uC5e2NWFQX"
		},
		Stats = {
			"FPS",
			"Ping",
			"Executor",
			"Game",
			"Region",
			"Time",
			"Players",
			"Uptime"
		}
	}
})

v18.NEOX_OBSES_Unload = function()
	v373()
	pcall(function()
		v27:Destroy()
	end)
end
pcall(function()
	v27:OnUnload(v373)
end)
pcall(function()
	v377:HeaderButton({
		Icon = "discord",
		Tooltip = "Copy Discord invite",
		Callback = function()
			v27:Copy("https://discord.gg/uC5e2NWFQX")
		end
	})
end)

local function v378(p97, p98)
	local ok, result = pcall(p98)

	if not ok then
		v38("NEOX HUB", p97 .. " failed to load: " .. tostring(result), "Error")
	end
end
local function v381(p99)
	if type(p99) == "table" then
		return p99[1]
	end

	return p99
end
local function v382(p100, p101, p102, p103)
	local v383 = v38
	local v384 = p100
	local v385 = p101 and (p103 or "Done.")

	if not v385 then
		v385 = tostring(p102 or "That didn't work.")
	end

	v383(v384, v385, p101 and "Success" or "Warning")
end
local function v386(p104)
	p104:Section("Overview")

	local function v387()
		return tostring(t8.stage() or "?") .. " / " .. t8.last()
	end

	v311(v348(p104, "Status", "Checking..."), {
		{
			label = "Stage",
			fn = v387
		},
		{
			label = "Highest Stage",
			fn = function()
				return tostring(t8.best())
			end
		},
		{
			label = "World Size",
			fn = function()
				return t8.sizeText()
			end
		},
		{
			label = "Finished This Session",
			fn = function()
				return t2.stages .. "  (" .. v49(t25.perHour(t2.stages)) .. "/h)"
			end
		},
		{
			label = "Now",
			fn = function()
				local note = v30("autoFarm") and t10.note

				return note or "Off"
			end
		}
	}, 0.5)
	p104:Section("Auto Farm")
	t33.autoFarm = v335(p104, "Auto Complete Stages", "AutoFarm", function(p105)
		t3.autoFarm = p105

		if p105 then
			v35("Farm", 0.05, t10.step)
		else
			v37("Farm")
			t10.note = "Off"
		end
	end)
	v339(p104, "Wait Between Stages (Seconds)", "FarmDelay", 0.1, 5, 1, 0.1, v332("farmDelay"))
	v339(p104, "Stop At Stage (0 = Never)", "StopAt", 0, 161, 0, 1, v332("stopAt"))
	v335(p104, "Jump To My Highest Stage Before Farming", "FarmFromBest", v332("farmFromBest"))
	v335(p104, "Respawn If A Stage Won't Count", "FarmRespawn", v332("farmRespawn"))
	p104:Section("Quick Actions")
	v344(p104, "Complete This Stage Now", function()
		local v389, v390 = t10.complete()

		v382("Stage", v389, v390, "Stage finished! You're on stage " .. tostring(t8.stage()) .. ".")
	end)
	v344(p104, "Teleport To The Finish", function()
		local v391, v392 = t8.toFinish()

		v382("Teleport", v391, v392, "At the finish.")
	end)
	v344(p104, "Teleport To My Checkpoint", function()
		local v393, v394 = t8.toCheckpoint()

		v382("Teleport", v393, v394, "Back at your checkpoint.")
	end)
end
local function v395(p106)
	p106:Section("Stage Picker")
	v331(v348(p106, "Stages", "Checking..."), function()
		return "Playing Stage: " .. tostring(t8.stage() or "?") .. "\nHighest Stage: " .. t8.best() .. " / " .. t8.last() .. "\nWorld Size: " .. t8.sizeText()
	end, 0.5)

	local n11 = 0

	v339(p106, "Stage To Go To", "GoToStage", 0, 161, 0, 1, function(p107)
		n11 = v41(type(p107) == "table" and p107[1] or p107, 0)
	end)
	v344(p106, "Go To That Stage", function()
		local v397, v398 = t8.select(n11)

		v382("Stages", v397, v398, "Now on stage " .. tostring(t8.stage()) .. ".")
	end)
	v344(p106, "Go To My Highest Stage", function()
		local v399, v400 = t8.select(t8.best())

		v382("Stages", v399, v400, "Now on stage " .. tostring(t8.stage()) .. ".")
	end)
	v344(p106, "Go To The First Stage", function()
		local v401, v402 = t8.select(0)

		v382("Stages", v401, v402, "Back to stage 0.")
	end)
	v344(p106, "Next Stage", function()
		t8.fire("SelectStage", 1)
	end)
	v344(p106, "Previous Stage", function()
		t8.fire("SelectStage", -1)
	end)
	v344(p106, "Up 10 Stages", function()
		t8.fire("SelectStage", 10)
	end)
	v344(p106, "Down 10 Stages", function()
		t8.fire("SelectStage", -10)
	end)
end
local function v403(p108)
	p108:Section("Trails")
	v331(v348(p108, "My Trails", "Checking..."), t11.text, 1)
	t33.autoTrails = v335(p108, "Auto Claim Stage Trails", "AutoTrails", function(p109)
		t3.autoTrails = p109
		t11.hook()

		if v30("autoTrails") or v30("equipBest") then
			v35("Trails", 5, t11.step)
		else
			v37("Trails")
		end
	end)
	t33.equipBest = v335(p108, "Auto Wear My Best Trail", "EquipBest", function(p110)
		t3.equipBest = p110
		t11.hook()

		if v30("autoTrails") or v30("equipBest") then
			v35("Trails", 5, t11.step)
		else
			v37("Trails")
		end
	end)
	v344(p108, "Claim Every Trail I Unlocked", function()
		for k in pairs(t2.tried) do
			if tostring(k):sub(1, 6) == "trail:" then
				t2.tried[k] = nil
			end
		end

		local v405 = t11.claim()

		v382("Trails", v405 > 0, "No new trails to claim yet.", "Claimed " .. v405 .. " trail" .. (v405 == 1 and "" or "s") .. ".")
	end)
	p108:Section("Wear A Trail")

	local t37 = {}
	local t38 = {}

	for _, v in ipairs(t11.list()) do
		local v410 = t11.label(v.name)

		table.insert(t37, v410)
		t38[v410] = v.name
	end

	local u411

	p108:Dropdown({
		Title = "Trail",
		Values = t37,
		AllowNone = true,
		Callback = function(p111)
			u411 = t38[v381(p111) or ""]
		end
	})
	v344(p108, "Wear This Trail", function()
		if not u411 then
			v38("Trails", "Pick a trail first.", "Warning")

			return
		end

		t11.hook()

		if t11.synced and not t11.owned[u411] then
			v38("Trails", "You don't own that trail yet.", "Warning")

			return
		end

		t11.equip(u411)
		v38("Trails", "Wearing " .. t11.label(u411) .. ".", "Success")
	end)
	v344(p108, "Take Off My Trail", function()
		t11.equip(nil)
		v38("Trails", "Trail taken off.", "Success")
	end)
end
local function v412(p112)
	p112:Section("Leaderboard")
	v331(v348(p112, "Players In This Server", "Checking..."), t19.text, 2)
	p112:Section("Teleport")

	local function v413()
		local t39 = {}

		for _, v in ipairs(t19.list()) do
			table.insert(t39, v.player.Name)
		end

		return #t39 > 0 and t39 or { "Nobody" }
	end

	local u417
	local v418 = p112:Dropdown({
		Title = "Player",
		Values = v413(),
		AllowNone = true,
		Callback = function(p113)
			u417 = v381(p113)
		end
	})

	v344(p112, "Refresh Player List", function()
		pcall(function()
			v418:Refresh(v413(), false)
		end)
	end)
	v344(p112, "Teleport To Player (Same Stage Only)", function()
		local v419 = u417 and Players:FindFirstChild(u417)

		if not v419 then
			v38("Players", "Pick a player first.", "Warning")

			return
		end

		if v419:GetAttribute("SelectedStage") ~= t8.stage() then
			v38("Players", v419.DisplayName .. " is on a different stage, so their spot isn't in your world.", "Warning")

			return
		end

		local v420 = t19.proxy(v419)
		local Position = v420 and v420:GetPivot().Position

		if not Position then
			v38("Players", "Can't see " .. v419.DisplayName .. " right now.", "Warning")

			return
		end

		t8.place(CFrame.new(Position + Vector3.new(0, 2, 0)))
	end)
	v344(p112, "Go To Their Stage", function()
		local v422 = u417 and Players:FindFirstChild(u417)
		local attribute = v422 and v422:GetAttribute("SelectedStage")

		if type(attribute) ~= "number" then
			v38("Players", "Pick a player first.", "Warning")

			return
		end

		local v424, v425 = t8.select(attribute)

		v382("Players", v424, v425, "Now on stage " .. tostring(t8.stage()) .. ".")
	end)
end
local function v426(p114)
	p114:Section("This Session")
	v331(v348(p114, "Session", "Checking..."), t25.session, 1)
	v344(p114, "Reset Session Stats", function()
		t2.stages = 0
		t2.teleports = 0
		t2.deaths = 0
		t2.trails = 0
		t2.startClock = os.clock()
		t2.start.best = t8.best()
		v38("Stats", "Session stats reset.", "Success")
	end)
end
local function v427(p115)
	p115:Section("Protection")
	t33.godMode = v337(p115, "God Mode (Kill Parts Can't Hurt You)", "GodMode", 1, t13.step, function(p116)
		t3.godMode = p116

		if not p116 then
			t13.restore()
		end
	end)
	t33.antiVoid = v337(p115, "Anti Fall (Back To Checkpoint If You Fall)", "AntiVoid", 0.2, t17.step, v332("antiVoid"))
	p115:Section("Movement")
	t33.speedOn = v335(p115, "Walk Speed", "SpeedOn", function(p117)
		t3.speedOn = p117
		t16.hook()
	end)
	v339(p115, "Speed", "SpeedValue", 16, 200, 32, 1, v332("speed"))
	v335(p115, "Jump Power", "JumpOn", function(p118)
		t3.jumpOn = p118
		t16.hook()
	end)
	v339(p115, "Jump Power Amount", "JumpPower", 50, 300, 70, 5, v332("jumpPower"))
	v335(p115, "Infinite Jump", "InfJump", function(p119)
		t3.infJump = p119
		t16.hook()
	end)
	v335(p115, "Custom Gravity", "GravityOn", function(p120)
		t3.gravityOn = p120
		t16.hook()
	end)
	v339(p115, "Gravity", "Gravity", 10, 196, 196, 1, v332("gravity"))
	t33.fly = v335(p115, "Fly", "Fly", function(p121)
		t3.fly = p121
		t16.hook()

		if not p121 then
			local v428 = v47()

			if v428 then
				v428.AssemblyLinearVelocity = Vector3.zero
			end
		end
	end)
	v339(p115, "Fly Speed", "FlySpeed", 10, 300, 60, 5, v332("flySpeed"))
	t33.noclip = v335(p115, "Noclip", "Noclip", function(p122)
		t3.noclip = p122
		t16.hook()
	end)
	v335(p115, "Click To Teleport (Hold Ctrl And Click)", "ClickTp", function(p123)
		t3.clickTp = p123
		t16.hook()
	end)
	v344(p115, "Respawn", function()
		local v429 = v54()

		if v429 then
			v429.Health = 0
		end
	end)
	p115:Section("AFK")
	t33.antiAfk = v335(p115, "Anti AFK", "AntiAfk", v332("antiAfk"))
	t33.autoReconnect = v335(p115, "Auto Reconnect On Kick", "AutoReconnect", v332("autoReconnect"))
end
local function v430(p124)
	p124:Section("ESP")

	local function v431(p125, p126, p127)
		local function v432(p128)
			t3[p127] = p128

			if t18.any() then
				v35("Esp", 0.25, t18.step)
			else
				v37("Esp")
				t18.clear()
			end
		end

		return v335(p124, p125, p126, v432)
	end

	t33.finishEsp = v431("Show The Finish Through Walls", "FinishEsp", "finishEsp")
	v431("Line To The Finish", "FinishBeam", "finishBeam")
	v431("Show My Checkpoint", "CheckpointEsp", "checkpointEsp")
	v431("Show Kill Parts", "KillEsp", "killEsp")
	p124:Section("World")
	v335(p124, "Full Bright", "FullBright", function(p129)
		t3.fullBright = p129
		v278(p129)
	end)
	p124:Section("Screen")
	v335(p124, "On-Screen Info", "Overlay", function(p130)
		t3.overlay = p130
		t35.sync(p130)
	end)
	p124:Section("Camera")
	v337(p124, "Custom FOV", "FovOn", 0.1, t24.fov, function(p131)
		t3.fovOn = p131

		if not p131 then
			t24.fov()
		end
	end)
	v339(p124, "FOV", "FovValue", 30, 120, 90, 1, v332("fov"))
end
local function v433(p132)
	p132:Section("Performance")
	v335(p132, "FPS Cap", "FpsCapOn", function(p133)
		t3.fpsCapOn = p133

		local v434 = v307
		local v435 = p133 and (tonumber(t3.fps) or 240)
		local v436 = v434(v435 or 0)

		t2.fpsSet = v436 and p133 or t2.fpsSet

		if p133 and not v436 then
			v38("Performance", "Your executor does not support FPS cap.", "Warning")
		end
	end)
	v339(p132, "Max FPS", "FpsValue", 15, 360, 240, 1, function(p134)
		t3.fps = p134

		if t3.fpsCapOn then
			v307(p134)
		end
	end)
	v335(p132, "No Rendering", "NoRender", function(p135)
		RunService:Set3dRenderingEnabled(not p135)
	end)
	v335(p132, "Hide Particles", "NoParticles", function(p136)
		t3.noParticles = p136
		v287(p136)
	end)
	v335(p132, "Low Graphics", "LowGraphics", function(p137)
		t3.lowGraphics = p137
		t23.apply(p137)
	end)
	v335(p132, "Stop Rendering When Roblox Is In The Background", "BgNoRender", function(p138)
		t3.bgNoRender = p138

		if not p138 and t2.bgOff then
			t2.bgOff = false
			RunService:Set3dRenderingEnabled(true)
		end
	end)
	p132:Section("Hide")
	v335(p132, "Hide Other Players", "HidePlayers", function(p139)
		t3.hidePlayers = p139
		t22.apply()

		if v30("hidePlayers") or v30("hideBoards") then
			v35("Hide", 2, t22.step)
		else
			v37("Hide")
		end
	end)
	v335(p132, "Hide Leaderboards", "HideBoards", function(p140)
		t3.hideBoards = p140
		t22.apply()

		if v30("hidePlayers") or v30("hideBoards") then
			v35("Hide", 2, t22.step)
		else
			v37("Hide")
		end
	end)
end
local function v437(p141)
	p141:Section("Discord Webhook")
	p141:Input({
		Title = "Webhook Link",
		Placeholder = "https://discord.com/api/webhooks/...",
		Flag = "WebhookUrl",
		Callback = function(p142)
			t3.webhook = tostring(p142 or "")
		end
	})
	v344(p141, "Send Test Message", function()
		local v438, v439 = t27.send("NEOX HUB Connected", t27.progress())
		local v440 = v38

		v440("Webhook", v438 and "Test message sent." or v439, v438 and "Success" or "Warning")
	end)
	p141:Section("Send Me A Message When")
	v335(p141, "I Reach New Stages", "HookStage", v332("hookStage"))
	v339(p141, "Every This Many Stages", "HookEvery", 1, 50, 10, 1, v332("hookEvery"))
	v335(p141, "I Finish The Whole Obby", "HookDone", v332("hookDone"))
	v335(p141, "Progress Report", "HookReport", function(p143)
		t3.hookReport = p143
		t28.lastReport = os.clock()
	end)
	v339(p141, "Report Every (Minutes)", "ReportEvery", 5, 120, 30, 5, v332("reportEvery"))
end
local function v441(p144)
	p144:Section("Overview")
	v331(v348(p144, "Server Info", "Checking..."), t25.server, 1)
	p144:Section("Server")
	v337(p144, "Auto Hop When Ping Is High", "PingHop", 5, t34.step, function(p145)
		t3.pingHop = p145
		t34.since = nil
	end)
	v339(p144, "Max Ping (ms)", "HopPing", 150, 1500, 400, 50, v332("hopPing"))
	v344(p144, "Rejoin", v306)
	v344(p144, "Server Hop", function()
		if not v298(false) then
			v38("Server", "No other server found.", "Warning")
		end
	end)
	v344(p144, "Join Smallest Server", function()
		if not v298(true) then
			v38("Server", "No other server found.", "Warning")
		end
	end)
	p144:Section("Utility")
	v344(p144, "Copy Job Id", function()
		v27:Copy(game.JobId)
	end)
end
local function v442(p146, p147)
	local _

	return setmetatable({}, {
		__index = function(p148, p149)
			local v447 = p146[p149]

			if type(v447) ~= "function" then
				return v447
			end

			local function v448(...)
				local ok, result = pcall(v447, p146, select(2, ...))

				if ok then
					return result
				end

				v38("NEOX HUB", p147 .. ": " .. tostring(result), "Error")

				return nil
			end

			return v448
		end
	})
end
local function v451(p150, p151, p152, p153)
	local _

	return p150:Tab({
		Title = p151,
		Icon = p152,
		Build = function(p154)
			v378(p151, function()
				p153(v442(p154, p151))
			end)
		end
	})
end

local v456 = v377:TabSection({
	Title = "Main"
})

v451(v456, "Farm", "rocket", v386)
v451(v456, "Stages", "flag", v395)
v451(v456, "Trails", "sparkles", v403)
v451(v456, "Players", "users", v412)
v451(v456, "Stats", "trophy", v426)

local v457 = v377:TabSection({
	Title = "Utility"
})

v451(v457, "Player", "user", v427)
v451(v457, "Visuals", "eye", v430)
v451(v457, "Performance", "gauge", v433)
v451(v457, "Webhook", "bell", v437)
v451(v457, "Server", "server", v441)
v378("Settings", function()
	local v458 = v377:SettingsTab({
		Server = false
	})

	v458:Section("Keybinds")

	local function v459(p155, p156, p157)
		v458:Keybind({
			Title = p155,
			Flag = p156,
			Callback = function()
				if not t33[p157] then
					pcall(function()
						v377:BuildAllTabs()
					end)
				end

				local v460 = t33[p157]

				if v460 then
					v460:Set(not v460.Value)
				end
			end
		})
	end

	v459("Auto Complete Stages Key", "AutoFarmKey", "autoFarm")
	v459("God Mode Key", "GodModeKey", "godMode")
	v459("Fly Key", "FlyKey", "fly")
	v459("Noclip Key", "NoclipKey", "noclip")
	v459("Walk Speed Key", "SpeedKey", "speedOn")
	v458:Keybind({
		Title = "Complete This Stage Key",
		Flag = "CompleteKey",
		Callback = function()
			task.spawn(t10.complete)
		end
	})
	v458:Keybind({
		Title = "Teleport To The Finish Key",
		Flag = "FinishKey",
		Callback = function()
			t8.toFinish()
		end
	})
	v458:Keybind({
		Title = "Stop Everything Key",
		Flag = "StopAllKey",
		Callback = function()
			for _, v in ipairs(t31) do
				if type(v) == "table" and v.Value == true then
					if type(v.Set) == "function" then
						pcall(v.Set, v, false)
					end
				end
			end

			t10.note = "Off"
			v38("NEOX HUB", "Stopped every auto feature.", "Warning")
		end
	})
end)
pcall(function()
	v33(UserInputService.WindowFocusReleased, function()
		if t3.bgNoRender then
			t2.bgOff = true
			RunService:Set3dRenderingEnabled(false)
		end
	end)
	v33(UserInputService.WindowFocused, function()
		if t2.bgOff then
			t2.bgOff = false
			RunService:Set3dRenderingEnabled(true)
		end
	end)
end)

do
	v33(LocalPlayer.Idled, function()
		if t3.antiAfk then
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end
	end)
end

pcall(function()
	v33(GuiService.ErrorMessageChanged, function()
		if t3.autoReconnect then
			task.delay(4, v306)
		end
	end)
end)

do
	local function v463(p158)
		if p158 then
			local Humanoid = p158:WaitForChild("Humanoid", 10)

			if Humanoid then
				v33(Humanoid.Died, function()
					t2.deaths += 1
				end)
			end
		end
	end

	if LocalPlayer.Character then
		task.spawn(v463, LocalPlayer.Character)
	end

	v33(LocalPlayer.CharacterAdded, v463)
end

pcall(t11.hook)
v35("Watch", 1, t28.step)