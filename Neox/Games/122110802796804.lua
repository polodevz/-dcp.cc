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
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local LocalPlayer = Players.LocalPlayer

local function v16()
	local function v17()
		return getgenv()
	end

	local ok, result = pcall(v17)
	local _G_ = ok and type(result) == "table" and result or _G

	return _G_
end

local v21 = v16()

if type(v21.NEOX_HS_Unload) == "function" then
	pcall(v21.NEOX_HS_Unload)
end

local function v22()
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

local v30 = v22()

do
	if not v30 then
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
	step = nil,
	stepAt = os.clock(),
	shared = {},
	lastProgress = os.clock(),
	finished = false,
	usedPrompts = {},
	stepTries = {},
	personalIdx = 1,
	stats = {
		steps = 0,
		prompts = 0,
		forced = 0,
		skipped = 0,
		teas = 0,
		stories = 0,
		fuses = 0,
		teleports = 0,
		notes = 0,
		seats = 0
	}
}
local t3 = {
	autoStory = false,
	skipPersonal = false,
	forceTasks = false,
	forceAfter = 25,
	autoGather = false,
	followOutlines = false,
	glide = false,
	autoTea = false,
	autoLobby = false,
	autoNear = false,
	autoSeat = false,
	autoFuse = false,
	autoChase = false,
	instantPrompts = false,
	closeNotes = false,
	hobAlert = false,
	hobAlertDist = 40,
	antiVoid = false,
	noScares = false,
	muteScares = false,
	noShake = false,
	noEdges = false,
	noStatic = false,
	noFlicker = false,
	hideMonster = false,
	espMonster = false,
	espNpc = false,
	espObjective = false,
	espItems = false,
	espPlayers = false,
	espDistance = false,
	espSize = 13,
	speedOn = false,
	speed = 22,
	infStamina = false,
	noclip = false,
	jumpOn = false,
	thirdPerson = false,
	zoom = 12,
	clickTp = false,
	fullBright = false,
	noFog = false,
	lightOn = false,
	lightRange = 40,
	keepFlashlight = false,
	fovOn = false,
	fov = 15,
	overlay = false,
	noParticles = false,
	lowGraphics = false,
	bgNoRender = false,
	webhook = "",
	hookFinish = false,
	hookChapter = false,
	hookTea = false,
	hookReport = false,
	hookEvery = 30,
	pingHop = false,
	hopPing = 400,
	antiAfk = false,
	autoReconnect = false,
	fpsCapOn = false,
	fps = 240
}

local function v33(p1)
	return t3[p1] == true
end

local t4 = {}
local t5 = {}

local function v36(p2, p3)
	local connection = p2:Connect(function(...)
		pcall(p3, ...)
	end)

	table.insert(t4, connection)

	return connection
end
local function v38(p4, p5, p6)
	if t5[p4] then
		return
	end

	local t6 = {}

	t5[p4] = t6
	task.spawn(function()
		while t2.alive do
			if t5[p4] == t6 then
				pcall(p6)

				if t5[p4] == t6 then
					task.wait(p5 and p5 > 0 and p5 or nil)

					continue
				end
			end

			break
		end
	end)
end
local function v40(p7)
	t5[p7] = nil
end
local function v41(p8, p9, p10)
	pcall(function()
		v30:Notify(p8, p9, p10 or "Info", 4)
	end)
end
local function v42(p11, p12)
	local v43 = t2.tried[p11]

	if v43 and os.clock() < v43 then
		return true
	end

	if p12 then
		t2.tried[p11] = os.clock() + p12
	end

	return false
end
local function v44(p13, p14, p15)
	local now = os.clock()
	local v46 = t2.stepTries[p13]

	if not v46 or p15 and p15 < now - v46.at then
		v46 = {
			n = 0,
			at = now
		}
		t2.stepTries[p13] = v46
	end

	if p14 <= v46.n then
		return false
	end

	v46.n += 1

	return true
end
local function v47(p16)
	return LocalPlayer:GetAttribute(p16)
end
local function v48(p17, p18)
	return tonumber(p17) or p18 or 0
end
local function v49(p19)
	local v50 = math.max(math.floor(p19), 0)
	local v51 = v50 // 3600
	local v52 = v50 % 3600 // 60
	local v53 = v50 % 60

	if v51 > 0 then
		return string.format("%dh %02dm", v51, v52)
	end

	return string.format("%dm %02ds", v52, v53)
end
local function v54()
	local Character = LocalPlayer.Character

	return Character and Character:FindFirstChild("HumanoidRootPart")
end
local function v56()
	return LocalPlayer.Character
end
local function v57()
	local v58 = v56()

	return v58 and v58:FindFirstChildOfClass("Humanoid")
end
local function v59(p20)
	return Vector3.new(p20.X, 0, p20.Z)
end

local VirtualInputManager

pcall(function()
	VirtualInputManager = game:GetService("VirtualInputManager")
end)

local t7
local t8 = {
	alive = function()
		local v63 = v57()

		return v63 ~= nil and v63.Health > 0 and v54() ~= nil
	end
}
local t9 = {
	cache = {}
}

do
	t9.load = function(p21, p22)
		local v65 = t9.cache[p21]

		if v65 ~= nil then
			local v66 = v65 or nil

			return v66
		end

		local u67

		pcall(function()
			u67 = p22()
		end)

		if not u67 or not u67:IsA("ModuleScript") then
			return nil
		end

		local ok, result = pcall(require, u67)

		if not ok or type(result) ~= "table" then
			t9.cache[p21] = false
			task.delay(5, function()
				if t9.cache[p21] == false then
					t9.cache[p21] = nil
				end
			end)

			return nil
		end

		t9.cache[p21] = result

		return result
	end
end

do
	t9.kit = function(p23)
		local function v70()
			local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
			local StoryKit = PlayerScripts and PlayerScripts:FindFirstChild("StoryKit")

			return StoryKit and StoryKit:FindFirstChild(p23)
		end

		return t9.load("kit:" .. p23, v70)
	end
end

t9.story = function(p24)
	local function v73()
		local StoryContent = ReplicatedStorage:FindFirstChild("StoryContent")

		return StoryContent and StoryContent:FindFirstChild(p24)
	end

	return t9.load("story:" .. p24, v73)
end
t9.shared = function(p25)
	local function v75()
		local StoryKit = ReplicatedStorage:FindFirstChild("StoryKit")

		return StoryKit and StoryKit:FindFirstChild(p25)
	end

	return t9.load("shared:" .. p25, v75)
end

local function v77(p26)
	local StoryKitNet = ReplicatedStorage:FindFirstChild("StoryKitNet")

	return StoryKitNet and StoryKitNet:FindFirstChild(p26)
end
local function v79(p27, ...)
	local v80 = v77(p27)

	if not v80 or not v80:IsA("RemoteEvent") then
		return false
	end

	local v81 = table.pack(...)

	local function v82()
		v80:FireServer(table.unpack(v81, 1, v81.n))
	end

	return pcall(v82)
end
local function v83(p28, ...)
	if type(p28) ~= "function" then
		return nil
	end

	local ok, result, result2 = pcall(p28, ...)

	if ok then
		return result, result2
	end

	return nil
end
local function v87(p29, p30)
	local Map = workspace:FindFirstChild("Map")
	local v89 = Map and Map:FindFirstChild(p29)

	if not v89 then
		return nil
	end

	if p30 then
		return v89:FindFirstChild(p30, true)
	end

	return v89
end
local function v90(p31)
	if typeof(p31) == "Vector3" then
		return p31
	end

	if typeof(p31) == "CFrame" then
		return p31.Position
	end

	if typeof(p31) ~= "Instance" then
		return nil
	end

	if p31:IsA("BasePart") then
		return p31.Position
	end

	if p31:IsA("Attachment") then
		return p31.WorldPosition
	end

	if p31:IsA("Model") then
		local ok, result = pcall(p31.GetPivot, p31)

		return ok and result.Position or nil
	end

	local BasePart = p31:FindFirstAncestorWhichIsA("BasePart")

	return BasePart and BasePart.Position or nil
end

local t10

t10 = {
	stepsCache = nil,
	pointsCache = nil,
	steps = function()
		if not t10.stepsCache then
			local Steps = t9.story("Steps")

			if type(Steps) == "table" and #Steps > 0 then
				t10.stepsCache = Steps
			end
		end

		return t10.stepsCache or {}
	end,
	points = function()
		if not t10.pointsCache then
			local SkipPoints = t9.story("SkipPoints")

			if type(SkipPoints) == "table" then
				if #SkipPoints > 0 then
					t10.pointsCache = SkipPoints
				end
			end
		end

		return t10.pointsCache or {}
	end
}

do
	t10.indexOf = function(p32)
		for i, v in ipairs(t10.steps()) do
			if v.id == p32 then
				return i
			end
		end

		return nil
	end
end

t10.index = function()
	local StoryStep = v47("StoryStep")

	if StoryStep == "end" then
		return #t10.steps() + 1
	end

	local v100 = StoryStep and t10.indexOf(StoryStep)

	if v100 then
		return v100
	end

	return t2.step
end
t10.current = function()
	local v101 = t10.index()

	return v101 and t10.steps()[v101] or nil, v101
end
t10.title = function(p33)
	for _, v in ipairs(t10.points()) do
		if v.id == p33 then
			return v.title or p33
		end
	end

	return p33
end

do
	t10.chapter = function(p34)
		local chapter

		for _, v in ipairs(t10.points()) do
			if v.chapter then
				chapter = v.chapter

				continue
			end

			if v.id == p34 then
				return chapter
			end
		end

		return nil
	end
end

do
	t10.objective = function()
		local ObjectiveUI = t9.kit("ObjectiveUI")
		local v108 = ObjectiveUI and v83(ObjectiveUI.get)

		if type(v108) == "string" and v108 ~= "" then
			return (v108:gsub("<[^>]+>", ""))
		end

		return nil
	end
end

t10.locked = function()
	local CutsceneCamera = t9.kit("CutsceneCamera")

	return CutsceneCamera and v83(CutsceneCamera.isLocked) == true or false
end
t10.ended = function()
	return v47("StoryStep") == "end" or t2.finished
end
t10.progress = function()
	local v110 = t10.index()
	local v111 = #t10.steps()

	if v110 then
		if v111 ~= 0 then
			return math.min(v110 - 1, v111), v111
		end
	end

	return 0, v111
end

do
	local s1 = "typeName"

	local function v113(p35)
		local v114 = ({
			personal = "Your own part",
			gather = "Meet up",
			task = "Task",
			seats = "Take a seat",
			cutscene = "Cutscene"
		})[p35 or ""]

		if not v114 then
			v114 = tostring(p35 or "Unknown")
		end

		return v114
	end

	t10[s1] = v113
end

t10.onStep = function(p36, p37, p38, p39)
	if typeof(p36) ~= "number" then
		return
	end

	local step = t2.step

	t2.step = p36
	t2.stepAt = os.clock()
	t2.lastProgress = os.clock()
	t2.shared = {}
	t2.usedPrompts = {}
	t2.stepTries = {}
	t2.personalIdx = 1
	t2.doneSent = nil

	if step == nil or p36 < step or p36 == 1 then
		t2.finishNoted = nil
		t2.finished = false
	end

	if typeof(p38) == "table" then
		for _, v in ipairs(p38) do
			t2.shared[v] = true
		end
	end

	if step and step < p36 then
		local stats = t2.stats

		stats.steps += p36 - step
	end

	if p37 then
		t2.finished = true
	end

	local v119 = t10.steps()[p36]

	if v119 and step ~= p36 then
		local v120 = t10.chapter(v119.id)

		if v120 and v120 ~= t2.lastChapter then
			t2.lastChapter = v120

			if v33("hookChapter") and t7 then
				task.spawn(t7.send, "New Chapter", "**Chapter:** " .. v120 .. "\n**Step:** " .. t10.title(v119.id), 9133302)
			end
		end

		if v119.id == "title" then
			t10.onFinish()
		end
	end
end
t10.onShared = function(p40, p41)
	if p40 == t2.step and typeof(p41) == "string" then
		t2.shared[p41] = true
		t2.lastProgress = os.clock()
	end
end
t10.onFinish = function()
	if t2.finishNoted then
		return
	end

	t2.finishNoted = true

	local stats = t2.stats

	stats.stories += 1
	v41("Story", "You survived The Sleepover!", "Success")

	if v33("hookFinish") and t7 then
		task.spawn(t7.send, "Story Finished", "**Player:** " .. LocalPlayer.DisplayName .. "\n**Time:** " .. v49(os.clock() - t2.startClock), 2278750)

		if v33("autoLobby") then
			task.delay(6, function()
				if v33("autoLobby") then
					v79("StoryBackToLobby")
				end
			end)

			return
		end
	elseif v33("autoLobby") then
		task.delay(6, function()
			if v33("autoLobby") then
				v79("StoryBackToLobby")
			end
		end)
	end
end

local t11

t11 = {
	busy = false,
	ground = function(p42, p43)
		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude

		local filterDescendantsInstances = { LocalPlayer.Character }

		if typeof(p43) == "Instance" then
			table.insert(filterDescendantsInstances, p43)
		end

		local StoryKitActors = workspace:FindFirstChild("StoryKitActors")

		if StoryKitActors then
			table.insert(filterDescendantsInstances, StoryKitActors)
		end

		raycastParams.FilterDescendantsInstances = filterDescendantsInstances
		raycastParams.RespectCanCollide = true

		local hit = workspace:Raycast(p42 + Vector3.new(0, 3, 0), Vector3.new(0, -14, 0), raycastParams)

		return hit and hit.Position or nil
	end,
	spotNear = function(p44, p45)
		local v127 = v54()

		if not v127 then
			return nil
		end

		local v128 = p45 or 3
		local v129 = p44
		local v130 = t11.ground(v129)
		local t12 = {}
		local v132 = v59(v127.Position - v129)

		if v132.Magnitude > 0.1 then
			table.insert(t12, v132.Unit)
		end

		for i = 0, 315, 45 do
			local v134 = math.rad(i)

			table.insert(t12, Vector3.new(math.cos(v134), 0, math.sin(v134)))
		end

		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams.FilterDescendantsInstances = { LocalPlayer.Character }
		raycastParams.RespectCanCollide = true

		local Y = v130 and v130.Y or v129.Y - 2.5

		for _, v in ipairs(t12) do
			local vector3 = Vector3.new(v129.X, Y + 2.5, v129.Z)

			if workspace:Raycast(vector3, v * v128, raycastParams) then
				continue
			end

			local v140 = t11.ground(vector3 + v * v128)

			if v140 and math.abs(v140.Y - Y) < 4 then
				return v140, v129
			end
		end

		return v130 or Vector3.new(v129.X, Y, v129.Z), v129
	end,
	place = function(p46, p47)
		local v141 = v56()
		local v142 = v54()
		local v143 = v57()

		if v141 and v142 then
			if v143 and v143.Health > 0 then
				local v144 = p46 + Vector3.new(0, v143.HipHeight + v142.Size.Y / 2 + 0.1, 0)
				local vector3 = p47 and v59(p47 - v144) or Vector3.zero
				local cFrame = vector3.Magnitude > 0.1 and CFrame.lookAt(v144, v144 + vector3.Unit) or CFrame.new(v144) * v142.CFrame.Rotation

				if v143.Sit then
					v143.Sit = false
				end

				if v33("glide") then
					local v147 = math.clamp((v142.Position - v144).Magnitude / 24, 0.05, 6)
					local t13 = {}

					for _, descendant in ipairs(v141:GetDescendants()) do
						if descendant:IsA("BasePart") and descendant.CanCollide then
							t13[descendant] = true
							descendant.CanCollide = false
						end
					end

					local tween = TweenService:Create(v142, TweenInfo.new(v147, Enum.EasingStyle.Linear), {
						CFrame = cFrame
					})

					tween:Play()

					local now = os.clock()

					while os.clock() - now < v147 + 0.2 and tween.PlaybackState == Enum.PlaybackState.Playing do
						v142.AssemblyLinearVelocity = Vector3.zero
						task.wait()
					end

					for k in pairs(t13) do
						if k.Parent then
							k.CanCollide = true
						end
					end
				else
					pcall(function()
						v141:PivotTo(cFrame)
					end)
				end

				pcall(function()
					v142.AssemblyLinearVelocity = Vector3.zero
				end)

				local stats = t2.stats

				stats.teleports += 1

				return true
			end
		end

		return false
	end
}

