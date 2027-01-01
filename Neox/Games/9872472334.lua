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

local lib = loadstring(game:HttpGet("https://raw.githubusercontent.com/hassanxzayn-lua/hassanxzayn-lua/main/neoxfluentlib"))()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

game:GetService("StarterGui")

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

game:GetService("HttpService")
Instance.new("RemoteEvent")

local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Q = Enum.KeyCode.Q
local v14 = lib:CreateWindow({
	Title = "NEOX HUB \u{E000} | Evade (BETA)",
	SubTitle = "by hassanxzayn",
	TabWidth = 120,
	Size = UDim2.fromOffset(600, 450),
	Acrylic = false,
	Theme = "Darker",
	MinimizeKey = Q
})
local t1 = {
	Home = v14:AddTab({
		Title = " Home",
		Icon = "rbxassetid://7733960981"
	}),
	Main = v14:AddTab({
		Title = " Main",
		Icon = "rbxassetid://7743869612"
	}),
	Autofarm = v14:AddTab({
		Title = " Auto Farm",
		Icon = "rbxassetid://7733917120"
	}),
	Misc = v14:AddTab({
		Title = " Misc",
		Icon = "rbxassetid://7733789088"
	}),
	Esp = v14:AddTab({
		Title = " Esp",
		Icon = "rbxassetid://7743875962"
	}),
	Teleport = v14:AddTab({
		Title = " Teleport",
		Icon = "rbxassetid://7733992789"
	}),
	Weather = v14:AddTab({
		Title = " Environment",
		Icon = "rbxassetid://7734068495"
	})
}

v14:SelectTab(1)

local CoreGui = game:GetService("CoreGui")
local VirtualInputManager = game:GetService("VirtualInputManager")
local NeoxHubMinimizeUI = CoreGui:FindFirstChild("NeoxHubMinimizeUI")

if NeoxHubMinimizeUI then
	NeoxHubMinimizeUI:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")

ScreenGui.Name = "NeoxHubMinimizeUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = CoreGui

local ImageButton = Instance.new("ImageButton")

ImageButton.Parent = ScreenGui
ImageButton.Size = UDim2.new(0, 50, 0, 50)
ImageButton.Position = UDim2.new(0, 10, 1, -80)
ImageButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
ImageButton.BackgroundTransparency = 0
ImageButton.BorderSizePixel = 0
ImageButton.ClipsDescendants = true
ImageButton.Active = true
ImageButton.ZIndex = 1000
ImageButton.Image = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150"
ImageButton.ImageTransparency = 0

local UICorner = Instance.new("UICorner")

UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = ImageButton

local function v22()
	VirtualInputManager:SendKeyEvent(true, Q, false, game)
	task.wait(0.1)
	VirtualInputManager:SendKeyEvent(false, Q, false, game)
end

local u23 = false

ImageButton.MouseButton1Click:Connect(function()
	if u23 then
		return
	end

	v22()
end)

local u24
local Position
local Position2

local function v27(p1)
	u23 = false
	u24 = true
	Position = p1.Position
	Position2 = ImageButton.Position
	p1.Changed:Connect(function()
		if p1.UserInputState == Enum.UserInputState.End then
			u24 = false
		end
	end)
end
local function v28(p2)
	if u24 then
		if (p2.Position - Position).Magnitude > 10 then
			u23 = true
		end

		ImageButton.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + (p2.Position.X - Position.X), Position2.Y.Scale, Position2.Y.Offset + (p2.Position.Y - Position.Y))
	end
end

ImageButton.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		v27(input)
	end
end)
ImageButton.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		v28(input)
	end
end)
t1.Home:AddSection("Executor: " .. (identifyexecutor() or "Unknown Executor"))
t1.Home:AddSection("")
t1.Home:AddParagraph({
	Title = "BETA VERSION",
	Content = "This is a beta version of the script and does not represent the final release."
})
t1.Home:AddButton({
	Title = "Join our discord",
	Description = "Click on this button to copy the invite link!",
	Callback = function()
		if setclipboard then
			setclipboard("https://discord.gg/99UuEwM9sX")
		end
	end
})
t1.Main:AddSection("Revive")

local u29 = false
local n1 = 0

local function v31()
	return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end

t1.Main:AddButton({
	Title = "Revive Yourself",
	Description = "",
	Callback = function()
		local v32 = v31()

		if v32 and v32:GetAttribute("Downed") then
			ReplicatedStorage.Events.Player.ChangePlayerMode:FireServer(true)
		end
	end
})
t1.Main:AddToggle("AutoReviveToggle", {
	Title = "Auto Revive Yourself",
	Description = "",
	Default = false,
	Callback = function(p3)
		u29 = p3
	end
})
RunService.Heartbeat:Connect(function()
	if u29 and tick() - n1 >= 5 then
		n1 = tick()

		local Character = LocalPlayer.Character

		if Character and Character:GetAttribute("Downed") then
			ReplicatedStorage.Events.Player.ChangePlayerMode:FireServer(true)
		end
	end
end)
t1.Misc:AddSection("Speed Boost")

local u34 = false
local connection
local walkSpeed = 16