do
	t11.near = function(p48, p49)
		local v155 = v90(p48)

		if not v155 then
			return false
		end

		local v156 = v54()

		if v156 then
			if (v156.Position - v155).Magnitude <= (p49 or 3) + 2.5 then
				return true
			end
		end

		local v157 = t11.spotNear(v155, p49)

		if v157 then
			return t11.place(v157, v155)
		end

		return false
	end
end

do
	t11.to = function(p50)
		local v158 = v90(p50)

		if v158 then
			return t11.place(t11.ground(v158, typeof(p50) == "Instance" and p50 or nil) or v158)
		end

		return false
	end
end

do
	t11.inside = function(p51)
		if typeof(p51) ~= "Instance" then
			return false
		end

		local v159 = v54()

		if not v159 then
			return false
		end

		if p51:IsA("Model") then
			p51 = p51.PrimaryPart or p51:FindFirstChildWhichIsA("BasePart", true) or p51
		end

		if not p51:IsA("BasePart") then
			local v160 = v90(p51)

			return v160 ~= nil and (v160 - v159.Position).Magnitude <= 5
		end

		local v161 = p51.CFrame:PointToObjectSpace(v159.Position)
		local v162 = p51.Size / 2 + Vector3.new(1, 1.5, 1)

		return math.abs(v161.X) <= v162.X and math.abs(v161.Y) <= v162.Y and math.abs(v161.Z) <= v162.Z
	end
end

local function v163(p52, p53)
	local v164 = v87(p52, p53)

	if v164 then
		return v164
	end

	local Map = workspace:FindFirstChild("Map")

	return Map and Map:FindFirstChild(p53, true) or nil
end

local t14 = {
	all = {},
	hooked = false,
	instant = {}
}

do
	t14.instantApply = function(p54)
		if v33("instantPrompts") then
			if p54.Name == "StoryPrompt" then
				if t14.instant[p54] == nil then
					t14.instant[p54] = p54.HoldDuration
				end

				if p54.HoldDuration ~= 0 then
					p54.HoldDuration = 0
				end

				return
			end
		end
	end
end

t14.instantRestore = function()
	for k, v in pairs(t14.instant) do
		if k.Parent then
			pcall(function()
				k.HoldDuration = v
			end)
		end
	end

	table.clear(t14.instant)
end

do
	t14.track = function(p55)
		if p55:IsA("ProximityPrompt") then
			t14.all[p55] = true

			if v33("instantPrompts") then
				task.defer(t14.instantApply, p55)
			end
		end
	end
end

t14.hook = function()
	if t14.hooked then
		return
	end

	t14.hooked = true
	task.spawn(function()
		local n1 = 0

		for _, descendant in ipairs(workspace:GetDescendants()) do
			if descendant:IsA("ProximityPrompt") then
				t14.all[descendant] = true
			end

			n1 += 1

			if n1 % 4000 == 0 then
				task.wait()
			end
		end
	end)
	v36(workspace.DescendantAdded, t14.track)
end
t14.owner = function(p56)
	local Parent = p56.Parent

	if Parent then
		if Parent:IsA("Attachment") then
			Parent = Parent.Parent
		end
	end

	return Parent
end
t14.target = function(p57)
	local Parent = p57.Parent

	if Parent then
		if Parent:IsA("Attachment") then
			return Parent
		end
	end

	return Parent
end
t14.kind = function(p58)
	if p58.Name ~= "StoryPrompt" then
		return nil
	end

	local Parent = p58.Parent

	if Parent and Parent:IsA("Attachment") then
		if Parent.Name == "StoryPicturePrompt" then
			return "picture"
		end

		if Parent.Name == "StoryDanielPagesPrompt" then
			return "pages"
		end
	end

	return "story"
end
t14.inTea = function(p59)
	local TeaPartyRoom = v87("TeaPartyRoom")

	return TeaPartyRoom ~= nil and p59:IsDescendantOf(TeaPartyRoom)
end
t14.usable = function(p60)
	if not p60.Parent or not p60.Enabled or not p60:IsDescendantOf(workspace) then
		return false
	end

	if not v90(t14.target(p60)) then
		return false
	end

	local Character = LocalPlayer.Character

	if Character and p60:IsDescendantOf(Character) then
		return false
	end

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and player.Character and p60:IsDescendantOf(player.Character) then
			return false
		end
	end

	return true
end
t14.list = function(p61)
	local t15 = {}

	for k in pairs(t14.all) do
		if k.Parent then
			local v181 = t14.kind(k)

			if v181 and (v181 == "story" or p61) and t14.usable(k) and not t14.inTea(k) then
				table.insert(t15, k)
			end
		else
			t14.all[k] = nil
		end
	end

	return t15
end
t14.pos = function(p62)
	return v90(t14.target(p62))
end
t14.ready = function(p63)
	local v182 = t2.usedPrompts[p63]

	return not (v182 and os.clock() < v182.untilAt)
end
t14.nearest = function(p64, p65)
	local v183 = v54()

	if not v183 then
		return nil
	end

	local v184
	local huge = math.huge

	for _, v in ipairs(t14.list(p64)) do
		if t14.ready(v) and (not p65 or p65(v)) then
			local v188 = t14.pos(v)

			if v188 then
				local Magnitude = (v188 - v183.Position).Magnitude

				if Magnitude < huge then
					v184 = v
					huge = Magnitude
				end
			end
		end
	end

	return v184, huge
end
t14.mark = function(p66)
	local v190 = t2.usedPrompts[p66] or {
		tries = 0,
		untilAt = 0
	}

	t2.usedPrompts[p66] = v190
	v190.tries += 1

	if v190.tries >= 6 then
		v190.untilAt = math.huge
	elseif v190.tries >= 3 then
		v190.untilAt = os.clock() + 12
	else
		v190.untilAt = os.clock() + 3
	end

	return v190
end
t14.press = function(p67)
	if not p67 or not p67.Parent or not p67.Enabled then
		return false
	end

	local v191 = false

	if type(fireproximityprompt) == "function" then
		v191 = pcall(fireproximityprompt, p67, 0) or pcall(fireproximityprompt, p67)
	end

	v191 = v191 or pcall(function()
		p67:InputHoldBegin()
		task.wait(math.max(p67.HoldDuration, 0) + 0.05)
		p67:InputHoldEnd()
	end)

	if v191 then
		local stats = t2.stats

		stats.prompts += 1
	end

	return v191
end

do
	t14.use = function(p68)
		if p68 then
			if p68.Parent then
				t14.mark(p68)

				local v193 = t14.pos(p68)

				if not v193 then
					return false
				end

				local v194 = math.clamp((p68.MaxActivationDistance or 8) - 2, 1.5, 3)

				if not t11.near(v193, v194) then
					return false
				end

				task.wait(0.15)

				return t14.press(p68)
			end
		end

		return false
	end
end

t14.label = function(p69)
	local ActionText = p69.ActionText
	local v196 = tostring(ActionText or "")
	local v197 = tostring(p69.ObjectText or "")

	if v197 == "" then
		return v196 ~= "" and v196 or "Something"
	end

	return v196 .. " " .. v197
end

local t16 = {
	list = function()
		local t17 = {}
		local v200 = v54()

		for _, descendant in ipairs(workspace:GetDescendants()) do
			if descendant:IsA("Highlight") and descendant.Name == "StoryOutline" and descendant.Enabled then
				local Adornee = descendant.Adornee or descendant.Parent

				if Adornee then
					if Adornee == workspace then
						continue
					end

					if Adornee:IsDescendantOf(workspace) and (not LocalPlayer.Character or not Adornee:IsDescendantOf(LocalPlayer.Character)) then
						local v204 = v90(Adornee)

						if v204 then
							table.insert(t17, {
								inst = Adornee,
								pos = v204,
								dist = v200 and (v204 - v200.Position).Magnitude or 0
							})
						end
					end
				end
			end
		end

		table.sort(t17, function(p70, p71)
			return p70.dist < p71.dist
		end)

		return t17
	end
}

t16.cached = function()
	if not t16.at or os.clock() - t16.at > 1.5 then
		t16.at = os.clock()
		t16.last = t16.list()
	end

	return t16.last or {}
end

local t18, t19, t20, t21, t22