t1.Misc:AddSlider("SpeedSlider", {
	Title = "Speed Value",
	Description = "",
	Default = 16,
	Min = 1,
	Max = 50,
	Rounding = 1,
	Callback = function(p4)
		walkSpeed = p4

		if u34 and LocalPlayer.Character then
			if LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
				LocalPlayer.Character.Humanoid.WalkSpeed = walkSpeed
			end
		end
	end
})
t1.Misc:AddToggle("CFrameSpeedBoost", {
	Title = "Speed Boost",
	Description = "",
	Default = false,
	Callback = function(p5)
		u34 = p5

		if u34 then
			if connection then
				connection:Disconnect()
				connection = nil
			end

			connection = RunService.RenderStepped:Connect(function()
				local Character = LocalPlayer.Character
				local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
				local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

				if Character and Humanoid and HumanoidRootPart then
					local MoveDirection = Humanoid.MoveDirection

					if MoveDirection.Magnitude > 0 then
						HumanoidRootPart.CFrame += MoveDirection * math.max(walkSpeed, 1) * 0.08
					end
				end
			end)
		elseif connection then
			connection:Disconnect()
			connection = nil
		end
	end
})
t1.Misc:AddSection("Jump Boost")
t1.Misc:AddToggle("JumpBoost", {
	Title = "Jump Boost",
	Description = "",
	Default = false,
	Callback = function(p6)
		if LocalPlayer.Character then
			if LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
				LocalPlayer.Character.Humanoid.UseJumpPower = p6
			end
		end
	end
})
t1.Misc:AddSlider("JumpPowerSlider", {
	Title = "Jump Power",
	Description = "",
	Default = 50,
	Min = 0,
	Max = 1000,
	Rounding = 1,
	Callback = function(p7)
		if LocalPlayer.Character then
			if LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
				LocalPlayer.Character.Humanoid.JumpPower = p7
			end
		end
	end
})
t1.Misc:AddSection("Other")
noholddelay = false
quickConnection = nil
t1.Misc:AddToggle("QuickInteract", {
	Title = "Quick Interact",
	Default = false,
	Callback = function(p8)
		noholddelay = p8

		if p8 then
			quickConnection = ProximityPromptService.PromptButtonHoldBegan:Connect(function(prompt)
				if noholddelay then
					prompt.HoldDuration = 0
				end
			end)
		elseif quickConnection then
			quickConnection:Disconnect()
			quickConnection = nil
		end
	end
})
Noclip = nil
Clip = true
noclip = function()
	Clip = false
	Noclip = RunService.Stepped:Connect(function()
		if not Clip and LocalPlayer.Character then
			for _, descendant in pairs(LocalPlayer.Character:GetDescendants()) do
				if descendant:IsA("BasePart") and descendant.CanCollide and descendant.Name ~= "floatName" then
					descendant.CanCollide = false
				end
			end
		end
	end)
end
clip = function()
	if Noclip then
		Noclip:Disconnect()
	end

	Clip = true

	if LocalPlayer.Character then
		for _, descendant in pairs(LocalPlayer.Character:GetDescendants()) do
			if descendant:IsA("BasePart") and not descendant.CanCollide then
				descendant.CanCollide = true
			end
		end
	end
end
t1.Misc:AddToggle("Noclip", {
	Title = "Noclip",
	Default = false,
	Callback = function(p9)
		if p9 then
			noclip()
		else
			clip()
		end
	end
})
t1.Misc:AddToggle("FreezeToggle", {
	Title = "Freeze",
	Default = false,
	Callback = function(p10)
		character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
		hrp = character:WaitForChild("HumanoidRootPart")

		if hrp then
			hrp.Anchored = p10
		end
	end
})
t1.Misc:AddButton({
	Title = "Anti AFK",
	Callback = function()
		pcall(function()
			loadstring(game:HttpGet("https://raw.githubusercontent.com/hassanxzayn-lua/Anti-afk/main/antiafkbyhassanxzyn"))()
		end)
	end
})
isTeleportEnabled = false
tpConnection = nil
t1.Misc:AddToggle("TeleportToggle", {
	Title = "T + Left Click Teleport",
	Default = false,
	Callback = function(p11)
		isTeleportEnabled = p11

		if p11 then
			if not tpConnection then
				tpConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
					if not gameProcessed and isTeleportEnabled then
						if input.UserInputType == Enum.UserInputType.MouseButton1 and UserInputService:IsKeyDown(Enum.KeyCode.T) then
							mouse = LocalPlayer:GetMouse()
							character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
							character:MoveTo(Vector3.new(mouse.Hit.X, mouse.Hit.Y, mouse.Hit.Z))
						end
					end
				end)
			end
		elseif tpConnection then
			tpConnection:Disconnect()
			tpConnection = nil
		end
	end
})

if not _G.infinJumpStarted then
	local _G_ = _G

	_G.infinJumpStarted = true
	_G_.infinjump = false
	m = LocalPlayer:GetMouse()
	m.KeyDown:Connect(function(p12)
		if _G.infinjump and p12:byte() == 32 then
			character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
			humanoid = character:WaitForChild("Humanoid")

			if humanoid then
				humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
				task.wait()
				humanoid:ChangeState(Enum.HumanoidStateType.Seated)
			end
		end
	end)
end

t1.Misc:AddToggle("InfiniteJumpToggle", {
	Title = "Infinite Jumps",
	Default = false,
	Callback = function(p13)
		_G.infinjump = p13
	end
})

local u46 = false
local connection2
local n2 = 0
local n3 = 0
local t2 = {
	Value = 30
}
local t3 = {
	Value = 50
}
local LocalPlayer2 = Players.LocalPlayer
local Interact = game.ReplicatedStorage.Events.Character.Interact
local n4 = 0

IsPositionValid = function(p14)
	if math.abs(p14.X) > 10000 or math.abs(p14.Y) > 10000 or math.abs(p14.Z) > 10000 then
		return false
	end

	local v55 = p14 + Vector3.new(0, 5, 0)
	local vector3 = Vector3.new(0, -100, 0)
	local raycastParams = RaycastParams.new()

	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.FilterDescendantsInstances = { Players.LocalPlayer.Character }

	return workspace:Raycast(v55, vector3, raycastParams) ~= nil