do
	local t23 = {
		at = nil,
		isOpen = function()
			local NoteUI = t9.kit("NoteUI")
			local DanielPages = t9.story("DanielPages")

			return NoteUI and v83(NoteUI.isOpen) == true or DanielPages and v83(DanielPages.isOpen) == true or false
		end
	}

	t23.step = function(p72)
		if not t23.isOpen() then
			t23.at = nil

			return false
		end

		t23.at = t23.at or os.clock()

		if (p72 or 0) <= os.clock() - t23.at then
			local NoteUI = t9.kit("NoteUI")
			local DanielPages = t9.story("DanielPages")

			if NoteUI and v83(NoteUI.isOpen) == true then
				v83(NoteUI.close)
			end

			if DanielPages and v83(DanielPages.isOpen) == true then
				v83(DanielPages.close)
			end

			t23.at = nil

			local stats = t2.stats

			stats.notes += 1
		end

		return true
	end
	t18 = {
		lastIn = nil,
		cfg = function()
			local Fuses = t9.story("Fuses")

			return Fuses and type(Fuses.Config) == "table" and Fuses.Config or {}, Fuses
		end,
		folder = function()
			return workspace:FindFirstChild(t18.cfg().Folder or "StoryFuses")
		end,
		holding = function()
			local v217 = v47
			local v218 = v217(t18.cfg().Holding or "StoryFuse")

			return type(v218) == "string" and v218 or nil
		end,
		placed = function()
			local v219 = t18.folder()

			return v219 and tonumber(v219:GetAttribute("In")) or 0
		end,
		free = function()
			local v220 = t18.folder()

			if not v220 then
				return {}
			end

			local attribute = v220:GetAttribute(t18.cfg().Hint or "Hint")
			local v222 = v54()
			local t24 = {}

			for _, child in ipairs(v220:GetChildren()) do
				local v226 = child:GetAttribute("State") == "spot" and v90(child)

				if v226 then
					table.insert(t24, {
						inst = child,
						d = v222 and (v226 - v222.Position).Magnitude or 0,
						hint = child.Name == attribute
					})
				end
			end

			table.sort(t24, function(p73, p74)
				if p73.hint == p74.hint then
					return p73.d < p74.d
				end

				return p73.hint
			end)

			return t24
		end,
		slot = function()
			local _, v228 = t18.cfg()
			local v229 = v228 and v83(v228.slot, t18.placed() + 1)

			if typeof(v229) == "Instance" then
				return v229
			end

			return v163("Basement", "BreakerBox")
		end
	}
	t18.step = function()
		if not t18.folder() then
			return false, "Waiting for the fuses to show up"
		end

		local Event = t18.cfg().Event or "StoryFuse"

		if t18.holding() then
			if v42("fuseIn", 1.5) then
				return true, "Putting the fuse in"
			end

			if v44("fuseIn", 6, 30) then
				local v231 = t18.slot()

				if not v231 then
					return false, "Can't find the fuse box"
				end

				t11.near(v231, 2)
				task.wait(0.2)
				v79(Event, "in")

				return true, "Putting the fuse in"
			end

			return false, "The fuse box won't take it, trying again soon"
		end

		for _, v in ipairs(t18.free()) do
			local v234 = "fuse:" .. v.inst.Name

			if v42(v234, 2.5) or not v44(v234, 5, 40) then
				continue
			end

			t11.near(v.inst, 2)
			task.wait(0.2)
			v79(Event, "take", v.inst.Name)

			return true, "Grabbing " .. v.inst.Name
		end

		return false, "No fuse to grab right now"
	end
	t18.watch = function()
		local v235 = t18.placed()

		if t18.lastIn then
			if t18.lastIn < v235 then
				local stats = t2.stats

				stats.fuses += v235 - t18.lastIn
			end
		end

		t18.lastIn = v235
	end
	t19 = {
		busy = false,
		lastAt = 0,
		tries = 0,
		wasIn = false,
		inside = function()
			return v47("StoryTeaParty") == "in"
		end
	}
	t19.solve = function(p75)
		if not t19.busy then
			if t19.inside() then
				if not p75 and (os.clock() - t19.lastAt < 7 or t19.tries >= 5) then
					return false
				end

				local TeaParty = t9.story("TeaParty")
				local v238 = TeaParty and v83(TeaParty.get)
				local v239 = TeaParty and v83(TeaParty.answer)

				if not v238 or not v239 or type(v238.chairs) ~= "table" then
					return false
				end

				t19.busy = true
				t19.lastAt = os.clock()
				t19.tries += 1
				pcall(function()
					for i, chair in ipairs(v238.chairs) do
						if not t19.inside() then
							break
						end

						local thing = chair.thing and v239[chair.thing]

						if thing then
							local toys = v238.toys and v238.toys[thing]

							if toys then
								t11.near(toys, 2.5)
							end

							v79("StoryTeaParty", "take", thing)
							task.wait(0.45)

							local seat = chair.seat

							if typeof(seat) == "Instance" then
								t11.near(seat, 2.5)
							end

							v79("StoryTeaParty", "seat", i)
							task.wait(0.45)
						end
					end
				end)
				t19.busy = false

				return true
			end
		end

		return false
	end
	t19.watch = function()
		local v245 = t19.inside()

		if t19.wasIn and not v245 then
			if t19.tries > 0 then
				local stats = t2.stats

				stats.teas += 1

				if v33("hookTea") and t7 then
					task.spawn(t7.send, "Tea Party Solved", "Put every toy on the right chair.", 2278750)
				end
			end

			t19.tries = 0
			t19.lastAt = 0
		end

		t19.wasIn = v245
	end
	t19.answerText = function()
		local TeaParty = t9.story("TeaParty")
		local v248 = TeaParty and v83(TeaParty.get)
		local v249 = TeaParty and v83(TeaParty.answer)

		if not v248 or not v249 then
			return "Only shows inside the Tea Party"
		end

		local t25 = {}
		local chairs = v248.chairs or {}

		for i, chair in ipairs(chairs) do
			table.insert(t25, "Chair " .. i .. " (" .. tostring(chair.thing) .. "): " .. tostring(v249[chair.thing] or "?"))
		end

		return #t25 > 0 and table.concat(t25, "\n") or "Only shows inside the Tea Party"
	end

	local t26 = {
		folder = function(p76)
			local StorySeats = workspace:FindFirstChild("StorySeats")

			return StorySeats and p76 and StorySeats:FindFirstChild(p76.id) or nil
		end,
		seated = function()
			local v256 = v57()

			return v256 ~= nil and v256.SeatPart ~= nil
		end
	}

	t26.prompt = function(p77)
		local v257 = t26.folder(p77)
		local v258 = v54()
		local v259
		local huge = math.huge

		for _, v in ipairs(t14.list(false)) do
			local v263 = t14.owner(v)

			if v263 and v263:IsA("Seat") and (not v257 or v263:IsDescendantOf(v257)) and t14.ready(v) then
				local Magnitude = v258 and (v263.Position - v258.Position).Magnitude or 0

				if Magnitude < huge then
					v259 = v
					huge = Magnitude
				end
			end
		end

		return v259
	end
	t26.step = function(p78, p79)
		if t26.seated() then
			return true, "Seated, waiting for everyone"
		end

		if v42("seatGap", 1.2) then
			return true, "Taking a seat"
		end

		local v265 = t26.prompt(p78)

		if v265 then
			t14.use(v265)

			return true, "Taking a seat"
		end

		local v266 = t26.folder(p78)
		local children = v266 and v266:GetChildren() or {}

		for _, child in ipairs(children) do
			if not child:IsA("Seat") or child:GetAttribute("TakenBy") ~= nil or child:GetAttribute("Reserved") ~= nil or not v44("sit:" .. child.Name, 3, 30) then
				continue
			end

			t11.near(child, 2)
			task.wait(0.2)
			v79("StorySit", p79, child.Name)

			return true, "Taking a seat"
		end

		return false, "No free seat right now"
	end
	t20 = {
		info = function(p80)
			local StoryGathers = workspace:FindFirstChild("StoryGathers")
			local v271 = StoryGathers and p80 and StoryGathers:FindFirstChild(p80.id)

			if not v271 then
				return nil
			end

			local attribute = v271:GetAttribute("There")
			local attribute2 = v271:GetAttribute("Total")

			if typeof(attribute) == "number" and typeof(attribute2) == "number" then
				return attribute, attribute2
			end

			return nil
		end
	}
	t21 = {
		note = "Idle",
		target = nil,
		lockedAt = nil,
		PERSONAL = {
			walk = {
				{
					"MapleStreet",
					"Spot_EthanPorch"
				},
				{
					"EntryHallway",
					"Spot_FrontDoorInside"
				}
			},
			hidingPlace = {
				{
					"LilysRoom",
					"Trigger_EnterHidingPlace"
				},
				{
					"HidingPlace",
					"Spot_LilyEnd"
				}
			},
			chase = { {
				"HidingPlace",
				"WhiteDoorway"
			} }
		},
		forceTask = function(p81, p82)
			local v274 = false
			local flags = p81.flags or {}

			for _, v277 in ipairs(flags) do
				if not t2.shared[v277] then
					v79("StoryShare", p82, v277)
					v274 = true
					task.wait(0.35)
				end
			end

			if v274 then
				local stats = t2.stats

				stats.forced += 1
			end

			return v274
		end,
		gatherSpot = function(p83)
			if p83.spot then
				return v163(p83.room or "", p83.spot)
			end

			return nil
		end,
		personalTarget = function(p84)
			local v279 = t21.PERSONAL[p84.id]

			if not v279 then
				return nil
			end

			local v280 = math.clamp(t2.personalIdx or 1, 1, #v279)
			local v281 = v279[v280]
			local v282 = v163(v281[1], v281[2])

			if v282 and t11.inside(v282) and v280 < #v279 then
				t2.personalIdx = v280 + 1

				local v283 = v279[v280 + 1]

				v282 = v163(v283[1], v283[2])
			end

			return v282, v280 == #v279
		end,
		finishStep = function()
			local v284, v285 = t10.current()

			if not v284 or not v285 then
				return false, "No story step right now."
			end

			if v284.id == "title" then
				return false, "This is the last screen of the story."
			end

			if v284.type == "task" then
				t21.forceTask(v284, v285)

				return true, "Sent every part of the task."
			end

			if v284.type == "personal" then
				v79("StoryDone", v285)

				local stats = t2.stats

				stats.skipped += 1

				return true, "Finished your part."
			end

			if v284.type == "gather" then
				local v287 = t21.gatherSpot(v284)

				if v287 and t11.near(v287, 2) then
					return true, "Moved to the meeting spot."
				end

				return false, "Could not find the meeting spot."
			end

			if v284.type == "seats" then
				local v288, v289 = t26.step(v284, v285)

				return v288, v289 .. "."
			end

			return false, "This part is a cutscene, it ends by itself."
		end
	}
	t21.promptFilter = function(p85)
		local v290 = p85.id == "powerBox" and not t2.shared.pages

		local function v291(p86)
			local v292 = t14.kind(p86)

			if v292 == "picture" then
				return false
			end

			if v292 == "pages" then
				return v290
			end

			return true
		end

		return v291
	end
	t21.step = function()
		if not v33("autoStory") then
			t21.note = "Idle"

			return
		end

		if not t8.alive() then
			t21.note = "Waiting to respawn"
			task.wait(0.5)

			return
		end

		if t23.step(1.2) then
			t21.note = "Closing a note"
			task.wait(0.3)

			return
		end

		if t19.inside() then
			t21.note = t19.solve() and "Solving the Tea Party" or "Waiting for the Tea Party to finish"
			task.wait(0.5)

			return
		end

		local v293, v294 = t10.current()

		if not v293 or not v294 then
			t21.note = t10.ended() and "The story is over" or "Waiting for the story to start"
			task.wait(0.5)

			return
		end

		if v293.id == "title" then
			t21.note = "The story is over"
			task.wait(1)

			return
		end

		if v293.type == "cutscene" then
			t21.note = "Watching: " .. t10.title(v293.id)
			task.wait(0.5)

			return
		end

		if v293.type == "personal" and v33("skipPersonal") and os.clock() - t2.stepAt > 2.5 and not v42("done" .. v294, 6) and v44("done" .. v294, 3) then
			t21.note = "Skipping: " .. t10.title(v293.id)
			v79("StoryDone", v294)

			if t2.stepTries["done" .. v294].n == 1 then
				local stats = t2.stats

				stats.skipped += 1
			end

			task.wait(0.5)

			return
		end

		if t10.locked() then
			t21.lockedAt = t21.lockedAt or os.clock()

			if os.clock() - t21.lockedAt < 25 then
				t21.note = "Waiting, the game is moving you"
				task.wait(0.4)

				return
			end
		else
			t21.lockedAt = nil
		end

		if v293.type == "seats" then
			local v296, v297 = t26.step(v293, v294)

			t21.note = v297

			if v296 then
				task.wait(0.4)

				return
			end
		end

		local v298, v299, v300, v301, v302, v303, personalIdx, v305, v306

		if v293.type ~= "gather" then
			if v293.id == "fuses" then
				v298, v299 = t18.step()

				if v298 then
					t21.note = v299
					task.wait(0.4)

					return
				end
			end

			v300 = t14.nearest(true, t21.promptFilter(v293))

			if v300 then
				t21.target = v300
				t21.note = "Using: " .. t14.label(v300)
				t14.use(v300)
				task.wait(0.5)

				return
			end

			if v293.type == "personal" then
				v301, v302 = t21.personalTarget(v293)

				if v301 then
					if t11.inside(v301) then
						if v302 then
							t21.note = "Waiting for " .. t10.title(v293.id) .. " to finish"
							task.wait(0.4)

							return
						end
					elseif not v42("personal", 2.5) then
						v303 = v44
						personalIdx = t2.personalIdx or 1

						if v303("personal" .. v294 .. ":" .. personalIdx, 5, 30) then
							t21.note = "Going to: " .. t10.title(v293.id)
							t11.to(v301)
							task.wait(0.4)

							return
						end
					end
				end
			end

			v305 = os.clock() - t2.lastProgress

			if v293.type == "task" and v33("forceTasks") and v48(t3.forceAfter, 25) < v305 and not v42("force" .. v294, v48(t3.forceAfter, 25)) then
				t21.note = "Finishing the task for you"
				t21.forceTask(v293, v294)
				t2.lastProgress = os.clock()

				return
			end

			if v33("followOutlines") and v293.type ~= "gather" then
				for _, v in ipairs(t16.cached()) do
					if v.dist > 6 then
						v306 = "outline:" .. v.inst:GetFullName()

						if v42(v306, 3) then
							continue
						end

						if not v44(v306, 3, 45) then
							continue
						end

						t21.note = "Going to the marked spot"
						t11.near(v.inst, 3)
						task.wait(0.4)

						return
					end
				end
			end

			if v293.type ~= "gather" then
				t21.note = "Waiting for the next part"
			end

			task.wait(0.4)

			return
		end

		local v309 = t21.gatherSpot(v293)
		local v310 = v309 and v90(v309)
		local v311 = v54()
		local v312, v313 = t20.info(v293)
		local v314 = v312 and "  (" .. v312 .. " / " .. v313 .. " here)" or ""

		if not v310 or not v311 then
			t21.note = "Waiting for everyone at the meeting spot" .. v314

			if v293.id == "fuses" then
				v298, v299 = t18.step()

				if v298 then
					t21.note = v299
					task.wait(0.4)

					return
				end
			end

			v300 = t14.nearest(true, t21.promptFilter(v293))

			if v300 then
				t21.target = v300
				t21.note = "Using: " .. t14.label(v300)
				t14.use(v300)
				task.wait(0.5)

				return
			end

			if v293.type == "personal" then
				v301, v302 = t21.personalTarget(v293)

				if v301 then
					if t11.inside(v301) then
						if v302 then
							t21.note = "Waiting for " .. t10.title(v293.id) .. " to finish"
							task.wait(0.4)

							return
						end
					elseif not v42("personal", 2.5) then
						v303 = v44
						personalIdx = t2.personalIdx or 1

						if v303("personal" .. v294 .. ":" .. personalIdx, 5, 30) then
							t21.note = "Going to: " .. t10.title(v293.id)
							t11.to(v301)
							task.wait(0.4)

							return
						end
					end
				end
			end

			v305 = os.clock() - t2.lastProgress

			if v293.type == "task" and v33("forceTasks") and v48(t3.forceAfter, 25) < v305 and not v42("force" .. v294, v48(t3.forceAfter, 25)) then
				t21.note = "Finishing the task for you"
				t21.forceTask(v293, v294)
				t2.lastProgress = os.clock()

				return
			end

			if v33("followOutlines") and v293.type ~= "gather" then
				for _, v in ipairs(t16.cached()) do
					if v.dist > 6 then
						v306 = "outline:" .. v.inst:GetFullName()

						if v42(v306, 3) then
							continue
						end

						if not v44(v306, 3, 45) then
							continue
						end

						t21.note = "Going to the marked spot"
						t11.near(v.inst, 3)
						task.wait(0.4)

						return
					end
				end
			end

			if v293.type ~= "gather" then
				t21.note = "Waiting for the next part"
			end

			task.wait(0.4)

			return
		end

		local Magnitude = (v310 - v311.Position).Magnitude

		if not (math.max((v293.radius or 10) - 3, 3) < Magnitude) then
			t21.note = "Waiting for everyone at the meeting spot" .. v314

			if v293.id == "fuses" then
				v298, v299 = t18.step()

				if v298 then
					t21.note = v299
					task.wait(0.4)

					return
				end
			end

			v300 = t14.nearest(true, t21.promptFilter(v293))

			if v300 then
				t21.target = v300
				t21.note = "Using: " .. t14.label(v300)
				t14.use(v300)
				task.wait(0.5)

				return
			end

			if v293.type == "personal" then
				v301, v302 = t21.personalTarget(v293)

				if v301 then
					if t11.inside(v301) then
						if v302 then
							t21.note = "Waiting for " .. t10.title(v293.id) .. " to finish"
							task.wait(0.4)

							return
						end
					elseif not v42("personal", 2.5) then
						v303 = v44
						personalIdx = t2.personalIdx or 1

						if v303("personal" .. v294 .. ":" .. personalIdx, 5, 30) then
							t21.note = "Going to: " .. t10.title(v293.id)
							t11.to(v301)
							task.wait(0.4)

							return
						end
					end
				end
			end

			v305 = os.clock() - t2.lastProgress

			if v293.type == "task" and v33("forceTasks") and v48(t3.forceAfter, 25) < v305 and not v42("force" .. v294, v48(t3.forceAfter, 25)) then
				t21.note = "Finishing the task for you"
				t21.forceTask(v293, v294)
				t2.lastProgress = os.clock()

				return
			end

			if v33("followOutlines") and v293.type ~= "gather" then
				for _, v in ipairs(t16.cached()) do
					if v.dist > 6 then
						v306 = "outline:" .. v.inst:GetFullName()

						if v42(v306, 3) then
							continue
						end

						if not v44(v306, 3, 45) then
							continue
						end

						t21.note = "Going to the marked spot"
						t11.near(v.inst, 3)
						task.wait(0.4)

						return
					end
				end
			end

			if v293.type ~= "gather" then
				t21.note = "Waiting for the next part"
			end

			task.wait(0.4)

			return
		end

		if not v42("gather", 2) and v44("gather" .. v294, 6, 30) then
			t21.note = "Going to the meeting spot"
			t11.near(v309, 2)
			task.wait(0.3)

			return
		end

		t21.note = "Getting to the meeting spot" .. v314

		if v293.id == "fuses" then
			v298, v299 = t18.step()

			if v298 then
				t21.note = v299
				task.wait(0.4)

				return
			end
		end

		v300 = t14.nearest(true, t21.promptFilter(v293))

		if v300 then
			t21.target = v300
			t21.note = "Using: " .. t14.label(v300)
			t14.use(v300)
			task.wait(0.5)

			return
		end

		if v293.type == "personal" then
			v301, v302 = t21.personalTarget(v293)

			if v301 then
				if t11.inside(v301) then
					if v302 then
						t21.note = "Waiting for " .. t10.title(v293.id) .. " to finish"
						task.wait(0.4)

						return
					end
				elseif not v42("personal", 2.5) then
					if v44("personal" .. v294 .. ":" .. (t2.personalIdx or 1), 5, 30) then
						t21.note = "Going to: " .. t10.title(v293.id)
						t11.to(v301)
						task.wait(0.4)

						return
					end
				end
			end
		end

		v305 = os.clock() - t2.lastProgress

		if v293.type == "task" and v33("forceTasks") and v48(t3.forceAfter, 25) < v305 and not v42("force" .. v294, v48(t3.forceAfter, 25)) then
			t21.note = "Finishing the task for you"
			t21.forceTask(v293, v294)
			t2.lastProgress = os.clock()

			return
		end

		if v33("followOutlines") and v293.type ~= "gather" then
			for _, v in ipairs(t16.cached()) do
				if v.dist > 6 then
					v306 = "outline:" .. v.inst:GetFullName()

					if v42(v306, 3) then
						continue
					end

					if not v44(v306, 3, 45) then
						continue
					end

					t21.note = "Going to the marked spot"
					t11.near(v.inst, 3)
					task.wait(0.4)

					return
				end
			end
		end

		if v293.type ~= "gather" then
			t21.note = "Waiting for the next part"
		end

		task.wait(0.4)
	end
	t22 = {
		any = function()
			local v322 = v33("autoNear") or v33("autoSeat") or v33("autoFuse")

			return v322 or v33("autoChase") or v33("closeNotes")
		end,
		step = function()
			if not t8.alive() then
				return
			end

			if v33("closeNotes") then
				t23.step(0)
			end

			if v33("autoStory") then
				return
			end

			local v323, v324 = t10.current()

			if v323 and v33("autoChase") and v323.id == "chase" and not t10.locked() then
				local HidingPlace = v163("HidingPlace", "WhiteDoorway")

				if HidingPlace then
					if not (t11.inside(HidingPlace) or v42("chaseTp", 2)) then
						t11.to(HidingPlace)
					end
				end
			end

			if v323 and v33("autoSeat") and v323.type == "seats" then
				t26.step(v323, v324)
			end

			if v323 and v33("autoFuse") and v323.id == "fuses" then
				t18.step()
			end

			if v33("autoNear") then
				local v326 = v54()

				if not v326 then
					return
				end

				for _, v in ipairs(t14.list(false)) do
					local v329 = t14.pos(v)

					if v329 then
						if t14.ready(v) then
							if (v329 - v326.Position).Magnitude <= (v.MaxActivationDistance or 8) then
								local v330 = t14.owner(v)

								if not v330 or not v330:IsA("Seat") or v33("autoSeat") then
									t14.mark(v)
									t14.press(v)
									task.wait(0.15)
								end
							end
						end
					end
				end
			end
		end
	}
end

local t27 = {
	saved = {}
}

t27.wrap = function(p87, p88, p89)
	if type(p87) == "table" then
		if type(p87[p88]) == "function" then
			local v332 = tostring(p87) .. "." .. p88

			if t27.saved[v332] then
				return true
			end

			local v333 = p87[p88]
			local ok = pcall(function()
				p87[p88] = function(...)
					if t2.alive and p89() then
						return nil
					end

					return v333(...)
				end
			end)

			if ok then
				t27.saved[v332] = {
					mod = p87,
					name = p88,
					orig = v333
				}
			end

			return ok
		end
	end

	return false
end
t27.apply = function()
	local ScreenFX = t9.kit("ScreenFX")
	local CutsceneCamera = t9.kit("CutsceneCamera")
	local FirstPerson = t9.kit("FirstPerson")
	local Flashlight = t9.kit("Flashlight")

	local function v339()
		return v33("noShake") or v33("noScares")
	end

	t27.wrap(ScreenFX, "darkEdges", function()
		return v33("noEdges")
	end)
	t27.wrap(ScreenFX, "static", function()
		return v33("noStatic") or v33("noScares")
	end)
	t27.wrap(ScreenFX, "flash", function()
		return v33("noScares")
	end)
	t27.wrap(CutsceneCamera, "shake", v339)
	t27.wrap(CutsceneCamera, "punch", v339)
	t27.wrap(FirstPerson, "shake", v339)
	t27.wrap(FirstPerson, "kick", v339)
	t27.wrap(Flashlight, "flicker", function()
		return v33("noFlicker")
	end)
end

do
	t27.restore = function()
		for _, v in pairs(t27.saved) do
			pcall(function()
				v.mod[v.name] = v.orig
			end)
		end

		table.clear(t27.saved)
	end
end

local t28

t28 = {
	names = nil,
	muted = {},
	hooked = false,
	list = function()
		if t28.names then
			return t28.names
		end

		local Sounds = t9.story("Sounds")

		if type(Sounds) ~= "table" then
			return {}
		end

		local names = {}

		for k, Sound in pairs(Sounds) do
			if type(Sound) == "table" then
				if not Sound.scare and not Sound.full then
					continue
				end

				names["Story_" .. tostring(k)] = true
			end
		end

		for _, v in ipairs({
			"Sting",
			"Scream",
			"Jumpscare",
			"Scare"
		}) do
			names["Story_" .. v] = true
		end

		t28.names = names

		return names
	end,
	check = function(p90)
		if p90:IsA("Sound") then
			if v33("muteScares") or v33("noScares") then
				if t28.list()[p90.Name] or p90:GetAttribute("FullVolume") == true then
					if not t28.muted[p90] then
						t28.muted[p90] = p90.Volume
					end

					p90.Volume = 0
				end

				return
			end
		end
	end
}

do
	t28.hook = function()
		if t28.hooked then
			return
		end

		t28.hooked = true
		v36(workspace.DescendantAdded, function(p91)
			if p91:IsA("Sound") then
				task.defer(t28.check, p91)
			end
		end)
		v36(SoundService.DescendantAdded, function(p92)
			if p92:IsA("Sound") then
				task.defer(t28.check, p92)
			end
		end)
	end
end

t28.sweep = function()
	local v349, v350, v351 = pairs(t28.muted)
	local v352 = geniter(v349, v350, v351)
	local v353

	while true do
		local v354 = table.pack(v352())

		if not v354[1] then
			return
		end

		v353 = v354[2]

		if v353.Parent then
			break
		end

		t28.muted[v353] = nil
	end

	local exitTo

	repeat
		if v33("muteScares") then
			if v353.Volume ~= 0 then
				v353.Volume = 0
			end
		elseif v33("noScares") and v353.Volume ~= 0 then
			v353.Volume = 0
		end

		exitTo = nil

		while true do
			local v356 = table.pack(v352())

			if not v356[1] then
				break
			end

			v353 = v356[2]

			if v353.Parent then
				exitTo = 1

				break
			end

			t28.muted[v353] = nil
		end
	until exitTo ~= 1
end
t28.unmute = function()
	for k, v in pairs(t28.muted) do
		if k.Parent then
			pcall(function()
				k.Volume = v
			end)
		end
	end

	table.clear(t28.muted)
end

local t29

t29 = {
	meshId = nil,
	set = {},
	hooked = false,
	mesh = function()
		if t29.meshId then
			return t29.meshId
		end

		local Characters = ReplicatedStorage:FindFirstChild("Characters")
		local TheSleepoverMonster = Characters and Characters:FindFirstChild("TheSleepoverMonster")

		if TheSleepoverMonster then
			for _, descendant in ipairs(TheSleepoverMonster:GetDescendants()) do
				if descendant:IsA("MeshPart") and descendant.MeshId ~= "" then
					t29.meshId = descendant.MeshId

					break
				end
			end
		end

		return t29.meshId
	end,
	NAMES = {
		TheSleepoverMonster = true,
		StorySmiley = true,
		StorySmileyBehind = true,
		StoryStairsPeek = true,
		StorySheetGhost = true,
		MouseJumpscare = true
	},
	top = function(p93)
		local Model = p93:FindFirstAncestorOfClass("Model")

		if not Model then
			return p93
		end

		while Model.Parent do
			if Model.Parent:IsA("Model") and Model.Parent ~= workspace then
				Model = Model.Parent

				continue
			end

			break
		end

		return Model
	end,
	consider = function(p94)
		if p94:IsA("MeshPart") then
			local v365 = t29.mesh()

			if v365 then
				if p94.MeshId == v365 then
					local v366 = t29.top(p94)

					if not LocalPlayer.Character or not v366:IsDescendantOf(LocalPlayer.Character) then
						t29.set[v366] = true
					end

					return
				end
			end
		end

		if t29.NAMES[p94.Name] and (p94:IsA("Model") or p94:IsA("BasePart")) then
			t29.set[p94] = true
		end
	end
}

do
	t29.hook = function()
		if t29.hooked then
			return
		end

		t29.hooked = true
		task.spawn(function()
			local n2 = 0

			for _, descendant in ipairs(workspace:GetDescendants()) do
				t29.consider(descendant)
				n2 += 1

				if n2 % 4000 == 0 then
					task.wait()
				end
			end
		end)
		v36(workspace.DescendantAdded, function(p95)
			if p95:IsA("MeshPart") then
				task.defer(function()
					if p95.Parent then
						t29.consider(p95)
					end
				end)
			elseif p95:IsA("Model") or p95:IsA("BasePart") then
				task.defer(function()
					if p95.Parent then
						t29.consider(p95)
					end
				end)

				return
			end
		end)
	end
end

t29.list = function()
	local t30 = {}

	for k in pairs(t29.set) do
		if k.Parent and k:IsDescendantOf(workspace) then
			table.insert(t30, k)
		else
			t29.set[k] = nil
		end
	end

	return t30
end

do
	local function visible(p96)
		local descendants = p96:IsA("BasePart") and { p96 } or p96:GetDescendants()

		for _, descendant in ipairs(descendants) do
			if descendant:IsA("BasePart") and descendant.Transparency < 1 and descendant.LocalTransparencyModifier < 1 then
				return true
			end
		end

		return false
	end

	t29.visible = visible
end

t29.nearest = function()
	local v376 = v54()

	if not v376 then
		return nil
	end

	local v377
	local huge = math.huge

	for _, v in ipairs(t29.list()) do
		local v381 = v90(v)

		if v381 and t29.visible(v) then
			local Magnitude = (v381 - v376.Position).Magnitude

			if Magnitude < huge then
				v377 = v
				huge = Magnitude
			end
		end
	end

	return v377, huge
end

local t31

t31 = {
	items = {},
	gui = nil,
	MAX_HL = 28,
	COLORS = {
		monster = Color3.fromRGB(255, 60, 60),
		npc = Color3.fromRGB(96, 165, 250),
		objective = Color3.fromRGB(250, 204, 21),
		item = Color3.fromRGB(80, 220, 120),
		player = Color3.fromRGB(196, 132, 252)
	},
	folder = function()
		if t31.gui and t31.gui.Parent then
			return t31.gui
		end

		local Folder = Instance.new("Folder")

		Folder.Name = "NeoxStoryEsp"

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
			Folder.Parent = hui
		end) or not Folder.Parent then
			Folder.Parent = LocalPlayer:WaitForChild("PlayerGui")
		end

		t31.gui = Folder

		return Folder
	end
}