end
EscapeFromBot = function(p15, p16, p17)
	local Character = Players.LocalPlayer.Character
	local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
	local Humanoid = Character and Character:FindFirstChild("Humanoid")

	if not HumanoidRootPart or not Humanoid then
		return
	end

	local Unit = (p15 - p16).Unit
	local v62 = p15 + Unit * p17
	local vector3 = Vector3.new(v62.X, p15.Y, v62.Z)

	if not IsPositionValid(vector3) then
		local t4 = {
			Vector3.new(Unit.X, 0, 0).Unit,
			Vector3.new(0, 0, Unit.Z).Unit,
			Vector3.new(-Unit.Z, 0, Unit.X).Unit,
			Vector3.new(Unit.Z, 0, -Unit.X).Unit
		}

		for _, v in ipairs(t4) do
			local v67 = p15 + v * p17
			local vector32 = Vector3.new(v67.X, p15.Y, v67.Z)

			if IsPositionValid(vector32) then
				vector3 = vector32

				break
			end
		end

		if not IsPositionValid(vector3) then
			return
		end
	end

	TweenService:Create(HumanoidRootPart, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		CFrame = CFrame.new(vector3) * CFrame.Angles(0, math.atan2(Unit.X, Unit.Z), 0)
	}):Play()
end
CreateSafeZone = function()
	local now = tick()

	if now - n4 < 3 then
		return
	end

	n4 = now

	local LocalPlayer3 = Players.LocalPlayer
	local HumanoidRootPart = (LocalPlayer3.Character or LocalPlayer3.CharacterAdded:Wait()):FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return
	end

	local NEOX_SAFE_ZONE = Workspace:FindFirstChild("NEOX_SAFE_ZONE")

	if NEOX_SAFE_ZONE then
		HumanoidRootPart.CFrame = NEOX_SAFE_ZONE.CFrame + Vector3.new(0, 5, 0)

		return
	end

	local Part = Instance.new("Part")

	Part.Name = "NEOX_SAFE_ZONE"
	Part.Size = Vector3.new(30, 1, 30)
	Part.Position = HumanoidRootPart.Position + HumanoidRootPart.CFrame.LookVector * 10 + Vector3.new(0, 160, 0)
	Part.Anchored = true
	Part.BrickColor = BrickColor.new("White")
	Part.TopSurface = Enum.SurfaceType.Studs
	Part.Material = Enum.Material.Plastic
	Part.Transparency = 0.2
	Part.Parent = Workspace

	local SurfaceGui = Instance.new("SurfaceGui")

	SurfaceGui.Face = Enum.NormalId.Top
	SurfaceGui.Adornee = Part
	SurfaceGui.Parent = Part

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Size = UDim2.new(1, 0, 0.5, 0)
	TextLabel.Position = UDim2.new(0, 0, 0, 0)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Text = "NEOX HUB"
	TextLabel.TextColor3 = Color3.new(1, 0, 0)
	TextLabel.TextScaled = true
	TextLabel.Font = Enum.Font.SourceSansBold
	TextLabel.Parent = SurfaceGui

	local TextLabel2 = Instance.new("TextLabel")

	TextLabel2.Size = UDim2.new(1, 0, 0.5, 0)
	TextLabel2.Position = UDim2.new(0, 0, 0.5, 0)
	TextLabel2.BackgroundTransparency = 1
	TextLabel2.Text = "Join our Discord"
	TextLabel2.TextColor3 = Color3.new(0, 0, 1)
	TextLabel2.TextScaled = true
	TextLabel2.Font = Enum.Font.SourceSansBold
	TextLabel2.Parent = SurfaceGui
	HumanoidRootPart.CFrame = Part.CFrame + Vector3.new(0, 5, 0)
end
t1.Autofarm:AddToggle("AutoFarmMoney", {
	Title = "Auto Farm Money",
	Description = "",
	Default = false,
	Callback = function(p18)
		u46 = p18

		if p18 then
			connection2 = RunService.Heartbeat:Connect(function()
				local now = tick()

				if now - n2 < 0.1 then
					return
				end

				n2 = now

				local LocalPlayer3 = Players.LocalPlayer
				local Character = LocalPlayer3 and LocalPlayer3.Character
				local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
				local Humanoid = Character and Character:FindFirstChild("Humanoid")

				if not HumanoidRootPart or not Humanoid then
					return
				end

				if Humanoid.Sit or Humanoid:GetState() == Enum.HumanoidStateType.Freefall then
					return
				end

				local Position3 = HumanoidRootPart.Position
				local Players2 = Workspace:FindFirstChild("Game") and Workspace.Game:FindFirstChild("Players")

				if not Players2 then
					return
				end

				for _, child in ipairs(Players2:GetChildren()) do
					if child:IsA("Model") and child:FindFirstChild("Hitbox") and (Position3 - child.Hitbox.Position).Magnitude <= t2.Value and now - n3 >= 0.5 then
						EscapeFromBot(Position3, child.Hitbox.Position, t3.Value)
						n3 = now

						break
					end
				end
			end)
			task.spawn(function()
				if u46 then
					repeat
						local u86 = false

						pcall(function()
							local Character = LocalPlayer2.Character

							if Character then
								if Character:FindFirstChild("HumanoidRootPart") then
									local exitTo
									local HumanoidRootPart, v90

									for _, player in ipairs(Players:GetPlayers()) do
										if player ~= LocalPlayer2 then
											local Character2 = player.Character

											if Character2 then
												local Humanoid = Character2:FindFirstChild("Humanoid")

												HumanoidRootPart = Character2:FindFirstChild("HumanoidRootPart")

												if Humanoid and HumanoidRootPart then
													if Humanoid.Health == 0 then
														v90 = player
														exitTo = 1

														break
													end
												end
											end
										end
									end

									if exitTo == 1 then
										u86 = true
										Character.HumanoidRootPart.CFrame = HumanoidRootPart.CFrame * CFrame.new(1, 0, 0)
										task.wait(0.05)

										for i = 1, 3 do
											Interact:FireServer("Revive", true, v90.Name)
											task.wait(0.05)
										end

										task.wait(0.5)
									end
								end
							end
						end)

						if not u86 then
							CreateSafeZone()
						end

						task.wait(0.1)
					until not u46
				end
			end)
		elseif connection2 then
			connection2:Disconnect()
			connection2 = nil
		end
	end
})

local u96 = false

t1.Autofarm:AddToggle("AutoWinToggle1", {
	Title = "Auto Farm Win",
	Description = "",
	Default = false,
	Callback = function(p19)
		u96 = p19

		if u96 then
			task.spawn(function()
				while u96 do
					local Character = LocalPlayer.Character
					local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

					if Character and HumanoidRootPart then
						local SecurityPart = workspace:FindFirstChild("SecurityPart") or Instance.new("Part")

						SecurityPart.Name = "SecurityPart"
						SecurityPart.Size = Vector3.new(10, 1, 10)
						SecurityPart.Position = Vector3.new(0, 500, 0)
						SecurityPart.Anchored = true
						SecurityPart.Parent = workspace
						HumanoidRootPart.CFrame = SecurityPart.CFrame + Vector3.new(0, 3, 0)
						task.wait(0.5)
						SecurityPart:Destroy()
					end

					task.wait(0.1)
				end
			end)
		end
	end
})

local u100 = false
local u101 = false
local u102 = false
local connection3
local connection4
local connection5
local t5 = {}
local t6 = {}
local t7 = {}
local n5 = 0
local n6 = 0
local n7 = 0

local function v112(p20)
	if not p20 or not p20:FindFirstChild("Hitbox") then
		return
	end

	if t5[p20] then
		return
	end

	local Hitbox = p20.Hitbox
	local Folder = Instance.new("Folder")

	Folder.Name = "BotESP_" .. p20.Name
	Folder.Parent = Hitbox

	local Highlight = Instance.new("Highlight")

	Highlight.Name = "ESP_Highlight"
	Highlight.Adornee = p20
	Highlight.FillColor = Color3.fromRGB(255, 85, 85)
	Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
	Highlight.FillTransparency = 0.65
	Highlight.OutlineTransparency = 0.3
	Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	Highlight.Parent = Folder

	local BillboardGui = Instance.new("BillboardGui")

	BillboardGui.Name = "ESP_Billboard"
	BillboardGui.Adornee = Hitbox
	BillboardGui.Size = UDim2.new(0, 150, 0, 25)
	BillboardGui.StudsOffset = Vector3.new(0, 4, 0)
	BillboardGui.AlwaysOnTop = true
	BillboardGui.MaxDistance = 500
	BillboardGui.Parent = Folder

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Size = UDim2.new(1, 0, 1, 0)
	TextLabel.Position = UDim2.new(0, 0, 0, 0)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Text = p20.Name .. " (0m)"
	TextLabel.TextColor3 = Color3.fromRGB(255, 85, 85)
	TextLabel.TextSize = 18
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.TextStrokeTransparency = 0.3
	TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	TextLabel.Parent = BillboardGui
	t5[p20] = {
		folder = Folder,
		label = TextLabel,
		bot = p20
	}
end
local function v118(p21)
	if t5[p21] then
		if t5[p21].folder then
			t5[p21].folder:Destroy()
		end

		t5[p21] = nil
	end
end
local function v119()
	local Character = game.Players.LocalPlayer.Character

	if Character then
		if Character:FindFirstChild("HumanoidRootPart") then
			local Position3 = Character.HumanoidRootPart.Position
			local t8 = {}

			for k, v in pairs(t5) do
				if k and k.Parent and k:FindFirstChild("Hitbox") and v.label then
					v.label.Text = string.format("%s (%.0fm)", k.Name, (Position3 - k.Hitbox.Position).Magnitude)
				else
					table.insert(t8, k)
				end
			end

			for _, v in ipairs(t8) do
				v118(v)
			end

			return
		end
	end
end
local function v127(p22)
	if not p22 or not p22:FindFirstChild("HumanoidRootPart") then
		return
	end

	if p22 == game.Players.LocalPlayer.Character then
		return
	end

	if t6[p22] then
		return
	end

	local HumanoidRootPart = p22.HumanoidRootPart
	local Folder = Instance.new("Folder")

	Folder.Name = "PlayerESP_" .. p22.Name
	Folder.Parent = HumanoidRootPart

	local Highlight = Instance.new("Highlight")

	Highlight.Name = "ESP_Highlight"
	Highlight.Adornee = p22
	Highlight.FillColor = Color3.fromRGB(85, 170, 255)
	Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
	Highlight.FillTransparency = 0.65
	Highlight.OutlineTransparency = 0.3
	Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	Highlight.Parent = Folder

	local BillboardGui = Instance.new("BillboardGui")

	BillboardGui.Name = "ESP_Billboard"
	BillboardGui.Adornee = HumanoidRootPart
	BillboardGui.Size = UDim2.new(0, 150, 0, 25)
	BillboardGui.StudsOffset = Vector3.new(0, 4, 0)
	BillboardGui.AlwaysOnTop = true
	BillboardGui.MaxDistance = 500
	BillboardGui.Parent = Folder

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Size = UDim2.new(1, 0, 1, 0)
	TextLabel.Position = UDim2.new(0, 0, 0, 0)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Text = p22.Name .. " (0m)"
	TextLabel.TextColor3 = Color3.fromRGB(85, 170, 255)
	TextLabel.TextSize = 18
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.TextStrokeTransparency = 0.3
	TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	TextLabel.Parent = BillboardGui
	t6[p22] = {
		folder = Folder,
		label = TextLabel,
		character = p22
	}