do
	t31.npcName = function(p97)
		return (tostring(p97.Name):gsub("^Story", ""))
	end
end

t31.collect = function()
	local t32 = {}
	local t33 = {}

	local function v388(p98, p99, p100)
		if p98 and not t33[p98] then
			if p98:IsDescendantOf(workspace) then
				t33[p98] = true
				table.insert(t32, {
					inst = p98,
					kind = p99,
					name = p100
				})
			end
		end
	end

	if v33("espMonster") then
		for _, v in ipairs(t29.list()) do
			if t29.visible(v) then
				v388(v, "monster", "The Hob")
			end
		end
	end

	if v33("espNpc") then
		local StoryKitActors = workspace:FindFirstChild("StoryKitActors")
		local ipairs_ = ipairs
		local children = StoryKitActors and StoryKitActors:GetChildren() or {}

		for _, child in ipairs_(children) do
			if not t29.set[child] then
				v388(child, "npc", t31.npcName(child))
			end
		end
	end

	if v33("espObjective") then
		for _, v in ipairs(t14.list(false)) do
			v388(t14.target(v), "objective", t14.label(v))
		end

		for _, v in ipairs(t16.cached()) do
			v388(v.inst, "objective", "Objective")
		end
	end

	if v33("espItems") then
		local StoryFuses = workspace:FindFirstChild("StoryFuses")
		local ipairs_ = ipairs
		local children = StoryFuses and StoryFuses:GetChildren() or {}

		for _, child in ipairs_(children) do
			if child:GetAttribute("State") == "spot" then
				v388(child, "item", "Fuse")
			end
		end

		local BreakerBox = t9.story("BreakerBox")
		local PagesFolder = BreakerBox and BreakerBox.Config and BreakerBox.Config.PagesFolder and workspace:FindFirstChild(BreakerBox.Config.PagesFolder)
		local ipairs_2 = ipairs
		local children2 = PagesFolder and PagesFolder:GetChildren() or {}

		for _, v in ipairs_2(children2) do
			v388(v, "item", "Daniel's Page")
		end

		for _, v in ipairs(t14.list(true)) do
			if t14.kind(v) == "picture" then
				local v413 = tostring(v.ObjectText or "")

				v388(t14.target(v), "item", v413 ~= "" and v413 or "Picture")
			end
		end
	end

	if v33("espPlayers") then
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and player.Character then
				v388(player.Character, "player", player.DisplayName)
			end
		end
	end

	return t32
end
t31.make = function(p101)
	local v416 = t31.COLORS[p101.kind]
	local BillboardGui = Instance.new("BillboardGui")

	BillboardGui.Name = "NeoxEsp"
	BillboardGui.AlwaysOnTop = true
	BillboardGui.LightInfluence = 0
	BillboardGui.MaxDistance = 2000
	BillboardGui.Size = UDim2.fromOffset(220, 26)
	BillboardGui.StudsOffset = Vector3.new(0, p101.kind == "objective" and 1.5 or 3, 0)

	local TextLabel = Instance.new("TextLabel")

	TextLabel.BackgroundTransparency = 1
	TextLabel.Size = UDim2.fromScale(1, 1)
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.TextSize = v48(t3.espSize, 13)
	TextLabel.TextStrokeTransparency = 0.35
	TextLabel.TextColor3 = v416
	TextLabel.Parent = BillboardGui

	local inst = p101.inst
	local v420 = not inst:IsA("Attachment")

	if inst:IsA("Model") then
		inst = inst.PrimaryPart or inst:FindFirstChild("HumanoidRootPart") or inst:FindFirstChild("Head") or inst:FindFirstChildWhichIsA("BasePart", true)
	end

	BillboardGui.Adornee = inst
	BillboardGui.Parent = t31.folder()

	local Highlight = Instance.new("Highlight")

	Highlight.Name = "NeoxEspHl"
	Highlight.FillColor = v416
	Highlight.OutlineColor = v416
	Highlight.FillTransparency = 0.7
	Highlight.OutlineTransparency = 0.1
	Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	Highlight.Enabled = false
	Highlight.Adornee = v420 and p101.inst or nil
	Highlight.Parent = t31.folder()

	return {
		bb = BillboardGui,
		tl = TextLabel,
		hl = Highlight,
		kind = p101.kind,
		canHl = v420
	}
end

do
	t31.drop = function(p102)
		local v422 = t31.items[p102]

		if v422 then
			pcall(function()
				v422.bb:Destroy()
				v422.hl:Destroy()
			end)
			t31.items[p102] = nil
		end
	end
end

t31.clear = function()
	for k in pairs(t31.items) do
		t31.drop(k)
	end

	if t31.gui then
		pcall(function()
			t31.gui:Destroy()
		end)
		t31.gui = nil
	end
end
t31.any = function()
	local v424 = v33("espMonster")

	return v424 or v33("espNpc") or v33("espObjective") or v33("espItems") or v33("espPlayers")
end

do
	t31.step = function()
		if not t31.any() then
			if next(t31.items) then
				t31.clear()
			end

			return
		end

		local v425 = t31.collect()
		local t34 = {}
		local v427 = v54()
		local n3 = 0
		local t35 = {
			monster = 1,
			player = 2,
			npc = 3,
			item = 4,
			objective = 5
		}

		table.sort(v425, function(p103, p104)
			return (t35[p103.kind] or 9) < (t35[p104.kind] or 9)
		end)

		for _, v in ipairs(v425) do
			t34[v.inst] = true

			local v432 = t31.items[v.inst]

			if v432 and (v432.kind ~= v.kind or not v432.bb.Parent) then
				t31.drop(v.inst)
				v432 = nil
			end

			if not v432 then
				v432 = t31.make(v)
				t31.items[v.inst] = v432
			end

			local v433 = v90(v.inst)
			local text = v.name .. (v33("espDistance") and v427 and v433 and "  " .. math.floor((v433 - v427.Position).Magnitude + 0.5) .. "m" or "")

			if v432.tl.Text ~= text then
				v432.tl.Text = text
			end

			local v435 = v48(t3.espSize, 13)

			if v432.tl.TextSize ~= v435 then
				v432.tl.TextSize = v435
			end

			local enabled = false

			if v432.canHl then
				n3 += 1
				enabled = n3 <= t31.MAX_HL
			end

			if v432.hl.Enabled ~= enabled then
				v432.hl.Enabled = enabled
			end
		end

		for k in pairs(t31.items) do
			if not t34[k] then
				t31.drop(k)
			end
		end
	end
end

local t36 = {
	hooked = false,
	noclipped = {},
	jumpSaved = nil,
	safe = nil,
	safeAt = 0,
	shift = function()
		if UserInputService:GetFocusedTextBox() then
			return false
		end

		return UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
	end
}

t36.stepped = function()
	local v439 = v57()
	local v440 = v56()

	if v439 and v440 then
		if v439.Health > 0 then
			if v33("speedOn") then
				local WalkSpeed = v48(t3.speed, 22)

				if t10.locked() then
					WalkSpeed = v439.WalkSpeed
				end

				if v439.WalkSpeed ~= WalkSpeed then
					v439.WalkSpeed = WalkSpeed
				end
			elseif v33("infStamina") then
				local Sprint = t9.kit("Sprint")

				if (t36.shift() or Sprint and v83(Sprint.isRunning) == true) and not t10.locked() and v439.MoveDirection.Magnitude > 0.05 and v439.WalkSpeed < 17 then
					v439.WalkSpeed = 17
				end
			end

			if v33("noclip") then
				for _, descendant in ipairs(v440:GetDescendants()) do
					if descendant:IsA("BasePart") and descendant.CanCollide then
						t36.noclipped[descendant] = true
						descendant.CanCollide = false
					end
				end
			end

			if v33("jumpOn") and not t10.locked() then
				if not t36.jumpSaved then
					t36.jumpSaved = {
						h = v439,
						power = v439.JumpPower,
						height = v439.JumpHeight
					}
				end

				if not v439.UseJumpPower then
					if v439.JumpHeight < 6 then
						v439.JumpHeight = 7.2
					end
				elseif v439.JumpPower < 40 then
					v439.JumpPower = 50
				end
			end

			if v33("antiVoid") then
				local v445 = v54()

				if v445 then
					if not (v445.Position.Y < workspace.FallenPartsDestroyHeight + 60) and not (v445.Position.Y < -400) then
						if v439.FloorMaterial ~= Enum.Material.Air and os.clock() - t36.safeAt > 0.5 then
							t36.safeAt = os.clock()
							t36.safe = v445.CFrame
						end
					elseif t36.safe then
						pcall(function()
							v440:PivotTo(t36.safe)
							v445.AssemblyLinearVelocity = Vector3.zero
						end)
					end
				end
			end

			return
		end
	end