end
local function v133(p23)
	if t6[p23] then
		if t6[p23].folder then
			t6[p23].folder:Destroy()
		end

		t6[p23] = nil
	end
end
local function v134()
	local Character = game.Players.LocalPlayer.Character

	if not Character or not Character:FindFirstChild("HumanoidRootPart") then
		return
	end

	local Position3 = Character.HumanoidRootPart.Position
	local t9 = {}

	for k, v in pairs(t6) do
		if k and k.Parent and k:FindFirstChild("HumanoidRootPart") then
			if v.label then
				v.label.Text = string.format("%s (%.0fm)", k.Name, (Position3 - k.HumanoidRootPart.Position).Magnitude)

				continue
			end
		end

		table.insert(t9, k)
	end

	for _, v in ipairs(t9) do
		v133(v)
	end
end
local function v142(p24)
	if not p24 or not p24:FindFirstChild("HumanoidRootPart") then
		return
	end

	if p24 == game.Players.LocalPlayer.Character then
		return
	end

	if t7[p24] then
		return
	end

	local HumanoidRootPart = p24.HumanoidRootPart
	local Folder = Instance.new("Folder")

	Folder.Name = "DownedESP_" .. p24.Name
	Folder.Parent = HumanoidRootPart

	local Highlight = Instance.new("Highlight")

	Highlight.Name = "ESP_Highlight"
	Highlight.Adornee = p24
	Highlight.FillColor = Color3.fromRGB(255, 50, 50)
	Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
	Highlight.FillTransparency = 0.5
	Highlight.OutlineTransparency = 0.2
	Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	Highlight.Parent = Folder

	local BillboardGui = Instance.new("BillboardGui")

	BillboardGui.Name = "ESP_Billboard"
	BillboardGui.Adornee = HumanoidRootPart
	BillboardGui.Size = UDim2.new(0, 180, 0, 30)
	BillboardGui.StudsOffset = Vector3.new(0, 4, 0)
	BillboardGui.AlwaysOnTop = true
	BillboardGui.MaxDistance = 1000
	BillboardGui.Parent = Folder

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Size = UDim2.new(1, 0, 1, 0)
	TextLabel.Position = UDim2.new(0, 0, 0, 0)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Text = p24.Name .. " (0m)"
	TextLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
	TextLabel.TextSize = 20
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.TextStrokeTransparency = 0.2
	TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	TextLabel.Parent = BillboardGui
	t7[p24] = {
		folder = Folder,
		label = TextLabel,
		character = p24
	}
end
local function v148(p25)
	if t7[p25] then
		if t7[p25].folder then
			t7[p25].folder:Destroy()
			t7[p25] = nil
		else
			t7[p25] = nil
		end
	end
end
local function v149()
	local Character = game.Players.LocalPlayer.Character

	if not Character or not Character:FindFirstChild("HumanoidRootPart") then
		return
	end

	local Position3 = Character.HumanoidRootPart.Position
	local t10 = {}

	for k, v in pairs(t7) do
		if k and k.Parent and k:FindFirstChild("HumanoidRootPart") and v.label then
			local Humanoid = k:FindFirstChild("Humanoid")

			if Humanoid and Humanoid.Health == 0 then
				v.label.Text = string.format("%s [DOWNED] (%.0fm)", k.Name, (Position3 - k.HumanoidRootPart.Position).Magnitude)
			else
				table.insert(t10, k)
			end
		else
			table.insert(t10, k)
		end
	end

	for _, v in ipairs(t10) do
		v148(v)
	end
end

t1.Esp:AddToggle("NextBotsESP", {
	Title = "NextBots ESP",
	Description = "",
	Default = false,
	Callback = function(p26)
		u100 = p26

		if u100 then
			connection3 = RunService.Heartbeat:Connect(function()
				local now = tick()

				if now - n5 >= 0.1 then
					n5 = now

					local Players2 = Workspace:FindFirstChild("Game") and Workspace.Game:FindFirstChild("Players")

					if Players2 then
						local children = Players2:GetChildren()

						for i = 1, #children do
							local v162 = children[i]

							if v162:IsA("Model") and v162:FindFirstChild("Hitbox") then
								if not t5[v162] then
									v112(v162)
								end
							end
						end

						v119()
					end
				end
			end)
		else
			if connection3 then
				connection3:Disconnect()
				connection3 = nil
			end

			for k in pairs(t5) do
				v118(k)
			end

			t5 = {}
		end
	end
})
t1.Esp:AddToggle("PlayersESP", {
	Title = "Players ESP",
	Description = "",
	Default = false,
	Callback = function(p27)
		u101 = p27

		if u101 then
			connection4 = RunService.Heartbeat:Connect(function()
				local now = tick()

				if now - n6 >= 0.1 then
					n6 = now

					local players = game.Players:GetPlayers()

					for i = 1, #players do
						local v167 = players[i]

						if v167 ~= game.Players.LocalPlayer and v167.Character and not t6[v167.Character] then
							v127(v167.Character)
						end
					end

					v134()
				end
			end)
		else
			if connection4 then
				connection4:Disconnect()
				connection4 = nil
			end

			for k in pairs(t6) do
				v133(k)
			end

			t6 = {}
		end
	end
})
t1.Esp:AddToggle("DownedPlayersESP", {
	Title = "Downed Players ESP",
	Description = "",
	Default = false,
	Callback = function(p28)
		u102 = p28

		if u102 then
			connection5 = RunService.Heartbeat:Connect(function()
				local now = tick()

				if now - n7 >= 0.1 then
					n7 = now

					local players = game.Players:GetPlayers()

					for i = 1, #players do
						local v172 = players[i]

						if v172 ~= game.Players.LocalPlayer and v172.Character then
							local Character = v172.Character
							local Humanoid = Character:FindFirstChild("Humanoid")

							if Humanoid and Humanoid.Health == 0 and not t7[Character] then
								v142(Character)
							end
						end
					end

					v149()
				end
			end)
		else
			if connection5 then
				connection5:Disconnect()
				connection5 = nil
			end

			for k in pairs(t7) do
				v148(k)
			end

			t7 = {}
		end
	end
})
t1.Main:AddSection("Help Others")

local u176 = false
local u177 = false
local u178 = false
local u179 = false
local LocalPlayer3 = Players.LocalPlayer
local Interact2 = game:GetService("ReplicatedStorage").Events.Character.Interact

t1.Main:AddToggle("InstantRevive", {
	Title = "Instant Revive (Nearby Players)",
	Description = "",
	Default = false,
	Callback = function(p29)
		u176 = p29
	end
})
t1.Main:AddToggle("InstantGrab", {
	Title = "Instant Grab (Nearby Players)",
	Description = "",
	Default = false,
	Callback = function(p30)
		u177 = p30
	end
})
t1.Main:AddToggle("AutoRevive", {
	Title = "Auto Teleport And Revive",
	Description = "",
	Default = false,
	Callback = function(p31)
		u178 = p31
	end
})
t1.Main:AddToggle("AutoTeleportGrab", {
	Title = "Auto Teleport And Grab",
	Description = "",
	Default = false,
	Callback = function(p32)
		u179 = p32
	end
})
task.spawn(function()
	while true do
		if u176 or u177 then
			pcall(function()
				local Character = LocalPlayer3.Character

				if Character and Character:FindFirstChild("HumanoidRootPart") then
					local Position3 = Character.HumanoidRootPart.Position
					local v184, v185, v186 = ipairs(Players:GetPlayers())
					local v187 = geniter(v184, v185, v186)
					local v188, Character2

					while true do
						local v190 = table.pack(v187())

						if not v190[1] then
							return
						end

						v188 = v190[3]

						if v188 == LocalPlayer3 then
							continue
						end

						Character2 = v188.Character

						if Character2 then
							break
						end
					end

					local exitTo

					repeat
						local Humanoid = Character2:FindFirstChild("Humanoid")
						local HumanoidRootPart = Character2:FindFirstChild("HumanoidRootPart")

						if Humanoid and HumanoidRootPart and Humanoid.Health == 0 and (Position3 - HumanoidRootPart.Position).Magnitude <= 15 then
							if u176 then
								Interact2:FireServer("Revive", true, v188.Name)
							end

							if u177 then
								Interact2:FireServer("Carry", true, v188.Name)
							end
						end

						exitTo = nil

						while true do
							local v194 = table.pack(v187())

							if not v194[1] then
								break
							end

							v188 = v194[3]

							if v188 ~= LocalPlayer3 then
								Character2 = v188.Character

								if Character2 then
									exitTo = 1

									break
								end
							end
						end
					until exitTo ~= 1
				end
			end)
		end

		task.wait(0)
	end
end)
task.spawn(function()
	while true do
		if u178 then
			pcall(function()
				local Character = LocalPlayer3.Character

				if Character then
					if Character:FindFirstChild("HumanoidRootPart") then
						local exitTo
						local HumanoidRootPart, v198

						for _, player in ipairs(Players:GetPlayers()) do
							if player ~= LocalPlayer3 then
								local Character2 = player.Character

								if Character2 then
									local Humanoid = Character2:FindFirstChild("Humanoid")

									HumanoidRootPart = Character2:FindFirstChild("HumanoidRootPart")

									if Humanoid and HumanoidRootPart and Humanoid.Health == 0 then
										v198 = player
										exitTo = 1

										break
									end
								end
							end
						end

						if exitTo == 1 then
							Character.HumanoidRootPart.CFrame = HumanoidRootPart.CFrame * CFrame.new(1, 0, 0)
							task.wait(0.05)

							for i = 1, 3 do
								Interact2:FireServer("Revive", true, v198.Name)
								task.wait(0.05)
							end

							task.wait(0.5)
						end
					end
				end
			end)
		end

		task.wait(0.1)
	end
end)
task.spawn(function()
	while true do
		if u179 then
			pcall(function()
				local Character = LocalPlayer3.Character

				if Character then
					if Character:FindFirstChild("HumanoidRootPart") then
						local exitTo
						local HumanoidRootPart, v207

						for _, player in ipairs(Players:GetPlayers()) do
							if player ~= LocalPlayer3 then
								local Character2 = player.Character

								if Character2 then
									local Humanoid = Character2:FindFirstChild("Humanoid")

									HumanoidRootPart = Character2:FindFirstChild("HumanoidRootPart")

									if Humanoid and HumanoidRootPart then
										if Humanoid.Health == 0 then
											v207 = player
											exitTo = 1

											break
										end
									end
								end
							end
						end

						if exitTo == 1 then
							Character.HumanoidRootPart.CFrame = HumanoidRootPart.CFrame * CFrame.new(1, 0, 0)
							task.wait(0.05)

							for i = 1, 3 do
								Interact2:FireServer("Carry", true, v207.Name)
								task.wait(0.05)
							end

							task.wait(0.5)
						end
					end
				end
			end)
		end

		task.wait(0.1)
	end
end)
t1.Main:AddSection("Auto Escape From Bots")