end

do
	t36.unjump = function()
		local jumpSaved = t36.jumpSaved

		t36.jumpSaved = nil

		if jumpSaved and jumpSaved.h then
			if jumpSaved.h.Parent then
				pcall(function()
					jumpSaved.h.JumpPower = jumpSaved.power
					jumpSaved.h.JumpHeight = jumpSaved.height
				end)
			end
		end
	end
end

t36.unclip = function()
	local v447, v448, v449 = pairs(t36.noclipped)
	local v450 = geniter(v447, v448, v449)
	local v451

	repeat
		local v452 = table.pack(v450())

		if not v452[1] then
			table.clear(t36.noclipped)

			return
		end

		v451 = v452[2]
	until v451.Parent

	local exitTo

	repeat
		pcall(function()
			v451.CanCollide = true
		end)
		exitTo = nil

		while true do
			local v454 = table.pack(v450())

			if not v454[1] then
				break
			end

			v451 = v454[2]

			if v451.Parent then
				exitTo = 1

				break
			end
		end
	until exitTo ~= 1

	table.clear(t36.noclipped)
end
t36.hook = function()
	if t36.hooked then
		return
	end

	t36.hooked = true
	v36(RunService.Stepped, t36.stepped)
	v36(UserInputService.JumpRequest, function()
		if not v33("jumpOn") or t10.locked() or UserInputService:GetFocusedTextBox() then
			return
		end

		local v455 = v57()

		if not v455 or not (v455.Health > 0) or v455.Sit or v455.FloorMaterial == Enum.Material.Air then
			return
		end

		if not v42("jumpGap", 0.35) then
			task.defer(function()
				pcall(function()
					if not v455:GetStateEnabled(Enum.HumanoidStateType.Jumping) then
						return
					end

					v455:ChangeState(Enum.HumanoidStateType.Jumping)
				end)
			end)

			return
		end
	end)
end

local t37

t37 = {
	third = false,
	saved = nil,
	step = function()
		local FirstPerson = t9.kit("FirstPerson")

		if not FirstPerson or not workspace.CurrentCamera then
			return
		end

		if v33("thirdPerson") then
			if t10.locked() then
				if t37.third then
					t37.third = false
					v83(FirstPerson.resume)
				end

				return
			end

			if not t37.saved then
				t37.saved = {
					min = LocalPlayer.CameraMinZoomDistance,
					max = LocalPlayer.CameraMaxZoomDistance,
					mode = LocalPlayer.CameraMode
				}
			end

			if not t37.third or v83(FirstPerson.isPaused) ~= true then
				t37.third = true
				v83(FirstPerson.pause)
			end

			local v458 = v57()

			if workspace.CurrentCamera.CameraType ~= Enum.CameraType.Custom then
				workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
			end

			if v458 and workspace.CurrentCamera.CameraSubject ~= v458 then
				workspace.CurrentCamera.CameraSubject = v458
			end

			LocalPlayer.CameraMode = Enum.CameraMode.Classic

			local v459 = v48(t3.zoom, 12)

			LocalPlayer.CameraMaxZoomDistance = math.max(v459, 1)
			LocalPlayer.CameraMinZoomDistance = math.max(v459 * 0.4, 0.5)

			if v458 then
				v458.AutoRotate = true
			end
		elseif t37.third then
			t37.third = false

			if t37.saved then
				LocalPlayer.CameraMaxZoomDistance = t37.saved.max
				LocalPlayer.CameraMinZoomDistance = t37.saved.min
				LocalPlayer.CameraMode = t37.saved.mode
				t37.saved = nil
			end

			v83(FirstPerson.resume)
		end
	end
}
t37.fov = function()
	local FirstPerson = t9.kit("FirstPerson")

	if FirstPerson then
		v83(FirstPerson.setFovOffset, "NEOX", v33("fovOn") and v48(t3.fov, 15) or nil)
	end
end

do
	t37.freeMouse = function(p105)
		local FirstPerson = t9.kit("FirstPerson")

		if FirstPerson then
			v83(FirstPerson.setMouseFree, p105 and true or false, "NEOX")
		end
	end
end

local t38

t38 = {
	saved = nil,
	bound = false,
	beat = false,
	PROPS = {
		"Brightness",
		"ClockTime",
		"FogEnd",
		"FogStart",
		"GlobalShadows",
		"Ambient",
		"OutdoorAmbient",
		"ExposureCompensation"
	},
	frame = function()
		if not t2.alive then
			return
		end

		if v33("fullBright") then
			Lighting.Brightness = 2
			Lighting.ClockTime = 13
			Lighting.GlobalShadows = false
			Lighting.Ambient = Color3.fromRGB(170, 170, 170)
			Lighting.OutdoorAmbient = Color3.fromRGB(170, 170, 170)
			Lighting.ExposureCompensation = 0.2

			for _, child in ipairs(Lighting:GetChildren()) do
				if child:IsA("ColorCorrectionEffect") and child.Enabled and child.Brightness < 0 then
					child.Brightness = 0
				end
			end
		end

		if v33("fullBright") or v33("noFog") then
			Lighting.FogEnd = 1000000
			Lighting.FogStart = 1000000

			for _, child in ipairs(Lighting:GetChildren()) do
				if child:IsA("Atmosphere") and child.Density ~= 0 then
					child.Density = 0
				end
			end
		end
	end,
	sync = function()
		local v467 = v33("fullBright") or v33("noFog")

		if v467 and not t38.bound then
			t38.bound = true
			t38.saved = {}

			for _, prop in ipairs(t38.PROPS) do
				t38.saved[prop] = Lighting[prop]
			end

			t38.atmo = {}

			for _, child in ipairs(Lighting:GetChildren()) do
				if child:IsA("Atmosphere") then
					t38.atmo[child] = child.Density
				end
			end

			pcall(function()
				RunService:BindToRenderStep("NEOX_HS_Light", Enum.RenderPriority.Last.Value + 2, t38.frame)
			end)

			if not t38.beat then
				t38.beat = true
				v36(RunService.Heartbeat, function()
					if t38.bound then
						t38.frame()
					end
				end)
			end
		elseif not v467 then
			if t38.bound then
				t38.bound = false
				pcall(function()
					RunService:UnbindFromRenderStep("NEOX_HS_Light")
				end)

				local pairs_ = pairs
				local saved = t38.saved or {}

				for k, v in pairs_(saved) do
					pcall(function()
						Lighting[k] = v
					end)
				end

				local pairs_2 = pairs
				local atmo = t38.atmo or {}

				for k, v in pairs_2(atmo) do
					if k.Parent then
						k.Density = v
					end
				end

				t38.saved = nil
				t38.atmo = nil
			end
		end
	end
}
t38.lamp = function()
	local v480 = v54()
	local NeoxLamp = v480 and v480:FindFirstChild("NeoxLamp")

	if not v33("lightOn") then
		if NeoxLamp then
			NeoxLamp:Destroy()
		end

		return
	end

	if not v480 then
		return
	end

	if not NeoxLamp then
		NeoxLamp = Instance.new("PointLight")
		NeoxLamp.Name = "NeoxLamp"
		NeoxLamp.Shadows = false
		NeoxLamp.Color = Color3.fromRGB(255, 244, 220)
		NeoxLamp.Parent = v480
	end

	NeoxLamp.Brightness = 1.6
	NeoxLamp.Range = v48(t3.lightRange, 40)
end
t38.flashlight = function()
	if not v33("keepFlashlight") then
		return
	end

	local Flashlight = t9.kit("Flashlight")

	if Flashlight then
		if v83(Flashlight.isEnabled) == true and not (v83(Flashlight.isOn) == true or v42("flashOn", 1.5)) then
			v83(Flashlight.set, true)
		end
	end
end

local t39 = {
	perHour = function(p106)
		return p106 / math.max((os.clock() - t2.startClock) / 3600, 0.00027777777777777778)
	end,
	session = function()
		local stats = t2.stats
		local v485, v486 = t10.progress()

		return table.concat({
			"Time Played: " .. v49(os.clock() - t2.startClock),
			"Story Progress: " .. v485 .. " / " .. v486 .. " parts",
			"Parts Finished This Session: " .. stats.steps,
			"Things Used: " .. stats.prompts,
			"Tasks Finished For You: " .. stats.forced,
			"Scenes Skipped: " .. stats.skipped,
			"Tea Parties Solved: " .. stats.teas,
			"Fuses Put In: " .. stats.fuses,
			"Notes Closed: " .. stats.notes,
			"Teleports: " .. stats.teleports,
			"Stories Finished: " .. stats.stories
		}, "\n")
	end,
	server = function()
		local n4 = 0

		pcall(function()
			n4 = math.floor(LocalPlayer:GetNetworkPing() * 1000)
		end)

		local v489 = "Players: " .. #Players:GetPlayers() .. " / " .. Players.MaxPlayers
		local v490 = "Ping: " .. n4 .. " ms"
		local v491 = "Server Age: " .. v49(workspace.DistributedGameTime)
		local v492 = string.sub(game.JobId, 1, 18)
		local v493 = #game.JobId > 18 and "..." or ""
		local t40 = {
			v489,
			v490,
			v491,
			"Job Id: " .. v492 .. v493
		}

		return table.concat(t40, "\n")
	end
}