local u213 = false
local connection6
local n8 = 0
local n9 = 0
local t11 = {
	Value = 10
}
local t12 = {
	Value = 20
}

IsPositionValid = function(p33)
	if not (math.abs(p33.X) > 10000 or math.abs(p33.Y) > 10000) then
		if not (math.abs(p33.Z) > 10000) then
			local v219 = p33 + Vector3.new(0, 5, 0)
			local vector3 = Vector3.new(0, -100, 0)
			local raycastParams = RaycastParams.new()

			raycastParams.FilterType = Enum.RaycastFilterType.Exclude
			raycastParams.FilterDescendantsInstances = { Players.LocalPlayer.Character }

			return workspace:Raycast(v219, vector3, raycastParams) ~= nil
		end
	end

	return false
end
EscapeFromBot = function(p34, p35, p36)
	local Character = Players.LocalPlayer.Character
	local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
	local Humanoid = Character and Character:FindFirstChild("Humanoid")

	if not HumanoidRootPart or not Humanoid then
		return
	end

	local Unit = (p34 - p35).Unit
	local v226 = p34 + Unit * p36
	local vector3 = Vector3.new(v226.X, p34.Y, v226.Z)

	if not IsPositionValid(vector3) then
		local t13 = {
			Vector3.new(Unit.X, 0, 0).Unit,
			Vector3.new(0, 0, Unit.Z).Unit,
			Vector3.new(-Unit.Z, 0, Unit.X).Unit,
			Vector3.new(Unit.Z, 0, -Unit.X).Unit
		}

		for _, v in ipairs(t13) do
			local v231 = p34 + v * p36
			local vector32 = Vector3.new(v231.X, p34.Y, v231.Z)

			if IsPositionValid(vector32) then
				vector3 = vector32

				break
			end
		end

		if not IsPositionValid(vector3) then
			return
		end
	end

	TweenService:Create(HumanoidRootPart, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		CFrame = CFrame.new(vector3) * CFrame.Angles(0, math.atan2(Unit.X, Unit.Z), 0)
	}):Play()
end
t1.Main:AddSlider("EscapeRadius", {
	Title = "Escape Radius",
	Description = "",
	Default = 10,
	Min = 5,
	Max = 30,
	Rounding = 0,
	Callback = function(p37)
		t11.Value = p37
	end
})
t1.Main:AddSlider("EscapeDistance", {
	Title = "Escape Distance",
	Description = "",
	Default = 20,
	Min = 10,
	Max = 50,
	Rounding = 0,
	Callback = function(p38)
		t12.Value = p38
	end
})
t1.Main:AddToggle("AutoEscape", {
	Title = "Auto Escape",
	Description = "",
	Default = false,
	Callback = function(p39)
		u213 = p39

		if p39 then
			connection6 = RunService.Heartbeat:Connect(function()
				local now = tick()

				if now - n8 < 0.1 then
					return
				end

				n8 = now

				local LocalPlayer4 = Players.LocalPlayer
				local Character = LocalPlayer4 and LocalPlayer4.Character
				local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
				local Humanoid = Character and Character:FindFirstChild("Humanoid")

				if not HumanoidRootPart or not Humanoid then
					return
				end

				if not Humanoid.Sit then
					if Humanoid:GetState() ~= Enum.HumanoidStateType.Freefall then
						local Position3 = HumanoidRootPart.Position
						local Players2 = Workspace:FindFirstChild("Game") and Workspace.Game:FindFirstChild("Players")

						if not Players2 then
							return
						end

						local v240, v241, v242 = ipairs(Players2:GetChildren())
						local v243 = geniter(v240, v241, v242)
						local v244 = table.pack(v243())

						if v244[1] then
							local v245 = v244[3]

							while true do
								if v245:IsA("Model") and v245:FindFirstChild("Hitbox") and (Position3 - v245.Hitbox.Position).Magnitude <= t11.Value then
									if now - n9 >= 0.5 then
										EscapeFromBot(Position3, v245.Hitbox.Position, t12.Value)
										n9 = now

										break
									else
										local v246 = table.pack(v243())

										if v246[1] then
											v245 = v246[3]

											continue
										end
									end

									break
								end

								local v247 = table.pack(v243())

								if not v247[1] then
									break
								end

								v245 = v247[3]
							end
						end

						return
					end
				end
			end)
		elseif connection6 then
			connection6:Disconnect()
			connection6 = nil
		end
	end
})
t1.Teleport:AddSection("Teleport To Player")

local u248

local function v249()
	local t14 = {}
	local v251, v252, v253 = ipairs(Players:GetPlayers())
	local v254 = geniter(v251, v252, v253)
	local exitTo
	local v256

	repeat
		local v257 = table.pack(v254())

		if not v257[1] then
			exitTo = 1

			break
		end

		v256 = v257[3]
	until v256 ~= LocalPlayer

	if exitTo ~= 1 then
		local exitTo2

		repeat
			table.insert(t14, v256.Name)
			exitTo2 = nil

			while true do
				local v259 = table.pack(v254())

				if not v259[1] then
					break
				end

				v256 = v259[3]

				if v256 ~= LocalPlayer then
					exitTo2 = 1

					break
				end
			end
		until exitTo2 ~= 1
	end

	table.sort(t14)

	return #t14 > 0 and t14 or { "None" }