t7 = {
	request = function()
		return type(request) == "function" and request or type(http_request) == "function" and http_request or type(syn) == "table" and syn.request or nil
	end
}
t7.send = function(p107, p108, p109)
	local v494 = tostring(t3.webhook or "")

	if not v494:match("^https://") then
		return false, "Paste your Discord webhook link first."
	end

	local v495 = t7.request()

	if not v495 then
		return false, "Your executor can't send webhooks."
	end

	local ok, result = pcall(v495, {
		Url = v494,
		Method = "POST",
		Headers = {
			["Content-Type"] = "application/json"
		},
		Body = HttpService:JSONEncode({
			embeds = { {
				title = p107,
				description = p108,
				color = p109 or 9133302,
				footer = {
					text = "NEOX HUB | Horror Stories [The Hob]"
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
t7.progressText = function()
	local v498 = t10.current()
	local v499 = tostring(LocalPlayer.DisplayName)
	local v500 = v498 and t10.title(v498.id) or "Not in the story"

	return "**Player:** " .. v499 .. "\n**Now:** " .. v500 .. "\n" .. t39.session():gsub("([^\n]+): ", "**%1:** ")
end

local t41

t41 = {
	lastReport = os.clock(),
	hob = function()
		if not v33("hobAlert") then
			return
		end

		local v502, v503 = t29.nearest()

		if v502 and v503 <= v48(t3.hobAlertDist, 40) and not v42("hobAlert", 6) then
			v41("The Hob", "It is " .. math.floor(v503 + 0.5) .. " studs away from you!", "Warning")
		end
	end,
	instant = function()
		if v33("instantPrompts") then
			for k in pairs(t14.all) do
				if k.Parent then
					t14.instantApply(k)
				end
			end
		elseif next(t14.instant) then
			t14.instantRestore()
		end
	end,
	step = function()
		if v33("hookReport") then
			local v505 = os.clock() - t41.lastReport

			if v48(t3.hookEvery, 30) * 60 <= v505 then
				t41.lastReport = os.clock()
				task.spawn(t7.send, "Progress Report", t7.progressText(), 3900150)
			end
		end

		if v47("StoryStep") == "end" and not t2.finishNoted then
			t10.onFinish()
		end

		t28.sweep()
		t38.lamp()
		t38.flashlight()
		t19.watch()
		t18.watch()
		t41.hob()
		t41.instant()
	end
}

local t42

t42 = {
	saved = nil,
	apply = function(p110)
		if not p110 or t42.saved then
			if not p110 and t42.saved then
				local saved = t42.saved

				t42.saved = nil
				Lighting.GlobalShadows = saved.shadows
				pcall(function()
					if saved.quality then
						settings().Rendering.QualityLevel = saved.quality
					end
				end)
			end
		else
			t42.saved = {
				shadows = Lighting.GlobalShadows
			}
			pcall(function()
				t42.saved.quality = settings().Rendering.QualityLevel
				settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			end)
			Lighting.GlobalShadows = false
		end
	end
}

local t43 = {
	"ParticleEmitter",
	"Beam",
	"Trail",
	"Light",
	"Fire",
	"Smoke",
	"Sparkles",
	"Highlight",
	"BillboardGui",
	"SurfaceGui",
	"ProximityPrompt"
}
local t44

t44 = {
	groups = {},
	saved = {},
	refs = {},
	kind = function(p111)
		if p111:IsA("BasePart") then
			return "part"
		end

		if p111:IsA("Decal") then
			return "decal"
		end

		for _, v in ipairs(t43) do
			if p111:IsA(v) then
				return "fx"
			end
		end

		return nil
	end,
	apply = function(p112, p113)
		pcall(function()
			if p113 == "part" then
				if p112.LocalTransparencyModifier ~= 1 then
					p112.LocalTransparencyModifier = 1
				end
			elseif p113 == "decal" then
				if p112.Transparency ~= 1 then
					p112.Transparency = 1
				end
			elseif p112.Enabled then
				p112.Enabled = false
			end
		end)
	end,
	group = function(p114)
		local v512 = t44.groups[p114]

		if not v512 then
			v512 = {
				mine = {},
				conns = {},
				roots = {},
				on = false
			}
			t44.groups[p114] = v512
		end

		return v512
	end
}

do
	t44.one = function(p115, p116)
		if p115.mine[p116] then
			return
		end

		local v513 = t44.kind(p116)

		if not v513 then
			return
		end

		p115.mine[p116] = true

		local v514 = t44.refs[p116] or 0

		if v514 == 0 then
			local ok, result = pcall(function()
				if v513 == "part" then
					return p116.LocalTransparencyModifier
				end

				if v513 == "decal" then
					return p116.Transparency
				end

				return p116.Enabled
			end)

			t44.saved[p116] = {
				kind = v513,
				value = ok and result or nil
			}
		end

		t44.refs[p116] = v514 + 1
		t44.apply(p116, v513)
	end
end

do
	t44.root = function(p117, p118)
		if not p117.on or p117.roots[p118] then
			return
		end

		p117.roots[p118] = true
		t44.one(p117, p118)

		local n5 = 0

		for _, descendant in ipairs(p118:GetDescendants()) do
			if not p117.on then
				return
			end

			t44.one(p117, descendant)
			n5 += 1

			if n5 % 600 == 0 then
				task.wait()
			end
		end

		table.insert(p117.conns, p118.DescendantAdded:Connect(function(descendant)
			if p117.on and p117.roots[p118] then
				task.defer(t44.one, p117, descendant)
			end
		end))
	end
end

t44.folder = function(p119, p120, p121)
	if not p120 then
		return
	end

	for _, child in ipairs(p120:GetChildren()) do
		if p121(child) then
			task.spawn(t44.root, p119, child)
		end
	end

	table.insert(p119.conns, p120.ChildAdded:Connect(function(child)
		task.wait(0.1)

		if p119.on and p121(child) then
			t44.root(p119, child)
		end
	end))
end
t44.restore = function(p122)
	p122.on = false

	for _, conn in ipairs(p122.conns) do
		pcall(function()
			conn:Disconnect()
		end)
	end

	table.clear(p122.conns)

	for k in pairs(p122.mine) do
		local v525 = (t44.refs[k] or 1) - 1

		if v525 <= 0 then
			t44.refs[k] = nil

			local v526 = t44.saved[k]

			t44.saved[k] = nil

			if v526 and v526.value ~= nil then
				pcall(function()
					if v526.kind == "part" then
						k.LocalTransparencyModifier = v526.value
					elseif v526.kind == "decal" then
						k.Transparency = v526.value
					else
						k.Enabled = v526.value
					end
				end)
			end
		else
			t44.refs[k] = v525
		end
	end

	table.clear(p122.mine)
	table.clear(p122.roots)
end
t44.sweep = function()
	local n6 = 0

	for k, v in pairs(t44.saved) do
		if k.Parent == nil then
			t44.saved[k] = nil
			t44.refs[k] = nil

			for _, group in pairs(t44.groups) do
				group.mine[k] = nil
			end
		else
			t44.apply(k, v.kind)
		end

		n6 += 1

		if n6 % 1500 == 0 then
			task.wait()
		end
	end
end
t44.players = function(p123)
	local players = t44.group("players")

	if not p123 then
		t44.restore(players)

		return
	end

	if players.on then
		return
	end

	players.on = true

	local function v533(player)
		if player == LocalPlayer then
			return
		end

		if player.Character then
			task.spawn(t44.root, players, player.Character)
		end

		table.insert(players.conns, player.CharacterAdded:Connect(function(character)
			if players.on then
				task.spawn(t44.root, players, character)
			end
		end))
	end

	for _, player in ipairs(Players:GetPlayers()) do
		v533(player)
	end

	table.insert(players.conns, Players.PlayerAdded:Connect(v533))
end
t44.named = function(p124, p125, p126)
	local v536 = t44.group(p124)

	if not p126 then
		t44.restore(v536)

		return
	end

	if v536.on then
		return
	end

	v536.on = true

	for _, v in ipairs(p125) do
		local workspace_ = workspace

		for match in string.gmatch(v, "[^%.]+") do
			workspace_ = workspace_ and workspace_:FindFirstChild(match)
		end

		if workspace_ then
			task.spawn(t44.root, v536, workspace_)
		end
	end
end

do
	t44.active = function()
		for _, group in pairs(t44.groups) do
			if group.on then
				return true
			end
		end

		return false
	end
end

t44.clear = function()
	for _, group in pairs(t44.groups) do
		t44.restore(group)
	end
end

local function v545(p127)
	if p127 then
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
local function v549(p128)
	local v550 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p128)
	local ok, result = pcall(function()
		return game:HttpGet(v550)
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
local function v555(p129)
	pcall(function()
		TeleportService:TeleportToPlaceInstance(game.PlaceId, p129, LocalPlayer)
	end)
end
local function v556(p130)
	local t45 = {}
	local v558 = v549
	local v559 = p130 and "Asc" or "Desc"

	for _, v in ipairs(v558(v559)) do
		if v.id ~= game.JobId then
			if (v.playing or 0) < (v.maxPlayers or 0) then
				if p130 then
					if not ((v.playing or 0) > 0) then
						continue
					end
				end

				table.insert(t45, v)
			end
		end
	end

	if #t45 == 0 then
		return false
	end

	v555(p130 and t45[1].id or t45[math.random(1, #t45)].id)

	return true
end
local function v562()
	if #Players:GetPlayers() <= 1 then
		pcall(function()
			TeleportService:Teleport(game.PlaceId, LocalPlayer)
		end)
	else
		v555(game.JobId)
	end
end
local function v563(p131)
	if type(setfpscap) ~= "function" then
		return false
	end

	pcall(setfpscap, p131)

	return true
end
local function v564(p132, p133)
	pcall(function()
		p132:Set(p133)
	end)
	pcall(function()
		local value = rawget(p132, "_frame")
		local Content = value and value:FindFirstChild("Content", true)

		if Content and Content:IsA("TextLabel") and Content.Text ~= p133 then
			Content.Text = p133
		end
	end)
end
local function v567(p134, p135, p136)
	local v568 = p136 or 0.5

	for _, v in ipairs(p135) do
		v.value = nil
		v.busy = false
		v.startedAt = 0
	end

	local function v571()
		local t46 = {}

		for _, v in ipairs(p135) do
			local value = v.value

			if v.busy and os.clock() - v.startedAt > 4 then
				value = "Not responding"
			end

			if value ~= false then
				local insert = table.insert
				local v577 = t46
				local v578 = v.label and v.label .. ": "

				insert(v577, (v578 or "") .. tostring(value or "Checking..."))
			end
		end

		return table.concat(t46, "\n")
	end
	local function v579(p137)
		if p137.busy then
			if os.clock() - p137.startedAt < 4 then
				return
			end
		end

		local now = os.clock()

		p137.busy = true
		p137.startedAt = now
		task.spawn(function()
			local ok, result = pcall(p137.fn)

			if ok and result == false then
				p137.value = false
				p137.busy = false

				return
			end

			if ok then
				local value = result ~= nil and tostring(result)

				p137.value = value or "None"
			else
				p137.value = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
			end

			p137.busy = false
		end)
	end

	if type(p134) ~= "table" then
		return
	end

	local u584

	local function v585()
		local ok, result = pcall(function()
			local value = rawget(p134, "_frame")

			if typeof(value) ~= "Instance" then
				return true
			end

			local Parent = value

			while true do
				if not Parent or not Parent:IsA("GuiObject") then
					return true
				end

				if Parent.Visible then
					Parent = Parent.Parent

					continue
				end

				break
			end

			return false
		end)
		local v590 = not ok or result ~= false

		return v590
	end
	local function v591()
		if not t2.alive or not v585() then
			return
		end

		for _, v in ipairs(p135) do
			v579(v)
		end

		local v594 = v571()

		if v594 ~= u584 then
			u584 = v594
			v564(p134, v594)
		end
	end

	v564(p134, v571())

	local n7 = 0
	local connection

	connection = RunService.Heartbeat:Connect(function()
		if not t2.alive then
			connection:Disconnect()

			return
		end

		if v568 <= os.clock() - n7 then
			n7 = os.clock()
			v591()
		end
	end)
	table.insert(t4, connection)
	task.spawn(function()
		while t2.alive do
			task.wait(v568 * 2)

			if v568 * 2 <= os.clock() - n7 then
				n7 = os.clock()
				v591()
			end
		end
	end)
end
local function v597(p138, p139, p140)
	v567(p138, { {
		fn = p139
	} }, p140)
end
local function v598(p141)
	local function v599(p142)
		if type(p142) == "table" then
			p142 = p142[1]
		end

		t3[p141] = p142
	end

	return v599
end

local t47 = {}

local function v601(p143, p144, p145, p146)
	local v602 = p143:Toggle({
		Title = p144,
		Value = false,
		Flag = p145,
		Callback = function(p147)
			pcall(p146, p147)
		end
	})

	if v602 and p144:sub(1, 5) == "Auto " then
		table.insert(t47, v602)
	end

	return v602
end
local function v603(p148, p149, p150, p151, p152, p153)
	local function v604(p154)
		if p153 then
			pcall(p153, p154)
		end

		if p154 then
			v38(p150, p151, p152)
		else
			v40(p150)
		end
	end

	return v601(p148, p149, p150, v604)
end
local function v605(p155, p156, p157, p158, p159, p160, p161, p162)
	local v606 = p155
	local Slider = p155.Slider
	local t48 = {
		Title = p156,
		Step = p161 or 1,
		Value = {
			Min = p158,
			Max = p159,
			Default = p160
		},
		Flag = p157,
		Callback = function(p163)
			pcall(p162, p163)
		end
	}

	return Slider(v606, t48)
end
local function v609(p164, p165, p166)
	local _

	return p164:Button({
		Title = p165,
		Callback = function()
			task.spawn(pcall, p166)
		end
	})
end
local function v613(p167, p168, p169)
	return p167:Paragraph({
		Title = p168,
		Content = p169
	})
end

local t49 = {}
local t50

t50 = {
	since = nil,
	step = function()
		local n8 = 0

		pcall(function()
			n8 = LocalPlayer:GetNetworkPing() * 1000
		end)

		if v48(t3.hopPing, 400) < n8 then
			t50.since = t50.since or os.clock()

			if os.clock() - t50.since > 20 and not v42("pingHop", 60) then
				v41("Server", "Ping is too high, finding a better server...", "Warning")

				if not v556(false) then
					v41("Server", "No other server found.", "Warning")
				end
			end
		else
			t50.since = nil
		end
	end
}

local v617, v618, v619

do
	local t51

	t51 = {
		gui = nil,
		body = nil,
		remove = function()
			if t51.gui then
				t51.gui:Destroy()
				t51.gui = nil
				t51.body = nil
			end
		end,
		build = function()
			if t51.gui then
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
			local u630 = false
			local u631
			local u632

			Frame.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					local Position = Frame.Position
					local Position2 = input.Position

					u630 = true
					u631 = Position
					u632 = Position2
				end
			end)
			Frame.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					u630 = false
				end
			end)
			table.insert(t4, UserInputService2.InputChanged:Connect(function(input)
				if u630 then
					if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
						local v635 = input.Position - u632

						Frame.Position = UDim2.new(u631.X.Scale, u631.X.Offset + v635.X, u631.Y.Scale, u631.Y.Offset + v635.Y)
					end
				end
			end))
			t51.gui = ScreenGui
			t51.body = TextLabel2
		end,
		step = function()
			if not t51.body then
				return
			end

			local v636 = t10.current()
			local v637, v638 = t10.progress()
			local v639, v640 = t29.nearest()
			local body = t51.body
			local v643 = "Part: " .. (v636 and t10.title(v636.id) or "Not started")
			local v644 = "Objective: " .. (t10.objective() or "None")
			local v645 = "Progress: " .. v637 .. " / " .. v638
			local monster = v639 and math.floor(v640 + 0.5) .. " studs away" or "Not around"
			local v647 = "Now: " .. t21.note
			local t52 = {
				v643,
				v644,
				v645,
				"Monster: " .. monster,
				v647
			}

			body.Text = table.concat(t52, "\n")
		end,
		sync = function(p170)
			if p170 then
				t51.build()
				v38("Overlay", 0.5, t51.step)
			else
				v40("Overlay")
				t51.remove()
			end
		end
	}
	t10.partsText = function()
		local v648 = t10.index()

		v648 = v648 or 0

		local t53 = {}
		local chapter

		for _, v in ipairs(t10.points()) do
			if v.chapter then
				chapter = v.chapter
			elseif v.id then
				local v653 = t10.indexOf(v.id) or 0
				local v654 = v653 < v648 and "Done  " or v653 == v648 and ">>  " or ""

				if v648 - 1 <= v653 and v653 <= v648 + 4 then
					if chapter then
						table.insert(t53, chapter:upper())
						chapter = nil
					end

					table.insert(t53, v654 .. (v.title or v.id))
				end
			end
		end

		return #t53 > 0 and table.concat(t53, "\n") or "Waiting for the story to start"
	end

	local t54

	t54 = {
		hidden = {},
		step = function()
			if v33("hideMonster") then
				for _, v in ipairs(t29.list()) do
					local ipairs_ = ipairs
					local descendants = v:IsA("BasePart") and { v } or v:GetDescendants()

					for _, descendant in ipairs_(descendants) do
						if descendant:IsA("BasePart") and descendant.LocalTransparencyModifier ~= 1 then
							if t54.hidden[descendant] == nil then
								t54.hidden[descendant] = descendant.LocalTransparencyModifier
							end

							descendant.LocalTransparencyModifier = 1
						end
					end
				end
			elseif next(t54.hidden) then
				t54.restore()
			end
		end
	}
	t54.restore = function()
		for k, v in pairs(t54.hidden) do
			if k.Parent then
				pcall(function()
					k.LocalTransparencyModifier = v
				end)
			end
		end

		table.clear(t54.hidden)
	end

	local t55 = {
		list = function()
			local t56 = {}
			local Map = workspace:FindFirstChild("Map")
			local children = Map and Map:GetChildren() or {}

			for _, child in ipairs(children) do
				table.insert(t56, child.Name)
			end

			table.sort(t56)

			return t56
		end,
		pretty = function(p171)
			return (tostring(p171):gsub("(%l)(%u)", "%1 %2"))
		end,
		spot = function(p172)
			local v670 = v87(p172)

			if not v670 then
				return nil
			end

			for _, descendant in ipairs(v670:GetDescendants()) do
				if not descendant:IsA("BasePart") then
					continue
				end

				if descendant.Name:match("^Spot_") then
					return descendant
				end
			end

			for _, descendant in ipairs(v670:GetDescendants()) do
				if descendant:IsA("BasePart") and descendant.CanCollide and descendant.Size.Y < 3 and descendant.Size.X > 6 and descendant.Size.Z > 6 then
					return descendant.Position + Vector3.new(0, descendant.Size.Y / 2, 0)
				end
			end

			return nil
		end
	}

	local function v675()
		local t57 = {}

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer then
				table.insert(t57, player.DisplayName .. " (@" .. player.Name .. ")")
			end
		end

		table.sort(t57)

		return #t57 > 0 and t57 or { "No other players" }
	end
	local function v679(p173)
		for _, player in ipairs(Players:GetPlayers()) do
			if p173 == player.DisplayName .. " (@" .. player.Name .. ")" then
				return player
			end
		end

		return nil
	end
	local function v682()
		if not t2.alive then
			return
		end

		t2.alive = false
		table.clear(t5)
		pcall(t51.remove)
		pcall(t31.clear)
		pcall(t54.restore)
		pcall(t28.unmute)
		pcall(t27.restore)
		pcall(t36.unclip)
		pcall(t36.unjump)
		pcall(t14.instantRestore)
		pcall(function()
			t3.thirdPerson = false
			t37.step()
			t3.fovOn = false
			t37.fov()
			t37.freeMouse(false)
		end)
		pcall(function()
			t3.fullBright = false
			t3.noFog = false
			t38.sync()
			t3.lightOn = false
			t38.lamp()
		end)
		pcall(v545, false)
		pcall(t42.apply, false)
		pcall(t44.clear)

		if t2.fpsSet then
			v563(0)
		end

		local function v683()
			RunService:Set3dRenderingEnabled(true)
		end

		pcall(v683)

		for _, v in ipairs(t4) do
			pcall(function()
				v:Disconnect()
			end)
		end

		table.clear(t4)
		v21.NEOX_HS_Unload = nil
	end

	v617 = v30:CreateWindow({
		Title = "NEOX HUB",
		Subtitle = "Horror Stories [The Hob]",
		Keybind = "RightControl",
		Size = UDim2.fromOffset(720, 480),
		ResetOnUnload = true,
		ErrorNotifications = false,
		Loading = {
			Title = "NEOX HUB",
			Text = "Loading Horror Stories [The Hob]"
		},
		ConfigurationSaving = {
			Enabled = true,
			FolderName = "NEOX HUB",
			FileName = "HorrorStoriesTheHob",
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
					Link = "https://neoxsoftworks.eu/discord"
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
				DiscordLink = "https://neoxsoftworks.eu/discord"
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
	v21.NEOX_HS_Unload = function()
		v682()
		pcall(function()
			v30:Destroy()
		end)
	end
	pcall(function()
		v30:OnUnload(v682)
	end)
	pcall(function()
		v617:HeaderButton({
			Icon = "discord",
			Tooltip = "Copy Discord invite",
			Callback = function()
				v30:Copy("https://neoxsoftworks.eu/discord")
			end
		})
	end)
	v618 = function(p174, p175)
		local ok, result = pcall(p175)

		if not ok then
			v41("NEOX HUB", p174 .. " failed to load: " .. tostring(result), "Error")
		end
	end

	local function v688(p176, p177)
		local ok, result = pcall(p177)

		if not ok then
			v41("NEOX HUB", p176 .. " section failed: " .. tostring(result), "Error")
			warn("[NEOX HUB] " .. p176 .. " section failed: " .. tostring(result))
		end
	end

	v619 = function(p178)
		if type(p178) == "table" then
			return p178[1]
		end

		return p178
	end

	local function v691()
		local v692 = t10.current()

		if v692 and v692.type == "gather" then
			local v693 = t21.gatherSpot(v692)

			if v693 then
				return v693, "the meeting spot"
			end
		end

		if v692 and v692.id == "fuses" then
			if t18.holding() then
				local v694 = t18.slot()

				if v694 then
					return v694, "the fuse box"
				end
			end

			local v695 = t18.free()[1]

			if v695 then
				return v695.inst, v695.inst.Name
			end
		end

		local nearest = t14.nearest
		local v697 = true
		local v698 = v692
		local v699 = nearest(v697, v698 and t21.promptFilter(v692) or function(p179)
			return t14.kind(p179) == "story"
		end)

		if v699 then
			return t14.pos(v699), t14.label(v699)
		end

		local v700 = t16.cached()[1]

		if v700 then
			return v700.inst, "the marked object"
		end

		if v692 and v692.type == "personal" then
			local v701 = t21.personalTarget(v692)

			if v701 then
				return v701, t10.title(v692.id)
			end
		end

		return nil
	end
	local function v702()
		if t22.any() then
			t14.hook()
			v38("Helpers", 0.25, t22.step)
		else
			v40("Helpers")
		end
	end
	local function v703()
		local v704 = v57()

		if v704 then
			if v704.Sit then
				v704.Sit = false
			end
		end

		local v705, v706 = v691()

		if v705 then
			t11.near(v705, 3)

			return true, "Moved you to " .. tostring(v706) .. "."
		end

		local v707 = t10.current()
		local room = v707 and v707.room

		room = room and t55.spot(v707.room)

		if room then
			t11.near(room, 2)

			return true, "Moved you to " .. t55.pretty(v707.room) .. "."
		end

		if t36.safe then
			local v709 = v56()

			if v709 then
				v709:PivotTo(t36.safe)

				return true, "Moved you back to safe ground."
			end
		end

		return false, "Nowhere to move you right now."
	end
	local function v710()
		local t58 = {}
		local t59 = {}

		for _, v in ipairs(t10.points()) do
			if v.id and not v.chapter then
				local v715 = tostring(v.title or v.id)

				if t59[v715] then
					v715 ..= " (" .. tostring(v.id) .. ")"
				end

				t59[v715] = v.id
				table.insert(t58, v715)
			end
		end

		return t58, t59
	end
	local function v716(p180)
		p180:Section("Overview")
		v688("Overview", function()
			v567(v613(p180, "Status", "Checking..."), {
				{
					label = "Now",
					fn = function()
						return v33("autoStory") and t21.note or "Auto Play is off"
					end
				},
				{
					label = "Part",
					fn = function()
						local v717 = t10.current()

						return v717 and t10.title(v717.id) or t10.ended() and "The story is over" or "Not started yet"
					end
				},
				{
					label = "Chapter",
					fn = function()
						local v718 = t10.current()

						return v718 and (t10.chapter(v718.id) or "Prologue") or "None"
					end
				},
				{
					label = "Type",
					fn = function()
						local v719 = t10.current()

						return v719 and t10.typeName(v719.type) or "None"
					end
				},
				{
					label = "Objective",
					fn = function()
						return t10.objective() or "None"
					end
				},
				{
					label = "Progress",
					fn = function()
						local v720, v721 = t10.progress()

						return v720 .. " / " .. v721 .. " parts" .. (v721 > 0 and "  (" .. math.floor(v720 / v721 * 100 + 0.5) .. "%)" or "")
					end
				},
				{
					label = "Time On This Part",
					fn = function()
						return v49(os.clock() - t2.stepAt)
					end
				},
				{
					label = "The Hob",
					fn = function()
						local v722, v723 = t29.nearest()

						return v722 and math.floor(v723 + 0.5) .. " studs away" or "Not around"
					end
				},
				{
					label = "Meeting Spot",
					fn = function()
						local v724 = t10.current()
						local v725, v726 = t20.info(v724)

						return v725 and v725 .. " / " .. v726 .. " players there" or "Not needed now"
					end
				},
				{
					label = "Tea Party",
					fn = function()
						return t19.inside() and "You are stuck in it" or "Not in it"
					end
				}
			}, 0.5)
		end)
		p180:Section("Auto Story")
		v688("Auto Story", function()
			t49.autoStory = v603(p180, "Auto Play The Story", "AutoStory", 0.05, t21.step, function(p181)
				t3.autoStory = p181
				t2.lastProgress = os.clock()

				if p181 then
					t14.hook()
				end
			end)
			v601(p180, "Skip My Own Scenes (Walk, Hiding Place, Chase)", "SkipPersonal", v598("skipPersonal"))
			v601(p180, "Finish Stuck Tasks For Me", "ForceTasks", v598("forceTasks"))
			v605(p180, "Seconds Before Finishing A Stuck Task", "ForceAfter", 8, 120, 25, 1, v598("forceAfter"))
			v601(p180, "Go To Glowing Objects When Nothing Else Is Left", "FollowOutlines", v598("followOutlines"))
			v601(p180, "Glide To Objectives Instead Of Teleporting", "Glide", v598("glide"))
		end)
		p180:Section("Play It Yourself")
		v688("Play It Yourself", function()
			local function v727(p182, p183, p184)
				local function v728(p185)
					t3[p184] = p185
					v702()
				end

				return v601(p180, p182, p183, v728)
			end

			t49.autoNear = v727("Auto Use Things Near Me", "AutoNear", "autoNear")
			v727("Auto Take A Seat", "AutoSeat", "autoSeat")
			v727("Auto Grab And Place Fuses", "AutoFuse", "autoFuse")
			t49.autoChase = v727("Auto Win The Chase", "AutoChase", "autoChase")
			v727("Close Notes Instantly", "CloseNotes", "closeNotes")
			v601(p180, "Instant Interact", "InstantPrompts", function(p186)
				t3.instantPrompts = p186
				t14.hook()
				t41.instant()
			end)
		end)
		p180:Section("Quick Actions")
		v688("Quick Actions", function()
			v609(p180, "Go To The Objective", function()
				t14.hook()

				local v729, v730 = v691()

				if not v729 then
					v41("Story", "Nothing to go to right now.", "Warning")

					return
				end

				t11.near(v729, 3)
				v41("Story", "Moved to " .. tostring(v730) .. ".", "Success")
			end)
			v609(p180, "Use The Nearest Thing", function()
				t14.hook()

				local v731 = t14.nearest(false)

				if v731 then
					t14.use(v731)
					v41("Story", "Used: " .. t14.label(v731), "Success")

					return
				end

				v41("Story", "Nothing to use right now.", "Warning")
			end)
			v609(p180, "Unstuck Me", function()
				local v732, v733 = v703()

				v41("Story", v733, v732 and "Success" or "Warning")
			end)
			v609(p180, "Use Everything Nearby", function()
				t14.hook()

				local v734 = v54()
				local n9 = 0

				for _, v in ipairs(t14.list(false)) do
					local v738 = t14.pos(v)

					if v734 and v738 and (v738 - v734.Position).Magnitude <= 25 then
						t14.mark(v)
						t14.press(v)
						n9 += 1
						task.wait(0.2)
					end
				end

				v41("Story", n9 > 0 and "Used " .. n9 .. " things." or "Nothing nearby.", n9 > 0 and "Success" or "Warning")
			end)
			v609(p180, "Finish This Part Now", function()
				local v739, v740 = t21.finishStep()
				local v741 = v41
				local s2 = "Story"
				local v743 = v740
				local v744 = v739 and "Success"

				v741(s2, v743, v744 or "Warning")
			end)
		end)
		p180:Section("Story Map")
		v688("Story Map", function()
			v597(v613(p180, "Coming Up", "Checking..."), t10.partsText, 1)

			local v745, u746 = v710()
			local u747
			local v748 = p180:Dropdown({
				Title = "Jump To Part",
				Values = #v745 > 0 and v745 or { "Loading..." },
				AllowNone = true,
				Callback = function(p187)
					u747 = u746[v619(p187)]
				end
			})

			if #v745 == 0 then
				task.spawn(function()
					for i = 1, 40 do
						task.wait(0.5)

						local v750, v751 = v710()

						if #v750 > 0 then
							u746 = v751
							pcall(function()
								v748:Refresh(v750, true)
							end)

							return
						end
					end
				end)
			end

			v609(p180, "Try Jumping To That Part", function()
				if not u747 then
					v41("Story", "Pick a part first.", "Warning")

					return
				end

				local StoryStep = v47("StoryStep")

				v79("StorySkip", u747)
				task.delay(3, function()
					if v47("StoryStep") == StoryStep then
						v41("Story", "The server did not allow the jump.", "Warning")
					else
						v41("Story", "Jumped to " .. t10.title(v47("StoryStep")) .. ".", "Success")
					end
				end)
			end)
		end)
	end
	local function v753(p188)
		p188:Section("Tea Party")
		v688("Tea Party", function()
			t49.autoTea = v603(p188, "Auto Solve The Tea Party", "AutoTea", 1, function()
				if t19.inside() and not v33("autoStory") then
					t19.solve()
				end
			end, function(p189)
				t3.autoTea = p189
				t19.tries = 0
				t19.lastAt = 0
			end)
			v597(v613(p188, "Tea Party Answers", "Checking..."), t19.answerText, 1)
			v609(p188, "Solve The Tea Party Now", function()
				if not t19.inside() then
					v41("Tea Party", "You are not in the Tea Party.", "Warning")

					return
				end

				if t19.busy then
					v41("Tea Party", "Already solving it.", "Warning")

					return
				end

				t19.solve(true)
			end)
		end)
		p188:Section("Scares")
		v688("Scares", function()
			v601(p188, "No Jumpscares", "NoScares", function(p190)
				t3.noScares = p190
				t27.apply()
				t28.hook()

				if not (p190 or v33("muteScares")) then
					t28.unmute()
				end
			end)
			v601(p188, "Mute Scare Sounds", "MuteScares", function(p191)
				t3.muteScares = p191
				t28.hook()

				if not (p191 or v33("noScares")) then
					t28.unmute()
				end
			end)
			v601(p188, "No Screen Shake", "NoShake", function(p192)
				t3.noShake = p192
				t27.apply()
			end)
			v601(p188, "No Dark Screen Edges", "NoEdges", function(p193)
				t3.noEdges = p193
				t27.apply()

				if p193 then
					local ScreenFX = t9.kit("ScreenFX")
					local v755 = t27.saved[tostring(ScreenFX) .. ".darkEdges"]

					if v755 then
						pcall(v755.orig, 0, 0.2)
					end
				end
			end)
			v601(p188, "No TV Static", "NoStatic", function(p194)
				t3.noStatic = p194
				t27.apply()

				if p194 then
					local ScreenFX = t9.kit("ScreenFX")
					local v757 = t27.saved[tostring(ScreenFX) .. ".static"]

					if v757 then
						pcall(v757.orig, 0)
					end
				end
			end)
			v601(p188, "No Flashlight Flicker", "NoFlicker", function(p195)
				t3.noFlicker = p195
				t27.apply()
			end)
		end)
		p188:Section("The Hob")
		v688("The Hob", function()
			v603(p188, "Hide The Hob", "HideMonster", 0.3, t54.step, function(p196)
				t3.hideMonster = p196
				t29.hook()

				if not p196 then
					t54.restore()
				end
			end)
			v609(p188, "Skip The Chase Now", function()
				local v758, v759 = t10.current()

				if v758 and v759 then
					if v758.id == "chase" or v758.id == "hidingPlace" then
						if v758.id == "chase" then
							local HidingPlace = v163("HidingPlace", "WhiteDoorway")

							if HidingPlace then
								t11.to(HidingPlace)
							end
						end

						v79("StoryDone", v759)

						local stats = t2.stats

						stats.skipped += 1
						v41("The Hob", "Skipped it.", "Success")

						return
					end
				end

				v41("The Hob", "The chase isn't happening right now.", "Warning")
			end)
			v601(p188, "Warn Me When The Hob Is Close", "HobAlert", function(p197)
				t3.hobAlert = p197
				t29.hook()
			end)
			v605(p188, "Warning Distance", "HobAlertDist", 15, 120, 40, 5, v598("hobAlertDist"))
		end)
	end
	local function v762(p198)
		p198:Section("Show Through Walls")
		v688("Show Through Walls", function()
			local function v763(p199, p200, p201)
				v601(p198, p199, p200, function(p202)
					t3[p201] = p202
					t29.hook()
					t14.hook()

					if t31.any() then
						v38("Esp", 0.3, t31.step)
					else
						v40("Esp")
						t31.clear()
					end
				end)
			end

			t49.espMonster = v601(p198, "The Hob", "EspMonster", function(p203)
				t3.espMonster = p203
				t29.hook()

				if t31.any() then
					v38("Esp", 0.3, t31.step)
				else
					v40("Esp")
					t31.clear()
				end
			end)
			v763("Ethan, Lily And Mom", "EspNpc", "espNpc")
			v763("Objectives", "EspObjective", "espObjective")
			v763("Fuses And Pages", "EspItems", "espItems")
			v763("Players", "EspPlayers", "espPlayers")
		end)
		p198:Section("Look")
		v688("Look", function()
			v601(p198, "Show Distance", "EspDistance", v598("espDistance"))
			v605(p198, "Text Size", "EspSize", 9, 22, 13, 1, v598("espSize"))
		end)
	end
	local function v764(p204)
		p204:Section("This Session")
		v688("This Session", function()
			v597(v613(p204, "Session", "Checking..."), t39.session, 1)
			v609(p204, "Reset Session Stats", function()
				for k in pairs(t2.stats) do
					t2.stats[k] = 0
				end

				t2.startClock = os.clock()
				v41("Stats", "Session stats reset.", "Success")
			end)
		end)
	end
	local function v766(p205)
		p205:Section("World")
		v688("World", function()
			v601(p205, "Full Bright", "FullBright", function(p206)
				t3.fullBright = p206
				t38.sync()
			end)
			v601(p205, "No Fog", "NoFog", function(p207)
				t3.noFog = p207
				t38.sync()
			end)
		end)
		p205:Section("Light")
		v688("Light", function()
			v601(p205, "Personal Light", "LightOn", function(p208)
				t3.lightOn = p208
				t38.lamp()
			end)
			v605(p205, "Light Range", "LightRange", 10, 80, 40, 1, function(p209)
				t3.lightRange = p209
				t38.lamp()
			end)
			v601(p205, "Keep My Flashlight On", "KeepFlashlight", v598("keepFlashlight"))
		end)
		p205:Section("Screen")
		v688("Screen", function()
			v601(p205, "On-Screen Story Info", "Overlay", function(p210)
				t3.overlay = p210
				t29.hook()
				t51.sync(p210)
			end)
		end)
		p205:Section("Camera")
		v688("Camera", function()
			v601(p205, "Wider View", "FovOn", function(p211)
				t3.fovOn = p211
				t37.fov()
			end)
			v605(p205, "Extra View Width", "FovValue", 5, 40, 15, 1, function(p212)
				t3.fov = p212
				t37.fov()
			end)
		end)
	end
	local function v767()
		if not v33("antiAfk") or not VirtualInputManager then
			return
		end

		pcall(function()
			local ViewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(800, 600)

			VirtualInputManager:SendMouseMoveEvent(ViewportSize.X / 2 + math.random(-3, 3), ViewportSize.Y / 2 + math.random(-3, 3), game)
		end)
	end
	local function v769(p213)
		p213:Section("Movement")
		v688("Movement", function()
			t49.speedOn = v601(p213, "Walk Speed", "SpeedOn", function(p214)
				t3.speedOn = p214
				t36.hook()

				if not p214 then
					local v770 = v57()

					if v770 and v770.WalkSpeed > 17 and not t10.locked() then
						v770.WalkSpeed = 16
					end
				end
			end)
			v605(p213, "Speed", "SpeedValue", 16, 60, 22, 1, v598("speed"))
			v601(p213, "Infinite Sprint", "InfStamina", function(p215)
				t3.infStamina = p215
				t36.hook()
			end)
			t49.noclip = v601(p213, "Noclip", "Noclip", function(p216)
				t3.noclip = p216
				t36.hook()

				if not p216 then
					t36.unclip()
				end
			end)
			v601(p213, "Let Me Jump", "JumpOn", function(p217)
				t3.jumpOn = p217
				t36.hook()

				if not p217 then
					t36.unjump()
				end
			end)
			v601(p213, "Click To Teleport (Hold Ctrl And Click)", "ClickTp", v598("clickTp"))
		end)
		p213:Section("Camera")
		v688("Camera", function()
			t49.thirdPerson = v603(p213, "Third Person Camera", "ThirdPerson", 0.2, t37.step, function(p218)
				t3.thirdPerson = p218

				if not p218 then
					t37.step()
				end
			end)
			v605(p213, "Third Person Distance", "Zoom", 5, 30, 12, 1, v598("zoom"))
		end)
		p213:Section("Teleport")
		v688("Teleport", function()
			local u771
			local u772
			local t60 = {}
			local t61 = {}

			for _, v in ipairs(t55.list()) do
				local v777 = t55.pretty(v)

				t61[v777] = v
				table.insert(t60, v777)
			end

			p213:Dropdown({
				Title = "Room",
				Values = #t60 > 0 and t60 or { "Loading..." },
				AllowNone = true,
				Callback = function(p219)
					u771 = t61[v619(p219)]
				end
			})
			v609(p213, "Teleport To Room", function()
				if not u771 then
					v41("Teleport", "Pick a room first.", "Warning")

					return
				end

				local v778 = t55.spot(u771)

				if v778 then
					t11.near(v778, 2)

					return
				end

				v41("Teleport", "That room isn't loaded.", "Warning")
			end)

			local v779 = p213:Dropdown({
				Title = "Player",
				Values = v675(),
				AllowNone = true,
				Callback = function(p220)
					u772 = v619(p220)
				end
			})

			v609(p213, "Teleport To Player", function()
				local v780 = u772 and v679(u772)

				if v780 and v780.Character then
					local HumanoidRootPart = v780.Character:FindFirstChild("HumanoidRootPart")

					if HumanoidRootPart then
						t11.near(HumanoidRootPart, 3)

						return
					end
				end

				v41("Teleport", "Pick a player that is in the game.", "Warning")
			end)
			v609(p213, "Refresh Player List", function()
				pcall(function()
					v779:Refresh(v675(), true)
				end)
			end)
		end)
		p213:Section("Protection")
		v688("Protection", function()
			t49.antiAfk = v603(p213, "Anti AFK", "AntiAfk", 45, v767, v598("antiAfk"))
			t49.autoReconnect = v601(p213, "Auto Reconnect On Kick", "AutoReconnect", v598("autoReconnect"))
			v601(p213, "Anti Fall", "AntiVoid", function(p221)
				t3.antiVoid = p221
				t36.hook()
			end)
		end)
	end
	local function v782()
		if t44.active() then
			v38("HideSweep", 3, t44.sweep)
		else
			v40("HideSweep")
		end
	end
	local function v783(p222)
		p222:Section("Performance")
		v688("Performance", function()
			v601(p222, "FPS Cap", "FpsCapOn", function(p223)
				t3.fpsCapOn = p223

				local v784 = v563
				local v785 = v784(p223 and (tonumber(t3.fps) or 240) or 0)

				t2.fpsSet = v785 and p223 or t2.fpsSet

				if p223 and not v785 then
					v41("Performance", "Your executor does not support FPS cap.", "Warning")
				end
			end)
			v605(p222, "Max FPS", "FpsValue", 15, 360, 240, 1, function(p224)
				t3.fps = p224

				if t3.fpsCapOn then
					v563(p224)
				end
			end)
			v601(p222, "No Rendering", "NoRender", function(p225)
				RunService:Set3dRenderingEnabled(not p225)
			end)
			v601(p222, "Hide Particles", "NoParticles", function(p226)
				t3.noParticles = p226
				v545(p226)
			end)
			v601(p222, "Low Graphics", "LowGraphics", function(p227)
				t3.lowGraphics = p227
				t42.apply(p227)
			end)
			v601(p222, "Stop Rendering When Roblox Is In The Background", "BgNoRender", function(p228)
				t3.bgNoRender = p228

				if not p228 and t2.bgOff then
					t2.bgOff = false
					RunService:Set3dRenderingEnabled(true)
				end
			end)
		end)
		p222:Section("Other Players")
		v688("Other Players", function()
			v601(p222, "Hide Other Players", "HidePlayers", function(p229)
				t44.players(p229)
				v782()
			end)
		end)
	end
	local function v786(p230)
		p230:Section("Discord Webhook")
		v688("Discord Webhook", function()
			p230:Input({
				Title = "Webhook Link",
				Placeholder = "https://discord.com/api/webhooks/...",
				Flag = "WebhookUrl",
				Callback = function(p231)
					t3.webhook = tostring(p231 or "")
				end
			})
			v609(p230, "Send Test Message", function()
				local v787, v788 = t7.send("NEOX HUB Connected", t7.progressText())

				v41("Webhook", v787 and "Test message sent." or v788, v787 and "Success" or "Warning")
			end)
		end)
		p230:Section("Send Me A Message When")
		v688("Send Me A Message When", function()
			v601(p230, "I Finish The Story", "HookFinish", v598("hookFinish"))
			v601(p230, "A New Chapter Starts", "HookChapter", v598("hookChapter"))
			v601(p230, "I Solve The Tea Party", "HookTea", v598("hookTea"))
			v601(p230, "Progress Report", "HookReport", function(p232)
				t3.hookReport = p232
				t41.lastReport = os.clock()
			end)
			v605(p230, "Report Every (Minutes)", "HookEvery", 5, 120, 30, 5, v598("hookEvery"))
		end)
	end
	local function v789(p233)
		p233:Section("Overview")
		v688("Overview", function()
			v597(v613(p233, "Server Info", "Checking..."), t39.server, 1)
		end)
		p233:Section("Story End")
		v688("Story End", function()
			v601(p233, "Go Back To The Lobby When The Story Ends", "AutoLobby", v598("autoLobby"))
			v609(p233, "Go Back To The Lobby Now", function()
				v79("StoryBackToLobby")
				v41("Server", "Asked to go back to the lobby.", "Success")
			end)
		end)
		p233:Section("Server")
		v688("Server", function()
			v603(p233, "Auto Hop When Ping Is High", "PingHop", 5, t50.step, function(p234)
				t3.pingHop = p234
				t50.since = nil
			end)
			v605(p233, "Max Ping (ms)", "HopPing", 150, 1500, 400, 50, v598("hopPing"))
			v609(p233, "Rejoin", v562)
			v609(p233, "Server Hop", function()
				if not v556(false) then
					v41("Server", "No other server found.", "Warning")
				end
			end)
			v609(p233, "Join Smallest Server", function()
				if not v556(true) then
					v41("Server", "No other server found.", "Warning")
				end
			end)
		end)
		p233:Section("Utility")
		v688("Utility", function()
			local function v790()
				v30:Copy(game.JobId)
			end

			v609(p233, "Copy Job Id", v790)
		end)
	end
	local function v791(p235, p236)
		return setmetatable({}, {
			__index = function(p237, p238)
				local v792 = p235[p238]

				if type(v792) ~= "function" then
					return v792
				end

				local function v793(...)
					local ok, result = pcall(v792, p235, select(2, ...))

					if ok then
						return result
					end

					v41("NEOX HUB", p236 .. ": " .. tostring(result), "Error")

					return nil
				end

				return v793
			end
		})
	end
	local function v796(p239, p240, p241, p242)
		local _

		return p239:Tab({
			Title = p240,
			Icon = p241,
			Build = function(p243)
				v618(p240, function()
					p242(v791(p243, p240))
				end)
			end
		})
	end

	local v800 = v617:TabSection({
		Title = "Main"
	})

	v796(v800, "Story", "book-open", v716)
	v796(v800, "Survive", "shield", v753)
	v796(v800, "ESP", "scan-eye", v762)
	v796(v800, "Stats", "trophy", v764)

	local v801 = v617:TabSection({
		Title = "Utility"
	})

	v796(v801, "Visuals", "eye", v766)
	v796(v801, "Player", "user", v769)
	v796(v801, "Performance", "gauge", v783)
	v796(v801, "Webhook", "bell", v786)
	v796(v801, "Server", "server", v789)
end

do
	local t62 = {
		file = "NEOX HUB/HorrorStoriesTheHob_AutoLoad.txt"
	}

	local function get()
		local ok, result = pcall(function()
			if type(isfile) == "function" then
				if isfile(t62.file) then
					return readfile(t62.file)
				end
			end

			return nil
		end)
		local v806 = ok and type(result) == "string" and result:gsub("^%s+", ""):gsub("%s+$", "") or nil
		local v807 = v806 ~= "" and v806 or nil

		return v807
	end

	t62.get = get
	t62.set = function(p244)
		pcall(function()
			if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder("NEOX HUB") then
				makefolder("NEOX HUB")
			end

			if not p244 or p244 == "" or p244 == "None" then
				if type(delfile) == "function" and type(isfile) == "function" and isfile(t62.file) then
					delfile(t62.file)
				end
			else
				writefile(t62.file, p244)
			end
		end)
	end
	t62.list = function()
		local t63 = { "None" }
		local ok, result = pcall(function()
			return v617:ListConfigs()
		end)
		local v811 = ok and type(result) == "table" and result or {}

		for _, v in ipairs(v811) do
			table.insert(t63, v)
		end

		return t63
	end

	local t64 = {}

	v618("Settings", function()
		local v815 = v617:SettingsTab({
			Server = false
		})

		v815:Section("Auto Load")

		local v816 = v815:Dropdown({
			Title = "Auto Load This Config When The Script Starts",
			Values = t62.list(),
			Value = t62.get(),
			Callback = function(p245)
				local v817 = v619(p245)

				t62.set(v817)

				if v817 and v817 ~= "None" then
					v41("Auto Load", "\"" .. tostring(v817) .. "\" will load every time the script starts.", "Success")
				end
			end
		})

		v815:Button({
			Title = "Refresh Config List",
			Callback = function()
				pcall(function()
					v816:Refresh(t62.list(), true)
				end)
			end
		})
		v815:Section("Keybinds")

		local function v818(p246, p247, p248)
			t64[p247] = {
				element = v815:Keybind({
					Title = p246,
					Flag = p247,
					Callback = function()
					end
				}),
				run = function()
					if not t49[p248] then
						pcall(function()
							v617:BuildAllTabs()
						end)
					end

					local v819 = t49[p248]

					if v819 then
						v819:Set(not v819.Value)
						v41("NEOX HUB", p246:gsub(" Key$", "") .. (v819.Value and " on" or " off"), v819.Value and "Success" or "Info")
					end
				end
			}
		end

		v818("Auto Play Key", "AutoStoryKey", "autoStory")
		v818("Hob ESP Key", "EspMonsterKey", "espMonster")
		v818("Noclip Key", "NoclipKey", "noclip")
		v818("Third Person Key", "ThirdPersonKey", "thirdPerson")
		v818("Walk Speed Key", "SpeedKey", "speedOn")
		v818("Win The Chase Key", "AutoChaseKey", "autoChase")
		v818("Use Things Near Me Key", "AutoNearKey", "autoNear")
		t64.StopAllKey = {
			element = v815:Keybind({
				Title = "Stop Everything Key",
				Flag = "StopAllKey",
				Callback = function()
				end
			}),
			run = function()
				for _, v in ipairs(t47) do
					if type(v) == "table" and v.Value == true and type(v.Set) == "function" then
						pcall(v.Set, v, false)
					end
				end

				t21.note = "Idle"
				v41("NEOX HUB", "Stopped every auto feature.", "Warning")
			end
		}
	end)

	local function v822(p249)
		local element = p249 and p249.element

		if type(element) ~= "table" then
			return nil
		end

		local Value = element.Value

		if Value == nil and type(element.Get) == "function" then
			local ok, result = pcall(element.Get, element)

			Value = ok and result or nil
		end

		if typeof(Value) == "EnumItem" then
			return Value
		end

		if type(Value) ~= "string" or Value == "" then
			return nil
		end

		local ok, result = pcall(function()
			return Enum.KeyCode[Value]
		end)
		local v829 = ok and result or nil

		return v829
	end

	pcall(function()
		v36(UserInputService.InputBegan, function(p250, p251)
			if p250.UserInputType == Enum.UserInputType.MouseButton1 and v33("clickTp") and not p251 then
				if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl) then
					local CurrentCamera = workspace.CurrentCamera
					local mouseLocation = UserInputService:GetMouseLocation()
					local v832 = CurrentCamera:ViewportPointToRay(mouseLocation.X, mouseLocation.Y)
					local raycastParams = RaycastParams.new()

					raycastParams.FilterType = Enum.RaycastFilterType.Exclude
					raycastParams.FilterDescendantsInstances = { LocalPlayer.Character }

					local hit = workspace:Raycast(v832.Origin, v832.Direction * 1000, raycastParams)

					if hit then
						t11.place(hit.Position)
					end
				end

				return
			end

			if p250.UserInputType ~= Enum.UserInputType.Keyboard or UserInputService:GetFocusedTextBox() then
				return
			end

			local KeyCode = p250.KeyCode

			task.defer(function()
				local u836 = false

				pcall(function()
					u836 = v617._consumedKey == KeyCode or v617._consumedAt and os.clock() - v617._consumedAt < 0.3
				end)

				if u836 then
					return
				end

				for _, v in pairs(t64) do
					local element = v.element

					if not (type(element) == "table" and element.Listening or v822(v) ~= KeyCode) then
						task.spawn(pcall, v.run)
					end
				end
			end)
		end)
	end)

	local t65 = {
		on = false
	}

	v38("MouseFree", 0.1, function()
		local u841 = false
		local u842 = false

		pcall(function()
			local v843 = v617.Minimized == true

			u841 = v617.Open == true
			u842 = v843
		end)

		local on = u841 and not u842

		if on ~= t65.on then
			t65.on = on
			t37.freeMouse(on)
		end
	end)
	pcall(function()
		v36(UserInputService.WindowFocusReleased, function()
			if t3.bgNoRender then
				t2.bgOff = true
				RunService:Set3dRenderingEnabled(false)
			end
		end)
		v36(UserInputService.WindowFocused, function()
			if t2.bgOff then
				t2.bgOff = false
				RunService:Set3dRenderingEnabled(true)
			end
		end)
	end)
	v36(LocalPlayer.Idled, function()
		if t3.antiAfk then
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end
	end)
	pcall(function()
		v36(GuiService.ErrorMessageChanged, function()
			if t3.autoReconnect then
				task.delay(4, v562)
			end
		end)
	end)
	pcall(function()
		v36(LocalPlayer.CharacterAdded, function()
			t36.noclipped = {}
			t36.jumpSaved = nil
			t36.safe = nil
			t37.third = false
		end)
	end)
	task.spawn(function()
		for i = 1, 60 do
			local StoryStep = v77("StoryStep")

			if not StoryStep then
				task.wait(1)

				continue
			end

			v36(StoryStep.OnClientEvent, t10.onStep)

			local StoryShared = v77("StoryShared")

			if StoryShared then
				v36(StoryShared.OnClientEvent, t10.onShared)
			end

			return
		end
	end)
	task.spawn(function()
		task.wait(1)

		local now = os.clock()

		while t2.alive and os.clock() - now < 20 and (not (#t10.steps() > 0) or v47("StoryLoaded") == nil) do
			task.wait(0.5)
		end

		local t66 = {}

		pcall(function()
			t66 = table.clone(v617.Tabs or {})
		end)

		for _, v in ipairs(t66) do
			if t2.alive then
				pcall(function()
					v:Build()
				end)
				task.wait()

				continue
			end

			return
		end

		pcall(function()
			v617:BuildAllTabs()
		end)

		local v852 = t62.get()

		if v852 and t2.alive then
			local ok, result, result2 = pcall(function()
				return v617:LoadConfig(v852)
			end)

			if ok and result then
				v41("Auto Load", "Loaded config \"" .. v852 .. "\".", "Success")
			else
				v41("Auto Load", "Could not load \"" .. v852 .. "\": " .. tostring(result2 or result), "Warning")
			end
		end
	end)
end

t14.hook()
v38("Watch", 1, t41.step)