end
local function v260(p40, p41)
	if not p40 then
		return
	end

	local HumanoidRootPart = p40:FindFirstChild("HumanoidRootPart")

	if HumanoidRootPart then
		HumanoidRootPart.CFrame = p41
	end
end

local PlayerDropdown = t1.Teleport:AddDropdown("PlayerDropdown", {
	Title = "Select Player",
	Values = v249(),
	Multi = false,
	Default = "None",
	Callback = function(p42)
		u248 = p42 ~= "None" and p42 or nil
	end
})

t1.Teleport:AddButton({
	Title = "Teleport",
	Callback = function()
		if not u248 then
			Fluent:Notify({
				Title = "Teleport Failed",
				Content = "No player selected.",
				Duration = 5
			})

			return
		end

		local v263 = Players:FindFirstChild(u248)

		if v263 and v263.Character then
			if v263.Character:FindFirstChild("HumanoidRootPart") then
				v260(LocalPlayer.Character, v263.Character.HumanoidRootPart.CFrame)
				Fluent:Notify({
					Title = "Teleport Successful",
					Content = "You teleported to " .. u248,
					Duration = 5
				})
			else
				Fluent:Notify({
					Title = "Teleport Failed",
					Content = "Target player not found or not loaded.",
					Duration = 5
				})
			end
		else
			Fluent:Notify({
				Title = "Teleport Failed",
				Content = "Target player not found or not loaded.",
				Duration = 5
			})

			return
		end
	end
})
t1.Teleport:AddButton({
	Title = "Refresh",
	Callback = function()
		local v264 = v249()

		PlayerDropdown:SetValues(v264)
		u248 = #v264 > 0 and v264[1] ~= "None" and v264[1] or nil
		Fluent:Notify({
			Title = "Player List Updated",
			Content = "Player list has been refreshed.",
			Duration = 5
		})
	end
})
t1.Autofarm:AddToggle("AutoFarmSummerEventToggle", {
	Title = "Auto Farm Summer Event",
	Description = "",
	Default = false,
	Callback = function(p43)
		AutoFarmSummerEvent = p43

		if p43 then
			task.spawn(function()
				local Tickets = Game.Workspace.Game.Effects.Tickets
				local connection7

				connection7 = RunService.Heartbeat:Connect(function()
					if not AutoFarmSummerEvent or not LocalPlayer.Character then
						connection7:Disconnect()

						return
					end

					local HumanoidRootPart = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
					local Humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")

					if not HumanoidRootPart or not Humanoid or Humanoid.Health <= 0 then
						return
					end

					for _, child in pairs(Tickets:GetChildren()) do
						if AutoFarmSummerEvent and child.Name == "Visual" and child.PrimaryPart then
							HumanoidRootPart.CFrame = child.PrimaryPart.CFrame
							task.wait(0.02)
						end
					end
				end)
			end)
		end
	end
})
t1.Weather:AddSection("Vision")
t1.Weather:AddToggle("MyToggle", {
	Title = "Full Bright",
	Description = "",
	Default = false,
	Callback = function(p44)
		if not _G.FullBrightExecuted then
			_G.FullBrightExecuted = true
			_G.FullBrightEnabled = false
			_G.NormalLightingSettings = {
				Brightness = Lighting.Brightness,
				ClockTime = Lighting.ClockTime,
				FogEnd = Lighting.FogEnd,
				GlobalShadows = Lighting.GlobalShadows,
				Ambient = Lighting.Ambient
			}
		end

		if p44 then
			_G.FullBrightEnabled = true
			Lighting.Brightness = 1
			Lighting.ClockTime = 12
			Lighting.FogEnd = 786543
			Lighting.GlobalShadows = false
			Lighting.Ambient = Color3.fromRGB(178, 178, 178)
		else
			_G.FullBrightEnabled = false
			Lighting.Brightness = _G.NormalLightingSettings.Brightness
			Lighting.ClockTime = _G.NormalLightingSettings.ClockTime
			Lighting.FogEnd = _G.NormalLightingSettings.FogEnd
			Lighting.GlobalShadows = _G.NormalLightingSettings.GlobalShadows
			Lighting.Ambient = _G.NormalLightingSettings.Ambient
		end
	end
})
WeatherSection = {}
WeatherSection.defaults = {
	FogEnd = Lighting.FogEnd,
	FogStart = Lighting.FogStart,
	ClockTime = Lighting.ClockTime,
	Brightness = Lighting.Brightness,
	GlobalShadows = Lighting.GlobalShadows
}
t1.Weather:AddToggle("RemoveFog", {
	Title = "Remove Fog",
	Description = "",
	Default = false,
	Callback = function(p45)
		if p45 then
			Lighting.FogEnd = 100000
			Lighting.FogStart = 0
			Lighting.ClockTime = 14
			Lighting.Brightness = 2
			Lighting.GlobalShadows = false
		else
			Lighting.FogEnd = WeatherSection.defaults.FogEnd
			Lighting.FogStart = WeatherSection.defaults.FogStart
			Lighting.ClockTime = WeatherSection.defaults.ClockTime
			Lighting.Brightness = WeatherSection.defaults.Brightness
			Lighting.GlobalShadows = WeatherSection.defaults.GlobalShadows
		end
	end
})
t1.Weather:AddButton({
	Title = "Remove Sky",
	Description = "",
	Callback = function()
		sky = Lighting:FindFirstChild("Sky")

		if sky then
			sky:Destroy()
		end
	end
})