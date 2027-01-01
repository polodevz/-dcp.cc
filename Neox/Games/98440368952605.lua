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
local VirtualUser = game:GetService("VirtualUser")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

local function v12()
	local ok, result = pcall(function()
		return getgenv()
	end)
	local _G_ = ok and type(result) == "table" and result or _G

	return _G_
end

local v16 = v12()

if type(v16.NEOX_PHONKCHESS_Unload) == "function" then
	pcall(v16.NEOX_PHONKCHESS_Unload)
end

local function v17()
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

local v25 = v17()

if not v25 then
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = "NEOX HUB",
			Text = "Could not download the UI. Check your internet and run the script again.",
			Duration = 10
		})
	end)

	return
end

local t2 = {
	alive = true,
	tried = {},
	startClock = os.clock(),
	games = 0,
	wins = 0,
	losses = 0,
	draws = 0,
	botWins = 0,
	ratedWins = 0,
	movesPlayed = 0,
	rolls = 0,
	crafts = 0,
	coinsStart = nil,
	eloStart = nil,
	lastResult = nil,
	streak = 0,
	bestStreak = 0,
	history = {}
}
local t3 = {
	autoPlayBot = false,
	autoPlayPlayers = false,
	strength = nil,
	thinkTime = 1.5,
	delayMin = 0.3,
	delayMax = 1.2,
	mistakes = 0,
	hintBest = false,
	hintOpponent = false,
	hintEval = false,
	hintPanel = false,
	hintThreats = false,
	autoBot = false,
	botTier = nil,
	botColor = nil,
	gameGap = 3,
	stopAfter = 0,
	autoRated = false,
	ratedMode = nil,
	autoAccept = false,
	autoDecline = false,
	autoRoll = false,
	rollKeep = 0,
	autoCraft = false,
	craftSlots = {},
	antiAfk = false,
	muteGame = false,
	lowCpu = false,
	fpsCap = 60,
	fpsOn = false,
	webhookUrl = "",
	hookResults = false,
	hookRolls = false,
	hookPing = false,
	coachHints = false,
	resignLost = false,
	resignAt = 8,
	fullFarm = false,
	autoExec = false,
	autoRejoin = false,
	instantMove = false,
	varyOpen = false,
	stopElo = 0,
	stopCoins = 0,
	hintTop = false,
	hookSummary = false
}
local t5 = {
	els = {},
	prem = false,
	PREMIUM = {
		AutoPlayPlayers = "autoPlayPlayers"
	},
	PREMIUM_KEYS = {}
}

for _, v in pairs(t5.PREMIUM) do
	t5.PREMIUM_KEYS[v] = true
end

t5.lockEls = {}

local function v32()
	if NEOX and NEOX.premium then
		return true
	end

	local genv = getgenv and getgenv() or _G
	local NEOX_KEY_TYPE = genv.NEOX_KEY_TYPE

	if genv.NEOX_KEY_IS_LIFETIME == true or NEOX_KEY_TYPE == "lifetime" or NEOX_KEY_TYPE == "creator" then
		return true
	end

	if NEOX_KEY_TYPE == "1month" then
		return (tonumber(genv.NEOX_KEY_EXPIRY) or 0) > os.time()
	end

	return false
end

t5.premium = function()
	return v32()
end
t5.premiumText = function()
	if not v32() then
		return "Free"
	end

	local genv = getgenv and getgenv() or _G
	local NEOX_KEY_TYPE = genv.NEOX_KEY_TYPE

	if not NEOX or NEOX.lifetime ~= true then
		if genv.NEOX_KEY_IS_LIFETIME ~= true and NEOX_KEY_TYPE ~= "lifetime" then
			if NEOX_KEY_TYPE ~= "creator" then
				local v37 = tonumber(genv.NEOX_KEY_EXPIRY) or NEOX and tonumber(NEOX.expires) or 0

				if v37 > 0 then
					return "Premium (expires " .. os.date("%b %d, %Y %H:%M", v37) .. ")"
				end

				return "Premium"
			end
		end
	end

	return "Lifetime"
end
t5.lockSync = function()
	local prem = t5.prem

	t5.prem = t5.premium() == true

	if prem and not t5.prem then
		pcall(function()
			v25:Notify("Premium", "Your Premium has run out, Premium features are locked again. Renew at neoxsoftworks.eu/getneox", "Warning", 6)
		end)
	end

	for k, lockEl in pairs(t5.lockEls) do
		if type(lockEl) == "table" and type(lockEl.SetLocked) == "function" then
			local v41 = not t5.prem

			if lockEl.Locked ~= v41 then
				pcall(lockEl.SetLocked, lockEl, v41, "Premium Only")
			end

			if v41 and lockEl.Value == true and type(lockEl.Set) == "function" then
				pcall(lockEl.Set, lockEl, false)
			end
		end

		if not t5.prem then
			local v42 = t5.PREMIUM[k]

			if v42 and t3[v42] == true then
				t3[v42] = false
			end
		end
	end
end

local function v43(p1)
	if t3[p1] ~= true then
		return false
	end

	if t5.PREMIUM_KEYS[p1] and not t5.prem then
		return false
	end

	return true
end

local t6 = {}
local t7 = {}

local function v46(p2, p3)
	local connection = p2:Connect(function(...)
		pcall(p3, ...)
	end)

	table.insert(t6, connection)

	return connection
end

local t8

t8 = {
	lines = {},
	last = {},
	add = function(p4, p5)
		local v49 = tostring(p4)

		if t8.last[p5 or "x"] == v49 then
			return
		end

		t8.last[p5 or "x"] = v49
		table.insert(t8.lines, 1, os.date("%H:%M:%S") .. "  " .. v49)

		while #t8.lines > 30 do
			table.remove(t8.lines)
		end
	end,
	text = function()
		return #t8.lines > 0 and table.concat(t8.lines, "\n") or "Nothing yet"
	end
}

local function v50(p6, p7, p8)
	if t7[p6] then
		return
	end

	local t9 = {}

	t7[p6] = t9
	task.spawn(function()
		while t2.alive and t7[p6] == t9 do
			local ok, result = pcall(p8)

			if not ok then
				t8.add("Error in " .. p6 .. ": " .. tostring(result):gsub("^.-:%d+: ", ""), "err:" .. p6)
			end

			if t7[p6] ~= t9 then
				break
			end

			task.wait(p7 and p7 > 0 and p7 or nil)
		end
	end)
end
local function v54(p9, p10, p11)
	pcall(function()
		v25:Notify(p9, p10, p11 or "Info", 4)
	end)
end

t5.premiumNote = function(p12)
	v54("Premium Only", tostring(p12) .. " is for Premium users. Get Premium at neoxsoftworks.eu/getneox", "Warning")
end

local function v55(p13, p14)
	local v56 = t2.tried[p13]

	if v56 then
		if os.clock() < v56 then
			return true
		end
	end

	if p14 then
		t2.tried[p13] = os.clock() + p14
	end

	return false
end
local function v57(p15, p16)
	t2.tried[p15] = os.clock() + p16
end
local function v58(p17, p18)
	local v59 = tonumber(p17)

	if v59 ~= nil and v59 == v59 then
		return v59
	end

	return p18 or 0
end
local function v60(p19)
	local v61 = tonumber(p19) or 0

	if v61 ~= v61 or math.huge <= v61 then
		return "?"
	end

	local v62 = math.max(math.floor(v61), 0)
	local v63 = v62 // 3600
	local v64 = v62 % 3600 // 60
	local v65 = v62 % 60

	if v63 > 0 then
		return string.format("%dh %02dm", v63, v64)
	end

	return string.format("%dm %02ds", v64, v65)
end
local function v66(p20)
	local v67 = tonumber(p20) or 0
	local t10 = {
		"",
		"K",
		"M",
		"B",
		"T"
	}
	local n1 = 1

	while math.abs(v67) >= 1000 and n1 < #t10 do
		v67 /= 1000
		n1 += 1
	end

	if n1 == 1 then
		return tostring(math.floor(v67 + 0.5))
	end

	return string.format("%.2f", v67):gsub("%.?0+$", "") .. t10[n1]
end
local function v70(p21)
	local t11 = {}

	if type(p21) == "table" then
		for k, v in pairs(p21) do
			if type(k) == "number" and type(v) == "string" then
				table.insert(t11, v)
			elseif type(k) == "string" and v then
				table.insert(t11, k)
			end
		end
	elseif type(p21) == "string" then
		for match in p21:gmatch("[^,]+") do
			table.insert(t11, match)
		end
	end

	return t11
end
local function v75(p22)
	local t12 = {}

	for _, v in ipairs(v70(p22)) do
		t12[v] = true
	end

	return t12
end
local function v79(p23)
	table.sort(p23, function(p24, p25)
		return tostring(p24):lower() < tostring(p25):lower()
	end)

	return p23
end
local function v80()
	local t14 = {
		33,
		31,
		18,
		14,
		-33,
		-31,
		-18,
		-14
	}
	local t15 = {
		1,
		-1,
		16,
		-16,
		17,
		15,
		-17,
		-15
	}
	local t16 = {
		17,
		15,
		-17,
		-15
	}
	local t17 = {
		1,
		-1,
		16,
		-16
	}
	local t18 = {
		1,
		-1,
		16,
		-16,
		17,
		15,
		-17,
		-15
	}
	local t19 = {
		100,
		320,
		330,
		500,
		900,
		0
	}
	local t20 = {
		82,
		337,
		365,
		477,
		1025,
		0
	}
	local t21 = {
		94,
		281,
		297,
		512,
		936,
		0
	}
	local t22 = {
		0,
		1,
		1,
		2,
		4,
		0
	}
	local t23 = {
		{
			0,
			0,
			0,
			0,
			0,
			0,
			0,
			0,
			98,
			134,
			61,
			95,
			68,
			126,
			34,
			-11,
			-6,
			7,
			26,
			31,
			65,
			56,
			25,
			-20,
			-14,
			13,
			6,
			21,
			23,
			12,
			17,
			-23,
			-27,
			-2,
			-5,
			12,
			17,
			6,
			10,
			-25,
			-26,
			-4,
			-4,
			-10,
			3,
			3,
			33,
			-12,
			-35,
			-1,
			-20,
			-23,
			-15,
			24,
			38,
			-22,
			0,
			0,
			0,
			0,
			0,
			0,
			0,
			0
		},
		{
			-167,
			-89,
			-34,
			-49,
			61,
			-97,
			-15,
			-107,
			-73,
			-41,
			72,
			36,
			23,
			62,
			7,
			-17,
			-47,
			60,
			37,
			65,
			84,
			129,
			73,
			44,
			-9,
			17,
			19,
			53,
			37,
			69,
			18,
			22,
			-13,
			4,
			16,
			13,
			28,
			19,
			21,
			-8,
			-23,
			-9,
			12,
			10,
			19,
			17,
			25,
			-16,
			-29,
			-53,
			-12,
			-3,
			-1,
			18,
			-14,
			-19,
			-105,
			-21,
			-58,
			-33,
			-17,
			-28,
			-19,
			-23
		},
		{
			-29,
			4,
			-82,
			-37,
			-25,
			-42,
			7,
			-8,
			-26,
			16,
			-18,
			-13,
			30,
			59,
			18,
			-47,
			-16,
			37,
			43,
			40,
			35,
			50,
			37,
			-2,
			-4,
			5,
			19,
			50,
			37,
			37,
			7,
			-2,
			-6,
			13,
			13,
			26,
			34,
			12,
			10,
			4,
			0,
			15,
			15,
			15,
			14,
			27,
			18,
			10,
			4,
			15,
			16,
			0,
			7,
			21,
			33,
			1,
			-33,
			-3,
			-14,
			-21,
			-13,
			-12,
			-39,
			-21
		},
		{
			32,
			42,
			32,
			51,
			63,
			9,
			31,
			43,
			27,
			32,
			58,
			62,
			80,
			67,
			26,
			44,
			-5,
			19,
			26,
			36,
			17,
			45,
			61,
			16,
			-24,
			-11,
			7,
			26,
			24,
			35,
			-8,
			-20,
			-36,
			-26,
			-12,
			-1,
			9,
			-7,
			6,
			-23,
			-45,
			-25,
			-16,
			-17,
			3,
			0,
			-5,
			-33,
			-44,
			-16,
			-20,
			-9,
			-1,
			11,
			-6,
			-71,
			-19,
			-13,
			1,
			17,
			16,
			7,
			-37,
			-26
		},
		{
			-28,
			0,
			29,
			12,
			59,
			44,
			43,
			45,
			-24,
			-39,
			-5,
			1,
			-16,
			57,
			28,
			54,
			-13,
			-17,
			7,
			8,
			29,
			56,
			47,
			57,
			-27,
			-27,
			-16,
			-16,
			-1,
			17,
			-2,
			1,
			-9,
			-26,
			-9,
			-10,
			-2,
			-4,
			3,
			-3,
			-14,
			2,
			-11,
			-2,
			-5,
			2,
			14,
			5,
			-35,
			-8,
			11,
			2,
			8,
			15,
			-3,
			1,
			-1,
			-18,
			-9,
			10,
			-15,
			-25,
			-31,
			-50
		},
		{
			-65,
			23,
			16,
			-15,
			-56,
			-34,
			2,
			13,
			29,
			-1,
			-20,
			-7,
			-8,
			-4,
			-38,
			-29,
			-9,
			24,
			2,
			-16,
			-20,
			6,
			22,
			-22,
			-17,
			-20,
			-12,
			-27,
			-30,
			-25,
			-14,
			-36,
			-49,
			-1,
			-27,
			-39,
			-46,
			-44,
			-33,
			-51,
			-14,
			-14,
			-22,
			-46,
			-44,
			-30,
			-15,
			-27,
			1,
			7,
			-8,
			-64,
			-43,
			-16,
			9,
			8,
			-15,
			36,
			12,
			-54,
			8,
			-28,
			24,
			14
		}
	}
	local t24 = {
		{
			0,
			0,
			0,
			0,
			0,
			0,
			0,
			0,
			178,
			173,
			158,
			134,
			147,
			132,
			165,
			187,
			94,
			100,
			85,
			67,
			56,
			53,
			82,
			84,
			32,
			24,
			13,
			5,
			-2,
			4,
			17,
			17,
			13,
			9,
			-3,
			-7,
			-7,
			-8,
			3,
			-1,
			4,
			7,
			-6,
			1,
			0,
			-5,
			-1,
			-8,
			13,
			8,
			8,
			10,
			13,
			0,
			2,
			-7,
			0,
			0,
			0,
			0,
			0,
			0,
			0,
			0
		},
		{
			-58,
			-38,
			-13,
			-28,
			-31,
			-27,
			-63,
			-99,
			-25,
			-8,
			-25,
			-2,
			-9,
			-25,
			-24,
			-52,
			-24,
			-20,
			10,
			9,
			-1,
			-9,
			-19,
			-41,
			-17,
			3,
			22,
			22,
			22,
			11,
			8,
			-18,
			-18,
			-6,
			16,
			25,
			16,
			17,
			4,
			-18,
			-23,
			-3,
			-1,
			15,
			10,
			-3,
			-20,
			-22,
			-42,
			-20,
			-10,
			-5,
			-2,
			-20,
			-23,
			-44,
			-29,
			-51,
			-23,
			-15,
			-22,
			-18,
			-50,
			-64
		},
		{
			-14,
			-21,
			-11,
			-8,
			-7,
			-9,
			-17,
			-24,
			-8,
			-4,
			7,
			-12,
			-3,
			-13,
			-4,
			-14,
			2,
			-8,
			0,
			-1,
			-2,
			6,
			0,
			4,
			-3,
			9,
			12,
			9,
			14,
			10,
			3,
			2,
			-6,
			3,
			13,
			19,
			7,
			10,
			-3,
			-9,
			-12,
			-3,
			8,
			10,
			13,
			3,
			-7,
			-15,
			-14,
			-18,
			-7,
			-1,
			4,
			-9,
			-15,
			-27,
			-23,
			-9,
			-23,
			-5,
			-9,
			-16,
			-5,
			-17
		},
		{
			13,
			10,
			18,
			15,
			12,
			12,
			8,
			5,
			11,
			13,
			13,
			11,
			-3,
			3,
			8,
			3,
			7,
			7,
			7,
			5,
			4,
			-3,
			-5,
			-3,
			4,
			3,
			13,
			1,
			2,
			1,
			-1,
			2,
			3,
			5,
			8,
			4,
			-5,
			-6,
			-8,
			-11,
			-4,
			0,
			-5,
			-1,
			-7,
			-12,
			-8,
			-16,
			-6,
			-6,
			0,
			2,
			-9,
			-9,
			-11,
			-3,
			-9,
			2,
			3,
			-1,
			-5,
			-13,
			4,
			-20
		},
		{
			-9,
			22,
			22,
			27,
			27,
			19,
			10,
			20,
			-17,
			20,
			32,
			41,
			58,
			25,
			30,
			0,
			-20,
			6,
			9,
			49,
			47,
			35,
			19,
			9,
			3,
			22,
			24,
			45,
			57,
			40,
			57,
			36,
			-18,
			28,
			19,
			47,
			31,
			34,
			39,
			23,
			-16,
			-27,
			15,
			6,
			9,
			17,
			10,
			5,
			-22,
			-23,
			-30,
			-16,
			-16,
			-23,
			-36,
			-32,
			-33,
			-28,
			-22,
			-43,
			-5,
			-32,
			-20,
			-41
		},
		{
			-74,
			-35,
			-18,
			-18,
			-11,
			15,
			4,
			-17,
			-12,
			17,
			14,
			17,
			17,
			38,
			23,
			11,
			10,
			17,
			23,
			15,
			20,
			45,
			44,
			13,
			-8,
			22,
			24,
			27,
			26,
			33,
			26,
			3,
			-18,
			-4,
			21,
			24,
			27,
			23,
			9,
			-11,
			-19,
			-3,
			11,
			21,
			23,
			16,
			7,
			-9,
			-27,
			-11,
			4,
			13,
			14,
			4,
			-5,
			-17,
			-53,
			-34,
			-21,
			-11,
			-28,
			-14,
			-24,
			-43
		}
	}
	local t25 = {}
	local t26 = {}
	local t27 = {}
	local t28 = {}

	for i = 1, 6 do
		t25[i] = {}
		t26[i] = {}
		t27[i] = {}
		t28[i] = {}

		for i2 = 0, 7 do
			for i3 = 0, 7 do
				local v100 = i2 * 16 + i3
				local v101 = (7 - i2) * 8 + i3 + 1
				local v102 = i2 * 8 + i3 + 1

				t25[i][v100] = t20[i] + t23[i][v101]
				t26[i][v100] = t21[i] + t24[i][v101]
				t27[i][v100] = t20[i] + t23[i][v102]
				t28[i][v100] = t21[i] + t24[i][v102]
			end
		end
	end

	local n2 = 1070372

	local function v104()
		n2 = (n2 * 1103515245 + 12345) % 2147483648
		n2 = (n2 * 1103515245 + 12345) % 2147483648

		return bit32.bxor(n2, bit32.lshift(bit32.band(n2, 65535), 16))
	end

	local t29 = {}

	for i = -6, 6 do
		t29[i] = {}

		for i2 = 0, 127 do
			t29[i][i2] = v104()
		end
	end

	local v108 = v104()
	local t30 = {}

	for i = 0, 15 do
		t30[i] = v104()
	end

	local t31 = {}

	for i = 0, 7 do
		t31[i] = v104()
	end

	local t32 = {}

	for i = 0, 127 do
		t32[i] = 15
	end

	t32[0] = 13
	t32[7] = 14
	t32[4] = 12
	t32[112] = 7
	t32[119] = 11
	t32[116] = 3

	local t33 = {}

	for i = 0, 127 do
		t33[i] = 0
	end

	local n3 = 1
	local n4 = 0
	local n5 = -1
	local n6 = 0
	local n7 = 4
	local n8 = 116
	local n9 = 0
	local t34 = {}
	local t35 = {}
	local t36 = {}
	local t37 = {}
	local t38 = {}
	local t39 = {}
	local n10 = 0
	local t40 = {}
	local n11 = 0
	local t41 = {}
	local t42 = {}
	local t43 = {}
	local t44 = {}
	local t45 = {}
	local t46 = {}
	local t47 = {}
	local t48 = {}
	local n12 = 0
	local u142 = false
	local n13 = 0
	local n14 = 0
	local yield
	local stop
	local n15 = 0

	local function sqName(p26)
		return string.char(97 + bit32.band(p26, 7)) .. tostring(bit32.rshift(p26, 4) + 1)
	end

	local t13 = {
		sqName = sqName
	}

	local function sqFrom(p27)
		if type(p27) ~= "string" or #p27 ~= 2 then
			return nil
		end

		local v150 = p27:byte(1) - 97
		local v151 = p27:byte(2) - 49

		if not (v150 < 0) then
			if not (v150 > 7) then
				if not (v151 < 0) and not (v151 > 7) then
					return v151 * 16 + v150
				end
			end
		end

		return nil
	end

	t13.sqFrom = sqFrom

	local t49 = {
		p = 1,
		n = 2,
		b = 3,
		r = 4,
		q = 5,
		k = 6
	}
	local t50 = {
		[2] = "n",
		[3] = "b",
		[4] = "r",
		[5] = "q"
	}

	local function v154()
		local n16 = 0

		for i = 0, 127 do
			if bit32.band(i, 136) == 0 and t33[i] ~= 0 then
				n16 = bit32.bxor(n16, t29[t33[i]][i])
			end
		end

		if n3 == -1 then
			n16 = bit32.bxor(n16, v108)
		end

		local v157 = bit32.bxor(n16, t30[n4])

		if n5 >= 0 then
			v157 = bit32.bxor(v157, t31[bit32.band(n5, 7)])
		end

		return v157
	end

	t13.load = function(p28)
		for i = 0, 127 do
			t33[i] = 0
		end

		n7 = -1
		n8 = -1

		local pos = p28.pos or {}

		for k, v in pairs(pos) do
			local v162 = sqFrom(k)

			if v162 and type(v) == "string" and #v >= 2 then
				local v163 = t49[v:sub(2, 2)]

				if v163 then
					local v164 = v:sub(1, 1) == "w" and v163 or -v163

					t33[v162] = v164

					if v164 == 6 then
						n7 = v162
					elseif v164 == -6 then
						n8 = v162
					end
				end
			end
		end

		n3 = p28.side == "b" and -1 or 1
		n4 = 0

		local v165 = tostring(p28.rights or "")

		if v165:find("K", 1, true) then
			n4 += 1
		end

		if v165:find("Q", 1, true) then
			n4 += 2
		end

		if v165:find("k", 1, true) then
			n4 += 4
		end

		if v165:find("q", 1, true) then
			n4 += 8
		end

		n5 = sqFrom(p28.ep) or -1
		n6 = tonumber(p28.half) or 0
		n10 = 0
		n9 = v154()

		return n7 >= 0 and n8 >= 0
	end

	local function attacked(p29, p30)
		if p30 == 1 then
			local v167 = p29 - 15
			local v168 = p29 - 17

			if bit32.band(v167, 136) == 0 and t33[v167] == 1 then
				return true
			end

			if bit32.band(v168, 136) == 0 and t33[v168] == 1 then
				return true
			end
		else
			local v169 = p29 + 15
			local v170 = p29 + 17

			if bit32.band(v169, 136) == 0 and t33[v169] == -1 then
				return true
			end

			if bit32.band(v170, 136) == 0 and t33[v170] == -1 then
				return true
			end
		end

		local v171 = 2 * p30
		local v172 = 6 * p30
		local v173 = 3 * p30
		local v174 = 4 * p30
		local v175 = 5 * p30

		for i = 1, 8 do
			local v177 = p29 + t14[i]

			if bit32.band(v177, 136) == 0 and t33[v177] == v171 then
				return true
			end

			local v178 = p29 + t15[i]

			if bit32.band(v178, 136) == 0 and t33[v178] == v172 then
				return true
			end
		end

		local v179, v180

		for i = 1, 4 do
			local v182 = t16[i]
			local v183 = p29 + v182
			local exitTo

			while true do
				if bit32.band(v183, 136) == 0 then
					v179 = t33[v183]

					if v179 == 0 then
						v183 += v182

						continue
					end

					break
				end

				exitTo = 1

				break
			end

			if exitTo ~= 1 and (v179 == v173 or v179 == v175) then
				return true
			end

			local v185 = t17[i]
			local v186 = p29 + v185
			local exitTo2

			while bit32.band(v186, 136) == 0 do
				v180 = t33[v186]

				if v180 == 0 then
					v186 += v185
				else
					exitTo2 = 1

					break
				end
			end

			if exitTo2 == 1 then
				if v180 == v174 or v180 == v175 then
					return true
				end
			end
		end

		return false
	end

	t13.attacked = attacked

	local function v188(p31)
		return attacked(p31 == 1 and n7 or n8, -p31)
	end
	local function v189(p32, p33, p34, p35)
		return p32 + p33 * 128 + p34 * 16384 + p35 * 131072
	end
	local function v190(p36, p37)
		local n17 = 0
		local v192 = n3

		for i = 0, 119 do
			if bit32.band(i, 136) == 0 then
				local v194 = t33[i]

				if v194 ~= 0 then
					if v194 > 0 == (v192 > 0) then
						local v195 = v194 * v192

						if v195 == 1 then
							local v196 = 16 * v192
							local v197 = i + v196
							local v198 = bit32.rshift(i, 4)
							local v199 = v192 == 1 and 6 or 1
							local v200 = v192 == 1 and 1 or 6

							if bit32.band(v197, 136) == 0 and t33[v197] == 0 then
								if v198 == v199 then
									for i2 = 5, 2, -1 do
										n17 += 1
										p36[n17] = v189(i, v197, i2, 0)
									end
								elseif not p37 then
									n17 += 1
									p36[n17] = v189(i, v197, 0, 0)

									if v198 == v200 then
										local v202 = v197 + v196

										if t33[v202] == 0 then
											n17 += 1
											p36[n17] = v189(i, v202, 0, 8)
										end
									end
								end
							end

							for i2 = 1, 2 do
								local v204 = i + v196 + (i2 == 1 and 1 or -1)

								if bit32.band(v204, 136) == 0 then
									local v205 = t33[v204]

									if v205 == 0 or v205 > 0 == (v192 > 0) then
										if v204 == n5 then
											n17 += 1
											p36[n17] = v189(i, v204, 0, 3)
										end
									elseif v198 == v199 then
										for i3 = 5, 2, -1 do
											n17 += 1
											p36[n17] = v189(i, v204, i3, 1)
										end
									else
										n17 += 1
										p36[n17] = v189(i, v204, 0, 1)
									end
								end
							end
						elseif v195 == 2 or v195 == 6 then
							local v207 = v195 == 2 and t14 or t15

							for i2 = 1, 8 do
								local v209 = i + v207[i2]

								if bit32.band(v209, 136) == 0 then
									local v210 = t33[v209]

									if v210 == 0 then
										if not p37 then
											n17 += 1
											p36[n17] = v189(i, v209, 0, 0)
										end
									elseif v210 > 0 ~= (v192 > 0) then
										n17 += 1
										p36[n17] = v189(i, v209, 0, 1)
									end
								end
							end

							if v195 == 6 and not p37 then
								if v192 == 1 and i == 4 then
									if bit32.band(n4, 1) ~= 0 and t33[5] == 0 and t33[6] == 0 then
										if t33[7] == 4 and not attacked(4, -1) and not attacked(5, -1) and not attacked(6, -1) then
											n17 += 1
											p36[n17] = v189(4, 6, 0, 4)
										end
									end

									if bit32.band(n4, 2) ~= 0 and t33[3] == 0 then
										if t33[2] == 0 and t33[1] == 0 and t33[0] == 4 and not attacked(4, -1) and not attacked(3, -1) and not attacked(2, -1) then
											n17 += 1
											p36[n17] = v189(4, 2, 0, 4)
										end
									end
								elseif v192 == -1 and i == 116 then
									if bit32.band(n4, 4) ~= 0 and t33[117] == 0 and t33[118] == 0 and t33[119] == -4 and not attacked(116, 1) and not attacked(117, 1) and not attacked(118, 1) then
										n17 += 1
										p36[n17] = v189(116, 118, 0, 4)
									end

									if bit32.band(n4, 8) ~= 0 and t33[115] == 0 and t33[114] == 0 and t33[113] == 0 and t33[112] == -4 and not attacked(116, 1) and not attacked(115, 1) and not attacked(114, 1) then
										n17 += 1
										p36[n17] = v189(116, 114, 0, 4)
									end
								end
							end
						else
							local v211 = v195 == 3 and t16 or v195 == 4 and t17 or t18

							for i2 = 1, #v211 do
								local v213 = v211[i2]
								local v214 = i + v213

								while bit32.band(v214, 136) == 0 do
									local v215 = t33[v214]

									if v215 ~= 0 then
										if v215 > 0 ~= (v192 > 0) then
											n17 += 1
											p36[n17] = v189(i, v214, 0, 1)
										end

										break
									end

									if not p37 then
										n17 += 1
										p36[n17] = v189(i, v214, 0, 0)
									end

									v214 += v213
								end
							end
						end
					end
				end
			end
		end

		return n17
	end
	local function v216(p38)
		local v217 = bit32.band(p38, 127)
		local v218 = bit32.band(bit32.rshift(p38, 7), 127)
		local v219 = bit32.band(bit32.rshift(p38, 14), 7)
		local v220 = bit32.rshift(p38, 17)
		local v221 = t33[v217]
		local v222 = t33[v218]

		n10 += 1

		local v223 = n10
		local v224 = n10
		local v225 = n10
		local v226 = n10
		local v227 = n10
		local v228 = n4
		local v229 = n5
		local v230 = n6
		local v231 = n9

		t34[n10] = v222
		t35[v223] = v228
		t36[v224] = v229
		t37[v225] = v230
		t38[v226] = v231
		t39[v227] = p38

		local v232 = bit32.bxor(n9, t30[n4])

		if n5 >= 0 then
			v232 = bit32.bxor(v232, t31[bit32.band(n5, 7)])
		end

		if v220 == 3 then
			local v233 = v218 - 16 * n3

			v222 = t33[v233]
			t34[n10] = v222
			t33[v233] = 0
			v232 = bit32.bxor(v232, t29[v222][v233])
		elseif v222 ~= 0 then
			v232 = bit32.bxor(v232, t29[v222][v218])
		end

		t33[v217] = 0

		local v234 = bit32.bxor(v232, t29[v221][v217])
		local v235 = v221

		if v219 > 0 then
			v235 = v219 * n3
		end

		t33[v218] = v235

		local v236 = bit32.bxor(v234, t29[v235][v218])

		if v220 == 4 then
			local bxor, v238, v239

			if v218 == 6 then
				local v240 = t33[7]

				t33[7] = 0
				t33[5] = v240
				bxor = bit32.bxor
				v238 = bit32.bxor(v236, t29[v240][7])
				v239 = t29[v240][5]
			elseif v218 == 2 then
				local v241 = t33[0]

				t33[0] = 0
				t33[3] = v241
				bxor = bit32.bxor
				v238 = bit32.bxor(v236, t29[v241][0])
				v239 = t29[v241][3]
			elseif v218 == 118 then
				local v242 = t33[119]

				t33[119] = 0
				t33[117] = v242
				bxor = bit32.bxor
				v238 = bit32.bxor(v236, t29[v242][119])
				v239 = t29[v242][117]
			else
				local v243 = t33[112]

				t33[112] = 0
				t33[115] = v243
				bxor = bit32.bxor
				v238 = bit32.bxor(v236, t29[v243][112])
				v239 = t29[v243][115]
			end

			v236 = bxor(v238, v239)
		end

		if v221 == 6 then
			n7 = v218
		elseif v221 == -6 then
			n8 = v218
		end

		n4 = bit32.band(n4, bit32.band(t32[v217], t32[v218]))

		local v244 = bit32.bxor(v236, t30[n4])

		if v220 == 8 then
			n5 = v217 + 16 * n3
			v244 = bit32.bxor(v244, t31[bit32.band(n5, 7)])
		else
			n5 = -1
		end

		if v221 == 1 or v221 == -1 or v222 ~= 0 then
			n6 = 0
		else
			n6 += 1
		end

		n3 = -n3

		local v245 = bit32.bxor(v244, v108)

		n9 = v245
		n11 += 1
		t40[n11] = v245
	end
	local function v246()
		local v247 = t39[n10]
		local v248 = bit32.band(v247, 127)
		local v249 = bit32.band(bit32.rshift(v247, 7), 127)
		local v250 = bit32.band(bit32.rshift(v247, 14), 7)
		local v251 = bit32.rshift(v247, 17)

		n3 = -n3

		local v252 = t33[v249]

		if v250 > 0 then
			v252 = n3
		end

		t33[v248] = v252

		if v251 == 3 then
			t33[v249] = 0
			t33[v249 - 16 * n3] = t34[n10]
		else
			t33[v249] = t34[n10]
		end

		if v251 == 4 then
			local n18, n19

			if v249 == 6 then
				n18 = 7
				n19 = 5
			elseif v249 == 2 then
				n18 = 0
				n19 = 3
			elseif v249 == 118 then
				n18 = 119
				n19 = 117
			else
				n18 = 112
				n19 = 115
			end

			t33[n18] = t33[n19]
			t33[n19] = 0
		end

		if v252 == 6 then
			n7 = v248
		elseif v252 == -6 then
			n8 = v248
		end

		local v255 = t36[n10]
		local v256 = t37[n10]
		local v257 = t38[n10]

		n4 = t35[n10]
		n5 = v255
		n6 = v256
		n9 = v257
		n10 -= 1
		n11 -= 1
	end
	local function v258()
		n10 += 1

		local v259 = n10
		local v260 = n10
		local v261 = n10
		local v262 = n10
		local v263 = n10
		local v264 = n4
		local v265 = n5
		local v266 = n6
		local v267 = n9

		t34[n10] = 0
		t35[v259] = v264
		t36[v260] = v265
		t37[v261] = v266
		t38[v262] = v267
		t39[v263] = 0

		local v268 = n9

		if n5 >= 0 then
			v268 = bit32.bxor(v268, t31[bit32.band(n5, 7)])
		end

		n5 = -1
		n3 = -n3
		n9 = bit32.bxor(v268, v108)
		n11 += 1
		t40[n11] = n9
	end
	local function v269()
		n3 = -n3

		local v270 = t36[n10]
		local v271 = t37[n10]
		local v272 = t38[n10]

		n4 = t35[n10]
		n5 = v270
		n6 = v271
		n9 = v272
		n10 -= 1
		n11 -= 1
	end
	local function legalMoves()
		local t51 = {}
		local t52 = {}
		local v276 = n3

		for i = 1, v190(t51, false) do
			v216(t51[i])

			if not v188(v276) then
				table.insert(t52, t51[i])
			end

			v246()
		end

		return t52
	end

	t13.legalMoves = legalMoves
	t13.perft = function(p39)
		if p39 == 0 then
			return 1
		end

		local t53 = {}
		local n20 = 0
		local v280 = n3

		for i = 1, v190(t53, false) do
			v216(t53[i])

			if not v188(v280) then
				n20 += t13.perft(p39 - 1)
			end

			v246()
		end

		return n20
	end

	local function v282()
		local n21 = 0
		local n22 = 0
		local n23 = 0
		local n24 = 0
		local n25 = 0

		for i = 0, 119 do
			if bit32.band(i, 136) == 0 then
				local v289 = t33[i]

				if v289 > 0 then
					n21 += t25[v289][i]
					n22 += t26[v289][i]
					n23 += t22[v289]

					if v289 == 3 then
						n24 += 1
					end
				elseif v289 < 0 then
					local v290 = -v289

					n21 -= t27[v290][i]
					n22 -= t28[v290][i]
					n23 += t22[v290]

					if v290 == 3 then
						n25 += 1
					end
				end
			end
		end

		if n24 >= 2 then
			n21 += 30
			n22 += 50
		end

		if n25 >= 2 then
			n21 -= 30
			n22 -= 50
		end

		if n23 > 24 then
			n23 = 24
		end

		local v291 = (n21 * n23 + n22 * (24 - n23)) / 24

		if n23 <= 6 then
			local v292 = n7
			local v293 = n8
			local v294 = bit32.band(v292, 7)
			local v295 = bit32.rshift(v292, 4)
			local v296 = bit32.band(v293, 7)
			local v297 = bit32.rshift(v293, 4)
			local v298 = math.abs(v294 - v296) + math.abs(v295 - v297)

			if v291 > 150 then
				v291 = v291 + (math.max(3 - v296, v296 - 4) + math.max(3 - v297, v297 - 4)) * 12 + (14 - v298) * 6
			elseif v291 < -150 then
				v291 = v291 - (math.max(3 - v294, v294 - 4) + math.max(3 - v295, v295 - 4)) * 12 - (14 - v298) * 6
			end
		end

		return math.floor(v291) * n3 + 10
	end

	t13.evaluate = function()
		return v282() - 10
	end

	local function v299(p40)
		for i = 0, 119 do
			if bit32.band(i, 136) == 0 then
				local v301 = t33[i] * p40

				if v301 >= 2 and v301 <= 5 then
					return true
				end
			end
		end

		return false
	end
	local function v302()
		local v303 = n9
		local v304 = n11 - n6

		if v304 < 1 then
			v304 = 1
		end

		local v305 = n11 - 2

		if not (v304 <= v305) then
			return false
		end

		while true do
			if t40[v305] ~= v303 then
				v305 -= 2

				if v304 <= v305 then
					continue
				end

				return false
			end

			break
		end

		return true
	end
	local function v306()
		local now = os.clock()

		if n13 <= now then
			u142 = true

			return
		end

		if stop and stop() then
			u142 = true

			return
		end

		if yield and now - n14 > 0.007 then
			yield()

			local now2 = os.clock()

			n13 += now2 - now
			n14 = now2
		end
	end

	local t54 = {}

	local function v310(p41, p42, p43, p44)
		local v311 = t46[p44]
		local v312 = t47[p44]

		for i = 1, p42 do
			local v314 = p41[i]
			local n26

			if v314 == p43 then
				n26 = 10000000
			else
				local v316 = bit32.rshift(v314, 17)
				local v317 = bit32.band(bit32.rshift(v314, 7), 127)
				local v318 = bit32.band(bit32.rshift(v314, 14), 7)

				if v316 == 1 or v316 == 3 then
					n26 = 1000000 + t19[v316 == 3 and 1 or math.abs(t33[v317])] * 10 - math.abs(t33[bit32.band(v314, 127)])

					if v318 > 0 then
						n26 += t19[v318]
					end
				elseif v318 > 0 then
					n26 = 900000 + t19[v318]
				elseif v314 == v311 then
					n26 = 800000
				elseif v314 == v312 then
					n26 = 790000
				else
					n26 = t48[bit32.band(v314, 16383)] or 0
				end
			end

			t54[i] = n26
		end
	end

	local t55 = {}
	local t56 = {}

	local function v321(p45, p46, p47)
		n12 += 1

		if bit32.band(n12, 1023) == 0 then
			v306()
		end

		if u142 then
			return 0
		end

		local v322 = v282()

		if p46 <= v322 then
			return v322
		end

		if p45 < v322 then
			p45 = v322
		end

		if p47 > 60 then
			return v322
		end

		local v323 = t55[p47]

		if not v323 then
			v323 = {}
			t55[p47] = v323
		end

		local v324 = v190(v323, true)

		v310(v323, v324, 0, p47)

		local v325 = t56[p47]

		if not v325 then
			v325 = {}
			t56[p47] = v325
		end

		for i = 1, v324 do
			v325[i] = t54[i]
		end

		local v327 = n3

		for i = 1, v324 do
			local v329 = i
			local v330 = v325[i]

			for i2 = i + 1, v324 do
				if v330 < v325[i2] then
					v330 = v325[i2]
					v329 = i2
				end
			end

			if v329 ~= i then
				local v332 = v323[i]

				v323[i] = v323[v329]
				v323[v329] = v332

				local v333 = v325[i]

				v325[i] = v325[v329]
				v325[v329] = v333
			end

			local v334 = v323[i]
			local v335 = bit32.band(bit32.rshift(v334, 7), 127)
			local v336 = bit32.rshift(v334, 17) == 3 and 100 or t19[math.abs(t33[v335])] or 0
			local v337 = bit32.band(bit32.rshift(v334, 14), 7)

			if v337 > 0 then
				v336 = v336 + t19[v337] - 100
			end

			if not (p45 <= v322 + v336 + 200) and not (v337 > 0) then
				continue
			end

			v216(v334)

			if v188(v327) then
				v246()

				continue
			end

			local v338 = -v321(-p46, -p45, p47 + 1)

			v246()

			if u142 then
				return 0
			end

			if not (p45 < v338) then
				continue
			end

			p45 = v338

			if p46 <= v338 then
				return v338
			end
		end

		return p45
	end

	local t57 = {}
	local t58 = {}

	local function v341(p48, p49, p50, p51, p52)
		if bit32.band(n12, 1023) == 0 then
			v306()
		end

		if u142 then
			return 0
		end

		local v342 = n3
		local v343 = v188(v342)

		if v343 then
			p48 += 1
		end

		if p48 <= 0 then
			return v321(p49, p50, p51)
		end

		n12 += 1

		if p51 > 0 then
			if n6 >= 100 or v302() then
				return 0
			end

			local v344 = -900000 + p51

			if p49 < v344 then
				p49 = v344
			end

			local v345 = 900000 - p51 - 1

			if v345 < p50 then
				p50 = v345
			end

			if p50 <= p49 then
				return p49
			end
		end

		local v346 = n9 % 262144 + 1
		local n27 = 0

		if t41[v346] == n9 then
			n27 = t45[v346] or 0

			if p51 > 0 and p48 <= t42[v346] then
				local v348 = t43[v346]

				if v348 > 899000 then
					v348 -= p51
				elseif v348 < -899000 then
					v348 += p51
				end

				local v349 = t44[v346]

				if v349 == 0 then
					return v348
				end

				if v349 == 1 and p50 <= v348 then
					return v348
				end

				if v349 == 2 and v348 <= p49 then
					return v348
				end
			end
		end

		if p52 and not v343 and p48 >= 3 and p51 > 0 and p50 < 899000 and v299(v342) and p50 <= v282() then
			v258()

			local v350 = -v341(p48 - 3, -p50, -p50 + 1, p51 + 1, false)

			v269()

			if u142 then
				return 0
			end

			if p50 <= v350 then
				return p50
			end
		end

		local v351 = t57[p51]

		if not v351 then
			v351 = {}
			t57[p51] = v351
		end

		local v352 = v190(v351, false)

		v310(v351, v352, n27, p51)

		local v353 = t58[p51]

		if not v353 then
			v353 = {}
			t58[p51] = v353
		end

		for i = 1, v352 do
			v353[i] = t54[i]
		end

		local n28 = -1000000
		local n29 = 0
		local v357 = p49
		local n30 = 0

		for i = 1, v352 do
			local v360 = i
			local v361 = v353[i]

			for i2 = i + 1, v352 do
				if v361 < v353[i2] then
					v361 = v353[i2]
					v360 = i2
				end
			end

			if v360 ~= i then
				local v363 = v351[i]

				v351[i] = v351[v360]
				v351[v360] = v363

				local v364 = v353[i]

				v353[i] = v353[v360]
				v353[v360] = v364
			end

			local v365 = v351[i]

			v216(v365)

			if v188(v342) then
				v246()

				continue
			end

			n30 += 1

			local v366 = bit32.rshift(v365, 17)
			local v367 = v366 ~= 1 and v366 ~= 3 and bit32.band(bit32.rshift(v365, 14), 7) == 0
			local v368, v369

			if n30 == 1 then
				v368 = true
				v369 = -v341(p48 - 1, -p50, -p49, p51 + 1, v368)
			else
				local n31 = 0

				if v367 and p48 >= 3 and n30 > 3 and not v343 and not v188(n3) then
					n31 = n30 > 8 and 2 or 1
				end

				v368 = p51 + 1
				v369 = -v341(p48 - 1 - n31, -p49 - 1, -p49, v368, true)

				if not u142 and p49 < v369 and (n31 > 0 or v369 < p50) then
					v368 = p51 + 1
					v369 = -v341(p48 - 1, -p50, -p49, v368, true)
				end
			end

			v246()

			if u142 then
				return 0
			end

			if n28 < v369 then
				n28 = v369
				n29 = v365

				if p51 == 0 then
					n15 = v365
				end
			end

			if not (p49 < v369) then
				continue
			end

			p49 = v369

			if not (p50 <= v369) then
				continue
			end

			if v367 then
				if t46[p51] ~= v365 then
					t47[p51] = t46[p51]
					t46[p51] = v365
				end

				local v371 = bit32.band(v365, 16383)

				t48[v371] = (t48[v371] or 0) + p48 * p48
			end

			break
		end

		if n30 == 0 then
			if v343 then
				return -900000 + p51
			end

			return 0
		end

		local v372 = n28

		if v372 > 899000 then
			v372 += p51
		elseif v372 < -899000 then
			v372 -= p51
		end

		t41[v346] = n9
		t42[v346] = p48
		t43[v346] = v372
		t45[v346] = n29

		if n28 <= v357 then
			t44[v346] = 2
		elseif p50 <= n28 then
			t44[v346] = 1
		else
			t44[v346] = 0
		end

		return n28
	end
	local function moveInfo(p53)
		local v374 = bit32.band(p53, 127)
		local v375 = bit32.band(bit32.rshift(p53, 7), 127)
		local v376 = bit32.band(bit32.rshift(p53, 14), 7)

		return sqName(v374), sqName(v375), t50[v376]
	end

	t13.moveInfo = moveInfo

	local function v377(p54)
		local t59 = {}
		local n32 = 0
		local t60 = {}

		for i = 1, p54 do
			local v382 = n9 % 262144 + 1

			if t41[v382] == n9 and not t60[n9] then
				t60[n9] = true

				local v383 = t45[v382]

				if v383 and v383 ~= 0 then
					local v384 = false

					for _, v in ipairs(legalMoves()) do
						if v == v383 then
							v384 = true

							break
						end
					end

					if v384 then
						local v387, v388, v389 = moveInfo(v383)

						table.insert(t59, v387 .. v388 .. (v389 or ""))
						v216(v383)
						n32 += 1

						continue
					end
				end
			end

			break
		end

		for i = 1, n32 do
			v246()
		end

		return t59
	end

	t13.setHistory = function(p55)
		n11 = 0

		do
			local ipairs_ = ipairs
			local v392 = p55 or {}

			for k, v in ipairs_(v392) do
				n11 = k
				t40[k] = v
			end
		end
	end
	t13.hash = function()
		return n9
	end
	t13.search = function(p56, p57)
		local v395 = p57 or {}

		if not t13.load(p56) then
			return nil
		end

		local history = v395.history or {}

		n11 = 0

		local v397, v398, v399 = ipairs(history)

		for k, v in v397, v398, v399 do
			n11 = k
			t40[k] = v
		end

		if t40[n11] ~= n9 then
			n11 += 1
			t40[n11] = n9
		end

		local v402 = legalMoves()

		if #v402 == 0 then
			return nil
		end

		local now = os.clock()

		n13 = now + (v395.time or 1)
		n14 = now
		yield = v395.yield
		stop = v395.stop
		u142 = false
		n12 = 0

		local v404, v405, v406 = pairs(t46)

		for k in v404, v405, v406 do
			t46[k] = nil
		end

		local v408, v409, v410 = pairs(t47)

		for k in v408, v409, v410 do
			t47[k] = nil
		end

		local v412, v413, v414 = pairs(t48)
		local v415 = geniter(v412, v413, v414)
		local v416 = table.pack(v415())

		if v416[1] then
			local v417 = v416[2]
			local v418 = v416[3]

			while true do
				t48[v417] = math.floor(v418 / 8)

				local v419 = table.pack(v415())

				if not v419[1] then
					break
				end

				v417 = v419[2]
				v418 = v419[3]
			end
		end

		local v_0_ = v_0
		local g_0_ = g_0
		local V_0_ = V_0
		local v423 = v402[1]
		local n33 = 0
		local n34 = 0
		local t61 = {}
		local depth = v395.depth or 64
		local n35 = 1
		local v429 = depth
		local v430, n36, n37, n38, v434, v435, time, minDepth, exitTo2

		if n35 <= v429 then
			v430 = n35

			local exitTo

			while true do
				n15 = 0
				n36 = -1000000
				n37 = 1000000
				n38 = 40

				if v430 >= 4 then
					n36 = n33 - n38
					n37 = n33 + n38
				end

				while true do
					v434 = v341(v430, n36, n37, 0, false)

					if u142 then
						break
					end

					if v434 <= n36 then
						n36 -= n38 * 4
						n38 *= 4

						if n38 > 3000 then
							n36 = -1000000
							n37 = 1000000
						end

						continue
					elseif n37 <= v434 then
						n37 += n38 * 4
						n38 *= 4

						if n38 > 3000 then
							n36 = -1000000
							n37 = 1000000
						end

						continue
					end

					break
				end

				if u142 then
					exitTo = 1

					break
				end

				if n15 ~= 0 then
					v423 = n15
				end

				n33 = v434
				n34 = v430
				t61 = v377(12)

				if v395.onDepth then
					pcall(v395.onDepth, v430, v434, v423, n12)
				end

				if not (math.abs(v434) > 899800) or not (v430 >= 4) then
					if v395.minTime and v395.minTime <= os.clock() - now then
						exitTo = 2

						break
					end

					v435 = os.clock() - now
					time = v395.time or 1

					if time * 0.55 < v435 then
						exitTo = 3

						break
					end

					v_0_ += V_0_

					if not (V_0_ <= 0) then
						if v_0_ <= g_0_ then
							v430 = v_0_

							continue
						end
					elseif v_0_ >= g_0_ then
						v430 = v_0_

						continue
					end
				end

				break
			end

			if exitTo == 1 then
				if n15 ~= 0 and v430 > 1 then
					v423 = n15
				end
			elseif exitTo == 2 then
				minDepth = v395.minDepth or 1

				if not (minDepth <= v430) then
					v435 = os.clock() - now
					time = v395.time or 1

					if not (time * 0.55 < v435) then
						v_0_ += V_0_

						if not (V_0_ <= 0) then
							if v_0_ <= g_0_ then
								v430 = v_0_
								exitTo2 = nil

								while true do
									n15 = 0
									n36 = -1000000
									n37 = 1000000
									n38 = 40

									if v430 >= 4 then
										n36 = n33 - n38
										n37 = n33 + n38
									end

									while true do
										v434 = v341(v430, n36, n37, 0, false)

										if u142 then
											break
										end

										if v434 <= n36 then
											n36 -= n38 * 4
											n38 *= 4

											if n38 > 3000 then
												n36 = -1000000
												n37 = 1000000
											end

											continue
										elseif n37 <= v434 then
											n37 += n38 * 4
											n38 *= 4

											if n38 > 3000 then
												n36 = -1000000
												n37 = 1000000
											end

											continue
										end

										break
									end

									if u142 then
										exitTo2 = 1

										break
									end

									if n15 ~= 0 then
										v423 = n15
									end

									n33 = v434
									n34 = v430
									t61 = v377(12)

									if v395.onDepth then
										pcall(v395.onDepth, v430, v434, v423, n12)
									end

									if not (math.abs(v434) > 899800) or not (v430 >= 4) then
										if v395.minTime and v395.minTime <= os.clock() - now then
											exitTo2 = 2

											break
										end

										v435 = os.clock() - now
										time = v395.time or 1

										if time * 0.55 < v435 then
											exitTo2 = 3

											break
										end

										v_0_ += V_0_

										if not (V_0_ <= 0) then
											if v_0_ <= g_0_ then
												v430 = v_0_

												continue
											end
										elseif v_0_ >= g_0_ then
											v430 = v_0_

											continue
										end
									end

									break
								end

								if exitTo2 == 1 then
									if n15 ~= 0 and v430 > 1 then
										v423 = n15
									end
								elseif exitTo2 == 2 then
									minDepth = v395.minDepth or 1

									if not (minDepth <= v430) then
										while true do
											v435 = os.clock() - now
											time = v395.time or 1

											if time * 0.55 < v435 then
												break
											end

											v_0_ += V_0_

											if not (V_0_ <= 0) then
												if v_0_ <= g_0_ then
													v430 = v_0_
													exitTo2 = nil

													while true do
														n15 = 0
														n36 = -1000000
														n37 = 1000000
														n38 = 40

														if v430 >= 4 then
															n36 = n33 - n38
															n37 = n33 + n38
														end

														while true do
															v434 = v341(v430, n36, n37, 0, false)

															if u142 then
																break
															end

															if v434 <= n36 then
																n36 -= n38 * 4
																n38 *= 4

																if n38 > 3000 then
																	n36 = -1000000
																	n37 = 1000000
																end

																continue
															elseif n37 <= v434 then
																n37 += n38 * 4
																n38 *= 4

																if n38 > 3000 then
																	n36 = -1000000
																	n37 = 1000000
																end

																continue
															end

															break
														end

														if u142 then
															exitTo2 = 1

															break
														end

														if n15 ~= 0 then
															v423 = n15
														end

														n33 = v434
														n34 = v430
														t61 = v377(12)

														if v395.onDepth then
															pcall(v395.onDepth, v430, v434, v423, n12)
														end

														if not (math.abs(v434) > 899800) or not (v430 >= 4) then
															if v395.minTime and v395.minTime <= os.clock() - now then
																exitTo2 = 2

																break
															end

															v435 = os.clock() - now
															time = v395.time or 1

															if time * 0.55 < v435 then
																exitTo2 = 3

																break
															end

															v_0_ += V_0_

															if not (V_0_ <= 0) then
																if v_0_ <= g_0_ then
																	v430 = v_0_

																	continue
																end
															elseif v_0_ >= g_0_ then
																v430 = v_0_

																continue
															end
														end

														break
													end

													if exitTo2 == 1 then
														if n15 ~= 0 and v430 > 1 then
															v423 = n15
														end

														break
													elseif exitTo2 == 2 then
														minDepth = v395.minDepth or 1

														if not (minDepth <= v430) then
															continue
														end
													else
														break
													end
												end
											elseif v_0_ >= g_0_ then
												v430 = v_0_
												exitTo2 = nil

												while true do
													n15 = 0
													n36 = -1000000
													n37 = 1000000
													n38 = 40

													if v430 >= 4 then
														n36 = n33 - n38
														n37 = n33 + n38
													end

													while true do
														v434 = v341(v430, n36, n37, 0, false)

														if u142 then
															break
														end

														if v434 <= n36 then
															n36 -= n38 * 4
															n38 *= 4

															if n38 > 3000 then
																n36 = -1000000
																n37 = 1000000
															end

															continue
														elseif n37 <= v434 then
															n37 += n38 * 4
															n38 *= 4

															if n38 > 3000 then
																n36 = -1000000
																n37 = 1000000
															end

															continue
														end

														break
													end

													if u142 then
														exitTo2 = 1

														break
													end

													if n15 ~= 0 then
														v423 = n15
													end

													n33 = v434
													n34 = v430
													t61 = v377(12)

													if v395.onDepth then
														pcall(v395.onDepth, v430, v434, v423, n12)
													end

													if not (math.abs(v434) > 899800) or not (v430 >= 4) then
														if v395.minTime and v395.minTime <= os.clock() - now then
															exitTo2 = 2

															break
														end

														v435 = os.clock() - now
														time = v395.time or 1

														if time * 0.55 < v435 then
															exitTo2 = 3

															break
														end

														v_0_ += V_0_

														if not (V_0_ <= 0) then
															if v_0_ <= g_0_ then
																v430 = v_0_

																continue
															end
														elseif v_0_ >= g_0_ then
															v430 = v_0_

															continue
														end
													end

													break
												end

												if exitTo2 == 1 then
													if n15 ~= 0 and v430 > 1 then
														v423 = n15
													end

													break
												elseif exitTo2 == 2 then
													minDepth = v395.minDepth or 1

													if not (minDepth <= v430) then
														continue
													end
												else
													break
												end
											end

											break
										end
									end
								end
							end
						elseif v_0_ >= g_0_ then
							v430 = v_0_
							exitTo2 = nil

							while true do
								n15 = 0
								n36 = -1000000
								n37 = 1000000
								n38 = 40

								if v430 >= 4 then
									n36 = n33 - n38
									n37 = n33 + n38
								end

								while true do
									v434 = v341(v430, n36, n37, 0, false)

									if u142 then
										break
									end

									if v434 <= n36 then
										n36 -= n38 * 4
										n38 *= 4

										if n38 > 3000 then
											n36 = -1000000
											n37 = 1000000
										end

										continue
									elseif n37 <= v434 then
										n37 += n38 * 4
										n38 *= 4

										if n38 > 3000 then
											n36 = -1000000
											n37 = 1000000
										end

										continue
									end

									break
								end

								if u142 then
									exitTo2 = 1

									break
								end

								if n15 ~= 0 then
									v423 = n15
								end

								n33 = v434
								n34 = v430
								t61 = v377(12)

								if v395.onDepth then
									pcall(v395.onDepth, v430, v434, v423, n12)
								end

								if not (math.abs(v434) > 899800) or not (v430 >= 4) then
									if v395.minTime and v395.minTime <= os.clock() - now then
										exitTo2 = 2

										break
									end

									v435 = os.clock() - now
									time = v395.time or 1

									if time * 0.55 < v435 then
										exitTo2 = 3

										break
									end

									v_0_ += V_0_

									if not (V_0_ <= 0) then
										if v_0_ <= g_0_ then
											v430 = v_0_

											continue
										end
									elseif v_0_ >= g_0_ then
										v430 = v_0_

										continue
									end
								end

								break
							end

							if exitTo2 == 1 then
								if n15 ~= 0 and v430 > 1 then
									v423 = n15
								end
							elseif exitTo2 == 2 then
								minDepth = v395.minDepth or 1

								if not (minDepth <= v430) then
									while true do
										v435 = os.clock() - now
										time = v395.time or 1

										if time * 0.55 < v435 then
											break
										end

										v_0_ += V_0_

										if not (V_0_ <= 0) then
											if v_0_ <= g_0_ then
												v430 = v_0_
												exitTo2 = nil

												while true do
													n15 = 0
													n36 = -1000000
													n37 = 1000000
													n38 = 40

													if v430 >= 4 then
														n36 = n33 - n38
														n37 = n33 + n38
													end

													while true do
														v434 = v341(v430, n36, n37, 0, false)

														if u142 then
															break
														end

														if v434 <= n36 then
															n36 -= n38 * 4
															n38 *= 4

															if n38 > 3000 then
																n36 = -1000000
																n37 = 1000000
															end

															continue
														elseif n37 <= v434 then
															n37 += n38 * 4
															n38 *= 4

															if n38 > 3000 then
																n36 = -1000000
																n37 = 1000000
															end

															continue
														end

														break
													end

													if u142 then
														exitTo2 = 1

														break
													end

													if n15 ~= 0 then
														v423 = n15
													end

													n33 = v434
													n34 = v430
													t61 = v377(12)

													if v395.onDepth then
														pcall(v395.onDepth, v430, v434, v423, n12)
													end

													if not (math.abs(v434) > 899800) or not (v430 >= 4) then
														if v395.minTime and v395.minTime <= os.clock() - now then
															exitTo2 = 2

															break
														end

														v435 = os.clock() - now
														time = v395.time or 1

														if time * 0.55 < v435 then
															exitTo2 = 3

															break
														end

														v_0_ += V_0_

														if not (V_0_ <= 0) then
															if v_0_ <= g_0_ then
																v430 = v_0_

																continue
															end
														elseif v_0_ >= g_0_ then
															v430 = v_0_

															continue
														end
													end

													break
												end

												if exitTo2 == 1 then
													if n15 ~= 0 and v430 > 1 then
														v423 = n15
													end

													break
												elseif exitTo2 == 2 then
													minDepth = v395.minDepth or 1

													if not (minDepth <= v430) then
														continue
													end
												else
													break
												end
											end
										elseif v_0_ >= g_0_ then
											v430 = v_0_
											exitTo2 = nil

											while true do
												n15 = 0
												n36 = -1000000
												n37 = 1000000
												n38 = 40

												if v430 >= 4 then
													n36 = n33 - n38
													n37 = n33 + n38
												end

												while true do
													v434 = v341(v430, n36, n37, 0, false)

													if u142 then
														break
													end

													if v434 <= n36 then
														n36 -= n38 * 4
														n38 *= 4

														if n38 > 3000 then
															n36 = -1000000
															n37 = 1000000
														end

														continue
													elseif n37 <= v434 then
														n37 += n38 * 4
														n38 *= 4

														if n38 > 3000 then
															n36 = -1000000
															n37 = 1000000
														end

														continue
													end

													break
												end

												if u142 then
													exitTo2 = 1

													break
												end

												if n15 ~= 0 then
													v423 = n15
												end

												n33 = v434
												n34 = v430
												t61 = v377(12)

												if v395.onDepth then
													pcall(v395.onDepth, v430, v434, v423, n12)
												end

												if not (math.abs(v434) > 899800) or not (v430 >= 4) then
													if v395.minTime and v395.minTime <= os.clock() - now then
														exitTo2 = 2

														break
													end

													v435 = os.clock() - now
													time = v395.time or 1

													if time * 0.55 < v435 then
														exitTo2 = 3

														break
													end

													v_0_ += V_0_

													if not (V_0_ <= 0) then
														if v_0_ <= g_0_ then
															v430 = v_0_

															continue
														end
													elseif v_0_ >= g_0_ then
														v430 = v_0_

														continue
													end
												end

												break
											end

											if exitTo2 == 1 then
												if n15 ~= 0 and v430 > 1 then
													v423 = n15
												end

												break
											elseif exitTo2 == 2 then
												minDepth = v395.minDepth or 1

												if not (minDepth <= v430) then
													continue
												end
											else
												break
											end
										end

										break
									end
								end
							end
						end
					end
				end
			end
		end

		local t62

		if v395.alternatives and n34 >= 2 then
			t62 = {}
			t13.load(p56)

			local v441 = os.clock() + 1.2
			local v442, v443, v444 = ipairs(v402)

			for _, v in v442, v443, v444 do
				if v441 <= os.clock() then
					break
				end

				v216(v)
				u142 = false
				n13 = math.min(os.clock() + 0.12, v441)

				local v447 = -v341(math.max(n34 - 2, 1), -1000000, 1000000, 1, false)

				v246()

				if not u142 then
					table.insert(t62, {
						move = v,
						score = v447
					})
				end
			end

			table.sort(t62, function(p58, p59)
				return p58.score > p59.score
			end)
		end

		local v448, v449, v450 = moveInfo(v423)
		local v451

		if math.abs(n33) > 899000 then
			v451 = (n33 > 0 and 1 or -1) * math.ceil((900000 - math.abs(n33)) / 2)
		end

		yield = nil
		stop = nil

		return {
			from = v448,
			to = v449,
			promotion = v450,
			score = n33,
			mate = v451,
			depth = n34,
			nodes = n12,
			time = os.clock() - now,
			pv = t61,
			move = v423,
			alternatives = t62
		}
	end
	t13.positionHash = function(p60)
		if t13.load(p60) then
			return n9
		end

		return nil
	end
	t13.clearTT = function()
		for k in pairs(t41) do
			t41[k] = nil
		end
	end

	return t13
end

local v453 = v80()
local t63 = {
	mods = {},
	failed = {}
}
local t4 = {
	ff = function(p61)
		return v43(p61) or v43("fullFarm")
	end
}

t63.kf = function()
	return ReplicatedStorage:FindFirstChild("KnightFork")
end
t63.mod = function(p62)
	if t63.mods[p62] ~= nil then
		local v455 = t63.mods[p62] or nil

		return v455
	end

	if t63.failed[p62] and os.clock() - t63.failed[p62] < 15 then
		return nil
	end

	local v456 = t63.kf()
	local v457 = v456 and v456:FindFirstChild(p62)

	if not v457 or not v457:IsA("ModuleScript") then
		t63.failed[p62] = os.clock()

		return nil
	end

	local u458 = false
	local u459 = false
	local u460

	task.spawn(function()
		local ok, result = pcall(require, v457)

		u459 = ok
		u460 = result
		u458 = true
	end)

	local now = os.clock()

	while not u458 and os.clock() - now < 5 do
		task.wait(0.05)
	end

	if u458 and u459 and u460 ~= nil then
		t63.mods[p62] = u460

		return u460
	end

	t63.failed[p62] = os.clock()

	return nil
end
t63.fire = function(p63, ...)
	local v464 = ReplicatedStorage:FindFirstChild(p63)

	if v464 then
		if v464:IsA("RemoteEvent") then
			return pcall(v464.FireServer, v464, ...)
		end
	end

	return false
end
t63.battle = function(...)
	return t63.fire("ChessBattle", ...)
end
t63.collection = function(...)
	return t63.fire("ChessCollection", ...)
end
t63.gui = function()
	local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

	return PlayerGui and PlayerGui:FindFirstChild("ForkStudy")
end
t63.attr = function(p64)
	local v466 = t63.gui()

	if not v466 then
		return nil
	end

	local ok, result = pcall(v466.GetAttribute, v466, p64)

	return ok and result or nil
end
t63.inTutorial = function()
	return t63.attr("TutorialStep") ~= nil or t63.attr("LobbyGuide") ~= nil
end
t63.elo = function()
	local ok, result = pcall(LocalPlayer.GetAttribute, LocalPlayer, "Elo")

	return ok and tonumber(result) or nil
end
t63.rankName = function(p65)
	local Progression = t63.mod("Progression")

	if Progression and p65 then
		local ok, result = pcall(Progression.rank, p65)

		if ok and type(result) == "table" then
			return result.name
		end
	end

	return nil
end

local t64 = {
	profile = nil,
	pending = nil,
	pendingAt = 0,
	note = "Waiting for your inventory",
	lastRoll = nil
}

t63.tracks = function()
	local Collection = t63.mod("Collection")
	local MusicDuel = t63.mod("MusicDuel")
	local index
	local index2
	local profile = t64.profile

	if Collection then
		if profile and type(profile.slots) == "table" then
			local v480 = Collection.items[profile.slots.w]
			local v481 = Collection.items[profile.slots.b]
			local v482 = v480

			index = v482 and v480.index or nil
			index2 = v481 and v481.index or nil
		end
	end

	if MusicDuel then
		local ok, result = pcall(MusicDuel.tracks, index, index2)

		if ok and type(result) == "table" then
			return result.w, result.b
		end
	end

	return index or 1, index2 or 2
end

local t65

t65 = {
	cur = nil,
	state = nil,
	ended = true,
	states = {},
	rev = 0,
	endAt = 0,
	note = "Not in a match",
	initial = function()
		local MatchRules = t63.mod("MatchRules")

		if MatchRules and MatchRules.initial then
			local ok, result = pcall(MatchRules.initial)

			if ok and type(result) == "table" and type(result.pos) == "table" then
				return result
			end
		end

		local t66 = {}

		for i, v in ipairs({
			"r",
			"n",
			"b",
			"q",
			"k",
			"b",
			"n",
			"r"
		}) do
			local v492 = string.char(96 + i)

			t66[v492 .. "1"] = "w" .. v
			t66[v492 .. "2"] = "wp"
			t66[v492 .. "7"] = "bp"
			t66[v492 .. "8"] = "b" .. v
		end

		return {
			pos = t66,
			side = "w",
			ply = 0,
			rights = "KQkq",
			half = 0
		}
	end,
	valid = function(p66)
		return type(p66) == "table" and type(p66.pos) == "table" and (p66.side == "w" or p66.side == "b")
	end,
	push = function(p67)
		if not t65.valid(p67) then
			return
		end

		if t65.state then
			if v58(p67.ply, 0) < v58(t65.state.ply, 0) then
				return
			end
		end

		t65.state = p67
		table.insert(t65.states, p67)

		while #t65.states > 220 do
			table.remove(t65.states, 1)
		end

		t65.rev += 1
	end
}
t65.active = function()
	return t65.cur ~= nil and not t65.ended and t65.state ~= nil and not t65.state.result
end
t65.myTurn = function()
	return t65.active() and t65.state.side == t65.cur.color
end
t65.kind = function()
	local cur = t65.cur

	if not cur then
		return "none"
	end

	if cur.bot or cur.practice then
		return "bot"
	end

	return "player"
end
t65.describe = function()
	local cur = t65.cur

	if not cur then
		return "Not in a match"
	end

	local v495

	if cur.bot then
		v495 = tostring(cur.tier or cur.hard and "Hard" or "Medium") .. " bot"
	else
		v495 = tostring(cur.name or "a player") .. (cur.opponentElo and " (" .. tostring(cur.opponentElo) .. " Elo)" or "") .. (t4.Neox and t4.Neox.tag() or "")
	end

	local v496 = cur.color == "b" and "Black" or "White"

	if t65.ended then
		return "Last game vs " .. v495 .. ": " .. tostring(t2.lastResult or "Finished")
	end

	local state = t65.state
	local v498 = state and (state.side == cur.color and "your move" or "their move") or "syncing"

	return "Vs " .. v495 .. ", you are " .. v496 .. ", move " .. tostring(state and v58(state.ply, 0) // 2 + 1 or 1) .. ", " .. v498
end
t65.finish = function(p68)
	if t65.ended then
		return
	end

	t65.ended = true
	t65.endAt = os.clock()

	local cur = t65.cur or {}
	local state = type(p68) == "table" and p68.state or nil
	local winner = type(p68) == "table" and p68.winner or type(state) == "table" and state.winner or nil
	local v502 = type(p68) == "table" and p68.result or type(state) == "table" and state.result or "Game over"
	local s1

	if winner and winner == cur.color then
		s1 = "Win"
		t2.wins += 1
		t2.streak += 1
		t2.bestStreak = math.max(t2.bestStreak, t2.streak)

		if cur.bot then
			t2.botWins += 1
		elseif cur.rated then
			t2.ratedWins += 1
		end
	elseif winner then
		s1 = "Loss"
		t2.losses += 1
		t2.streak = 0
	else
		s1 = "Draw"
		t2.draws += 1
		t2.streak = 0
	end

	t2.games += 1
	t2.lastResult = s1 .. " (" .. tostring(v502) .. ")"
	t8.add("Game over: " .. t2.lastResult, "result" .. tostring(cur.id))
	t4.Farm.afterGame(s1)
	task.spawn(pcall, t4.Hook.result, s1, tostring(v502), cur)
end
t65.adopt = function(p69)
	local PlayerSide = t63.attr("PlayerSide")

	if PlayerSide ~= "w" and PlayerSide ~= "b" then
		return false
	end

	t65.cur = {
		id = p69,
		color = PlayerSide,
		bot = t63.attr("Bot") ~= nil,
		name = t63.attr("Bot")
	}
	t65.ended = false
	t65.states = {}
	t65.state = nil

	return true
end
t65.onBattle = function(p70, p71)
	if p70 == "start" and type(p71) == "table" then
		t65.cur = p71
		t65.ended = false
		t65.states = {}
		t65.state = nil

		local state = p71.state

		if not t65.valid(state) then
			if type(p71.resume) == "table" then
				state = p71.resume.state
			end
		end

		if not t65.valid(state) then
			state = t65.initial()
		end

		t65.push(state)
		t4.Farm.onStart(p71)
		t4.Play.reset()
		t8.add("Match started: " .. t65.describe(), "start" .. tostring(p71.id))

		return
	end

	if type(p71) ~= "table" then
		if p70 == "searchStopped" or p70 == "queueError" or p70 == "publicLobby" then
			t4.Farm.onStopped(p70, p71)
		elseif p70 == "notice" then
			t4.Farm.onStopped(p70, p71)

			return
		end

		return
	end

	if p70 == "move" or p70 == "endGame" then
		if p71.id ~= nil and (not t65.cur or t65.cur.id ~= p71.id) then
			if t65.cur then
				if not t65.ended then
					return
				end
			end

			if not t65.adopt(p71.id) then
				return
			end
		end

		if p71.clocks and t65.cur then
			t65.cur.clocks = p71.clocks
		end

		t65.push(p71.state)

		if p71.result or type(p71.state) == "table" and p71.state.result then
			t65.finish(p71)
		end
	elseif p70 == "moveStatus" then
		if t65.cur and p71.id == t65.cur.id then
			if p71.clocks then
				t65.cur.clocks = p71.clocks
			end

			local ipairs_ = ipairs
			local events = type(p71.events) == "table" and p71.events or {}

			for _, event in ipairs_(events) do
				if type(event) == "table" then
					t65.push(event.state)

					if event.result or type(event.state) == "table" and event.state.result then
						t65.finish(event)
					end
				end
			end
		end
	elseif p70 == "clock" then
		if t65.cur and p71.id == t65.cur.id and p71.clocks then
			t65.cur.clocks = p71.clocks
		end
	elseif p70 == "elo" then
		if t65.cur and p71.id == t65.cur.id then
			t65.cur.eloDelta = p71.delta
			t65.cur.eloAfter = p71.after
		end
	elseif p70 == "invite" then
		t4.Farm.onInvite(p71)
	elseif p70 == "practiceRequired" then
		t4.Farm.onPractice()
	elseif p70 == "queueState" then
		t4.Farm.onQueue(p71)
	elseif p70 == "searchStopped" or p70 == "queueError" or p70 == "publicLobby" or p70 == "notice" then
		t4.Farm.onStopped(p70, p71)
	end
end
t65.recoverAt = 0
t65.inClientMatch = function()
	local PlayerSide = t63.attr("PlayerSide")

	return (PlayerSide == "w" or PlayerSide == "b") and t63.attr("MatchOver") ~= true
end
t65.recover = function()
	if type(getgc) == "function" then
		if t65.inClientMatch() then
			local v511 = tonumber(t63.attr("Ply"))
			local ok, result = pcall(getgc, true)

			if not ok or type(result) ~= "table" then
				return false
			end

			local u514
			local state

			for i, v in ipairs(result) do
				if type(v) == "table" then
					pcall(function()
						local value = rawget(v, "submit")

						if type(value) == "function" and type(rawget(v, "turnReady")) == "function" and type(rawget(v, "queue")) == "table" then
							u514 = v
						end

						local value2 = rawget(v, "pos")
						local value3 = rawget(v, "side")
						local value4 = rawget(v, "ply")

						if type(value2) == "table" and (value3 == "w" or value3 == "b") and type(value4) == "number" and type(rawget(v, "rights")) == "string" then
							if (v511 == nil or value4 == v511) and (not state or state.ply <= value4) then
								state = v
							end
						end
					end)
				end

				if i % 4000 == 0 then
					task.wait()
				end
			end

			if not u514 or type(rawget(u514, "match")) ~= "table" then
				return false
			end

			local cur = rawget(u514, "match")

			if rawget(u514, "ended") or cur.id == nil or cur.color ~= "w" and cur.color ~= "b" then
				return false
			end

			local ipairs_ = ipairs
			local v524 = rawget(u514, "queue") or {}

			for _, v in ipairs_(v524) do
				if type(v) == "table" and t65.valid(v.state) then
					if state then
						local v527 = v58(v.state.ply, 0)

						if not (v58(state.ply, 0) < v527) then
							continue
						end
					end

					state = v.state
				end
			end

			if not t65.valid(state) then
				return false
			end

			t65.cur = cur
			t65.ended = false
			t65.states = {}
			t65.state = nil
			t65.push(state)
			t4.Play.reset()
			t8.add("Synced the current match", "sync" .. tostring(cur.id))

			return true
		end
	end

	return false
end
t65.syncStep = function()
	if t65.cur and not t65.ended and t65.state then
		return
	end

	if not t65.inClientMatch() then
		return
	end

	if os.clock() < t65.recoverAt then
		return
	end

	local ok, result = pcall(t65.recover)
	local now = os.clock()
	local v531 = ok and result

	t65.recoverAt = now + (v531 and 2 or 8)
end

local t67 = {
	busy = false,
	cache = {},
	order = {},
	live = nil,
	note = "Idle",
	key = nil,
	want = nil,
	keys = setmetatable({}, {
		__mode = "k"
	})
}

t67.posKey = function(p72)
	local v533 = t67.keys[p72]

	if v533 then
		return v533
	end

	local t68 = {}

	for k, v in pairs(p72.pos) do
		table.insert(t68, tostring(k) .. tostring(v))
	end

	table.sort(t68)

	local t69 = {}
	local v538 = tostring(p72.side)
	local v539 = tostring(p72.rights or "")
	local v540 = tostring(p72.ep or "-")
	local ply = p72.ply or 0

	do
		local values = table.pack(v538, v539, v540, tostring(ply), table.concat(t68))

		table.move(values, 1, values.n, 1, t69)
	end

	local v543 = table.concat(t69, "/")

	t67.keys[p72] = v543

	return v543
end
t67.STRENGTH = {
	Beginner = {
		depth = 1,
		extra = 30
	},
	Casual = {
		depth = 2,
		extra = 15
	},
	Strong = {
		depth = 4,
		extra = 0
	},
	Master = {
		depth = 7,
		extra = 0
	},
	Unbeatable = {
		depth = nil,
		extra = 0
	}
}
t67.settings = function()
	return t67.STRENGTH[t3.strength or "Unbeatable"] or t67.STRENGTH.Unbeatable
end
t67.budget = function()
	local v544 = math.clamp(v58(t3.thinkTime, 1.5), 0.1, 10)
	local cur = t65.cur
	local state = t65.state

	if cur and state then
		if type(cur.clocks) == "table" and cur.color then
			local clocks = cur.clocks
			local v548 = tonumber(clocks[cur.color])

			if v548 then
				if clocks.side == cur.color and tonumber(clocks.since) then
					local ok, result = pcall(function()
						return workspace:GetServerTimeNow()
					end)

					if ok then
						v548 -= math.max(0, result - clocks.since)
					end
				end

				local v551 = math.max(0.12, v548 / 32 + v58(clocks.increment, 0) * 0.6)

				if v548 < 20 then
					v551 = math.min(v551, 0.35)
				end

				if v548 < 8 then
					v551 = 0.1
				end

				return math.min(v544, v551)
			end
		end
	end

	return v544
end
t67.remember = function(p73, p74)
	t67.cache[p73] = p74
	table.insert(t67.order, p73)

	while #t67.order > 60 do
		t67.cache[table.remove(t67.order, 1)] = nil
	end
end
t67.result = function(p75)
	if t65.valid(p75) then
		return t67.cache[t67.posKey(p75)]
	end

	return nil
end
t67.history = function(p76)
	local t70 = {}
	local v553 = v58(p76.half, 0)
	local states = t65.states

	for i = math.max(1, #states - v553 - 1), #states - 1 do
		local v556 = v453.positionHash(states[i])

		if v556 then
			table.insert(t70, v556)
		end
	end

	return t70
end
t67.need = function(p77, p78)
	if not t65.valid(p77) then
		return nil
	end

	local v557 = t67.posKey(p77)
	local v558 = t67.cache[v557]

	if v558 and (not p78 or v558.alternatives) then
		return v558
	end

	t67.want = {
		state = p77,
		key = v557,
		alt = p78 == true
	}

	return nil
end
t67.step = function()
	local want = t67.want

	if not t67.busy then
		if want then
			if t65.state ~= want.state then
				t67.want = nil

				return
			end

			t67.busy = true
			t67.want = nil
			t67.key = want.key

			local state = want.state

			task.spawn(function()
				local ok, result = pcall(function()
					local v563 = t67.history(state)
					local v564 = t67.settings()

					t67.note = "Thinking"
					t67.live = nil

					return v453.search(state, {
						time = t67.budget(),
						depth = v564.depth,
						history = v563,
						alternatives = want.alt,
						yield = function()
							task.wait()
						end,
						stop = function()
							return not t2.alive or t65.state ~= state
						end,
						onDepth = function(p79, p80, p81)
							local v565, v566 = v453.moveInfo(p81)

							t67.live = {
								depth = p79,
								score = p80,
								from = v565,
								to = v566
							}
						end
					})
				end)

				if ok and type(result) == "table" and t65.state == state then
					t67.remember(want.key, result)
					t67.note = "Done"
				elseif ok then
					t67.note = "Idle"
				else
					t8.add("Engine error: " .. tostring(result), "engineerr")
					t67.note = "Error"
				end

				t67.busy = false
				t67.key = nil
			end)

			return
		end
	end
end
t67.scoreText = function(p82, p83)
	if not p82 then
		return "..."
	end

	local score = p83 and p83.side == "b" and -p82.score or p82.score

	if not p82.mate then
		return string.format("%+.2f", score / 100)
	end

	local mate = p83 and p83.side == "b" and -p82.mate or p82.mate

	return (mate > 0 and "White" or "Black") .. " mates in " .. math.abs(mate)
end
t67.whiteShare = function(p84, p85)
	if not p84 then
		return 0.5
	end

	local score = p85 and p85.side == "b" and -p84.score or p84.score

	if p84.mate then
		return score > 0 and 1 or 0
	end

	return 1 / (1 + math.exp(-score / 350))
end

local function step2()
	local state = t65.state

	if not t65.active() then
		return
	end

	local v572

	if t65.myTurn() then
		v572 = t4.Play.enabled() or v43("hintBest") or v43("hintEval") or v43("hintPanel")
	else
		v572 = v43("hintOpponent") or v43("hintEval") or v43("hintPanel")
	end

	local v573 = t4.Play.wantAlt == state.ply or v43("hintTop") and t65.myTurn()
	local v574 = t67.result(state)

	if v572 and (not v574 or v573 and not v574.alternatives) and (not t67.want or t67.want.state ~= state) and t67.key ~= t67.posKey(state) then
		t67.need(state, v573)
	end
end

t67.step2 = step2
t4.Play = {
	sentPly = nil,
	sentAt = 0,
	chosen = nil,
	chosenPly = nil,
	readyAt = 0,
	wantAlt = nil,
	tries = 0,
	note = "Off",
	lowCount = 0
}
t4.Play.enabled = function()
	local v575 = t65.kind()

	if v575 == "bot" then
		return t4.ff("autoPlayBot")
	end

	if v575 == "player" then
		return v43("autoPlayPlayers")
	end

	return false
end
t4.Play.reset = function()
	local Play = t4.Play

	Play.sentPly = nil
	Play.chosen = nil
	Play.chosenPly = nil
	Play.wantAlt = nil
	Play.tries = 0
	Play.lowCount = 0
	Play.rollPly = nil
end
t4.Play.legal = function(p86, p87, p88)
	local MatchRules = t63.mod("MatchRules")

	if not MatchRules or not MatchRules.moves then
		return true
	end

	local ok, result = pcall(MatchRules.moves, p86, p87)

	if ok and type(result) == "table" then
		return result[p88] ~= nil
	end

	return true
end
t4.Play.pick = function(p89, p90)
	local v580 = t67.settings()
	local t71, v582, v583, v584

	if v43("varyOpen") and p90 and v58(p90.ply, 0) < 10 and p89.alternatives and #p89.alternatives > 1 and not p89.mate then
		local score = p89.alternatives[1].score
		local t72 = {}
		local v587, v588, v589 = ipairs(p89.alternatives)

		for _, v in v587, v588, v589 do
			if score - v.score <= 30 then
				table.insert(t72, v)
			end
		end

		local v_0_ = v_0
		local g_0_ = g_0
		local V_0_ = V_0

		if #t72 > 1 then
			local v595, v596, v597 = v453.moveInfo(t72[math.random(1, #t72)].move)

			return {
				from = v595,
				to = v596,
				promotion = v597
			}
		end

		local v598 = math.clamp(v58(t3.mistakes, 0) + (v580.extra or 0), 0, 60)

		if p89.alternatives and #p89.alternatives > 1 and (not p89.mate or not (p89.mate > 0)) then
			if math.random() * 100 < v598 then
				local score2 = p89.alternatives[1].score

				t71 = {}

				local n39 = 2
				local v601 = #p89.alternatives
				local v602, v603, v604, v605

				if n39 <= v601 then
					local v606 = n39

					v602 = p89.alternatives[v606]

					local v607 = score2 - v602.score
					local v608 = v580.extra > 0 and 220 or 110

					if v607 <= v608 then
						table.insert(t71, v602)
					end

					while true do
						v_0_ += V_0_

						if not (V_0_ <= 0) then
							if not (v_0_ <= g_0_) then
								break
							end

							v603 = v_0_
							v602 = p89.alternatives[v603]
							v604 = score2 - v602.score
							v605 = v580.extra > 0 and 220 or 110

							if v604 <= v605 then
								table.insert(t71, v602)
							end

							continue
						end

						if not (v_0_ >= g_0_) then
							break
						end

						v603 = v_0_
						v602 = p89.alternatives[v603]
						v604 = score2 - v602.score
						v605 = v580.extra > 0 and 220 or 110

						if v604 <= v605 then
							table.insert(t71, v602)
						end
					end

					if #t71 > 0 then
						v582, v583, v584 = v453.moveInfo(t71[math.random(1, #t71)].move)

						return {
							from = v582,
							to = v583,
							promotion = v584
						}
					end
				elseif #t71 > 0 then
					v582, v583, v584 = v453.moveInfo(t71[math.random(1, #t71)].move)

					return {
						from = v582,
						to = v583,
						promotion = v584
					}
				end
			end
		end
	else
		local v609 = math.clamp(v58(t3.mistakes, 0) + (v580.extra or 0), 0, 60)

		if p89.alternatives and #p89.alternatives > 1 and (not p89.mate or not (p89.mate > 0)) and math.random() * 100 < v609 then
			local score = p89.alternatives[1].score

			t71 = {}

			local v611 = #p89.alternatives

			for i = 2, v611 do
				local v613 = p89.alternatives[i]

				if score - v613.score <= (v580.extra > 0 and 220 or 110) then
					table.insert(t71, v613)
				end
			end

			if #t71 > 0 then
				v582, v583, v584 = v453.moveInfo(t71[math.random(1, #t71)].move)

				return {
					from = v582,
					to = v583,
					promotion = v584
				}
			end
		end
	end

	return {
		from = p89.from,
		to = p89.to,
		promotion = p89.promotion
	}
end
t4.Play.step = function()
	local Play = t4.Play

	if not t4.Play.enabled() then
		Play.note = t65.active() and "Off for this match" or "Off"

		return
	end

	if not t65.active() then
		Play.note = t65.cur and "Game over" or "Waiting for a match"

		return
	end

	local state = t65.state
	local cur = t65.cur

	if state.side ~= cur.color then
		Play.note = "Waiting for the opponent"

		return
	end

	if Play.sentPly == state.ply then
		if os.clock() - Play.sentAt < 6 then
			Play.note = "Move sent"

			return
		end

		if Play.tries >= 3 then
			Play.note = "The server did not take the move"

			return
		end
	end

	if Play.rollPly ~= state.ply then
		Play.rollPly = state.ply
		Play.chosen = nil

		local v617 = t67.settings()
		local v618 = v58(t3.mistakes, 0) + (v617.extra or 0)

		Play.wantAlt = v618 > 0 and math.random() * 100 < v618 and state.ply or nil

		if v43("varyOpen") and v58(state.ply, 0) < 10 then
			Play.wantAlt = state.ply
		end
	end

	local v619 = t67.need(state, Play.wantAlt == state.ply)

	if not v619 then
		Play.note = "Thinking"

		return
	end

	if not Play.chosen then
		Play.chosen = Play.pick(v619, state)
		Play.chosenPly = state.ply

		local v620 = math.max(0, v58(t3.delayMin, 0.3))
		local v621 = math.max(v620, v58(t3.delayMax, 1.2))
		local v622 = v58(v619.time, 0)

		Play.readyAt = os.clock() + math.max(0, v620 + math.random() * (v621 - v620) - v622)

		if v43("instantMove") or type(cur.clocks) == "table" and tonumber(cur.clocks[cur.color]) and tonumber(cur.clocks[cur.color]) < 15 then
			Play.readyAt = os.clock()
		end
	end

	if os.clock() < Play.readyAt then
		Play.note = "Playing " .. Play.chosen.from .. " to " .. Play.chosen.to .. " soon"

		return
	end

	if t65.state ~= state then
		return
	end

	local chosen = Play.chosen

	if not t4.Play.legal(state, chosen.from, chosen.to) then
		t67.cache[t67.posKey(state)] = nil
		Play.chosen = nil
		Play.note = "Rechecking the position"

		return
	end

	if not v43("resignLost") or not cur or cur.bot or not (v619.score < -v58(t3.resignAt, 8) * 100) or v619.mate and v619.mate > 0 then
		Play.lowCount = 0
	else
		Play.lowCount += 1

		if Play.lowCount >= 3 and not v55("resign" .. tostring(cur.id), 30) then
			t63.battle("resign", cur.id)
			Play.note = "Resigned a lost game"

			return
		end
	end

	if Play.sentPly == state.ply then
		Play.tries += 1
		t63.battle("turnReady", cur.id, state.ply)
	else
		Play.tries = 1
	end

	local ply = state.ply
	local now = os.clock()

	Play.sentPly = ply
	Play.sentAt = now
	t63.battle("move", cur.id, state.ply, chosen.from, chosen.to, chosen.promotion)
	t2.movesPlayed += 1
	Play.note = "Played " .. chosen.from .. " to " .. chosen.to
end
t4.Farm = {
	waiting = false,
	waitAt = 0,
	searching = false,
	searchAt = 0,
	nextAt = 0,
	played = 0,
	note = "Off"
}
t4.Farm.TIERS = {
	"Easy",
	"Medium",
	"Hard"
}
t4.Farm.COLORS = {
	"White",
	"Black",
	"Random"
}
t4.Farm.MODES = {
	"Classic 5+3",
	"Quick 4+1",
	"Any Mode"
}
t4.Farm.MODE_KEY = {
	["Classic 5+3"] = "Classic",
	["Quick 4+1"] = "Quick",
	["Any Mode"] = "Any"
}
t4.Farm.inMatch = function()
	return t65.cur ~= nil and not t65.ended
end
t4.Farm.onStart = function()
	local Farm = t4.Farm

	Farm.waiting = false
	Farm.searching = false
end
t4.Farm.afterGame = function()
	local Farm = t4.Farm

	Farm.played += 1
	Farm.nextAt = os.clock() + math.max(1, v58(t3.gameGap, 3))
end
t4.Farm.onStopped = function(p91, p92)
	local Farm = t4.Farm

	Farm.waiting = false
	Farm.searching = false

	if type(p92) == "string" and p92 ~= "" then
		Farm.note = p92
	end

	Farm.nextAt = math.max(Farm.nextAt, os.clock() + 3)
end
t4.Farm.onQueue = function(p93)
	t4.Farm.searching = true
	t4.Farm.searchAt = os.clock()

	if type(p93) == "table" and type(p93.text) == "string" then
		if p93.text ~= "" then
			t4.Farm.note = p93.text
		end
	end
end
t4.Farm.onPractice = function()
	local v629, v630, Farm, Farm2, now

	if v43("autoRated") then
		v629, v630 = t63.tracks()
		t63.battle("bot", "w", "Easy", v629, v630)
		Farm = t4.Farm
		Farm2 = t4.Farm
		now = os.clock()
		Farm.waiting = true
		Farm2.waitAt = now
		t4.Farm.note = "The game wants one practice game first, starting it"

		return
	elseif t4.ff("autoBot") then
		v629, v630 = t63.tracks()
		t63.battle("bot", "w", "Easy", v629, v630)
		Farm = t4.Farm
		Farm2 = t4.Farm
		now = os.clock()
		Farm.waiting = true
		Farm2.waitAt = now
		t4.Farm.note = "The game wants one practice game first, starting it"
	end
end
t4.Farm.onInvite = function(p94)
	if type(p94) == "table" then
		if p94.id ~= nil then
			if v43("autoDecline") then
				t63.battle("cancel", p94.id)
				t8.add("Declined a challenge", "invite" .. tostring(p94.id))

				return
			end

			if v43("autoAccept") and not t4.Farm.inMatch() then
				local v634, v635 = t63.tracks()

				t63.battle("accept", p94.id, v634, v635)
				t8.add("Accepted a challenge", "invite" .. tostring(p94.id))
			end

			return
		end
	end
end
t4.Farm.limitReached = function()
	local v636 = v58(t3.stopAfter, 0)

	if v636 > 0 and v636 <= t4.Farm.played then
		return true, "Played " .. t4.Farm.played .. " games"
	end

	local v637 = v58(t3.stopElo, 0)
	local v638 = t63.elo()

	if v637 > 0 and v638 and v637 <= v638 then
		return true, "Reached " .. v638 .. " Elo"
	end

	local v639 = v58(t3.stopCoins, 0)
	local v640 = t64.coins()

	if v639 > 0 and v640 then
		if v639 <= v640 then
			return true, "Reached " .. v66(v640) .. " coins"
		end
	end

	return false
end
t4.Farm.step = function()
	local Farm = t4.Farm

	if not t4.ff("autoBot") and not v43("autoRated") then
		Farm.note = "Off"

		return
	end

	if Farm.inMatch() then
		Farm.note = "In a match"

		return
	end

	local v642, v643 = Farm.limitReached()

	if v642 then
		Farm.note = "Stopped: " .. tostring(v643)

		if not v55("farmlimit", 30) then
			v54("Farm", tostring(v643) .. ", the farm stopped.", "Info")

			for _, v in ipairs({
				"AutoBot",
				"AutoRated",
				"FullFarm"
			}) do
				pcall(function()
					if t5.els[v] then
						if t5.els[v].Value then
							t5.els[v]:Set(false)
						end
					end
				end)
			end

			t3.autoBot = false
			t3.autoRated = false
			t3.fullFarm = false
		end

		return
	end

	if t63.inTutorial() then
		Farm.note = "Finish the game's tutorial first"

		return
	end

	if Farm.waiting and os.clock() - Farm.waitAt < 15 then
		Farm.note = "Starting a game"

		return
	end

	Farm.waiting = false

	if os.clock() < Farm.nextAt then
		Farm.note = "Next game in " .. math.ceil(Farm.nextAt - os.clock()) .. "s"

		return
	end

	local v646, v647 = t63.tracks()

	if v43("autoRated") then
		if Farm.searching and os.clock() - Farm.searchAt < 180 then
			Farm.note = "Searching for a rated opponent"

			return
		end

		t63.battle("quick", v646, v647, Farm.MODE_KEY[t3.ratedMode or "Any Mode"] or "Any")

		local now = os.clock()

		Farm.searching = true
		Farm.searchAt = now
		Farm.note = "Searching for a rated opponent"

		return
	end

	local botTier = t3.botTier or "Hard"
	local botColor = t3.botColor or "White"

	if botColor == "Random" then
		botColor = math.random() < 0.5 and "White" or "Black"
	end

	t63.battle("bot", botColor == "Black" and "b" or "w", botTier, v646, v647)

	local now = os.clock()

	Farm.waiting = true
	Farm.waitAt = now
	Farm.note = "Starting a " .. botTier .. " bot game"
end
t4.Farm.cancelSearch = function()
	t63.battle("cancelQuick")
	t4.Farm.searching = false
end
t64.items = function()
	local Collection = t63.mod("Collection")

	return Collection and Collection.items or {}
end
t64.owned = function(p95)
	local Collection = t63.mod("Collection")
	local v654 = Collection and Collection.items[p95]

	if v654 and v654.tier == 0 then
		return true
	end

	local profile = t64.profile

	return profile ~= nil and type(profile.owned) == "table" and profile.owned[p95] ~= nil and profile.owned[p95] ~= false
end
t64.onEvent = function(p96, p97, p98)
	local v656 = type(p97) == "table" and p97
	local op = (v656 or {}).op

	if type(p96) == "table" then
		local profile = t64.profile

		if t2.coinsStart == nil and tonumber(p96.coins) then
			t2.coinsStart = tonumber(p96.coins)
		end

		if op == "roll" and profile and type(profile.owned) == "table" and type(p96.owned) == "table" and not p98 then
			local t73 = {}
			local Collection = t63.mod("Collection")

			for k in pairs(p96.owned) do
				if not profile.owned[k] then
					local v662 = Collection and Collection.items[k]

					table.insert(t73, v662 and v662.name or tostring(k))
				end
			end

			local v663 = v58(p96.dust, 0) - v58(profile.dust, 0)

			if #t73 > 0 then
				t64.lastRoll = "New: " .. table.concat(t73, ", ")
			elseif v663 > 0 then
				t64.lastRoll = "Duplicate, +" .. v663 .. " shards"
			else
				t64.lastRoll = "Rolled"
			end

			t2.rolls += 1
			t8.add("Roll: " .. t64.lastRoll, "roll" .. t2.rolls)
			task.spawn(pcall, t4.Hook.roll, t64.lastRoll, #t73 > 0)
		end

		if op == "craft" and not p98 then
			t2.crafts += 1
		end

		t64.profile = p96
	end

	if p98 then
		t64.note = tostring(p98)

		if op == "roll" then
			v57("autoroll", 30)
		elseif op == "craft" then
			v57("autocraft", 30)
		end
	end

	if op == t64.pending or p98 then
		t64.pending = nil
	end
end
t64.coins = function()
	return t64.profile and v58(t64.profile.coins, 0) or nil
end
t64.shards = function()
	return t64.profile and v58(t64.profile.dust, 0) or nil
end
t64.request = function(p99, ...)
	if t64.pending then
		if os.clock() - t64.pendingAt < 10 then
			return false
		end
	end

	local now = os.clock()

	t64.pending = p99
	t64.pendingAt = now

	return t63.collection(p99, ...)
end
t64.craftable = function()
	local Collection = t63.mod("Collection")

	if not Collection or not t64.profile then
		return {}
	end

	local t74 = {}
	local craftSlots = t3.craftSlots or {}
	local v668 = next(craftSlots) == nil or v43("fullFarm") and not v43("autoCraft")

	for k, item in pairs(Collection.items) do
		if type(item) == "table" and item.slot ~= "Phonk" and type(item.tier) == "number" and item.tier >= 1 and Collection.cost[item.tier] and not t64.owned(k) and (v668 or craftSlots[tostring(item.slot)]) then
			table.insert(t74, {
				id = k,
				name = item.name,
				cost = Collection.cost[item.tier],
				slot = item.slot
			})
		end
	end

	table.sort(t74, function(p100, p101)
		if p100.cost == p101.cost then
			return tostring(p100.name) < tostring(p101.name)
		end

		return p100.cost < p101.cost
	end)

	return t74
end
t64.slots = function()
	local Collection = t63.mod("Collection")
	local t75 = {}
	local t76 = {}
	local items = Collection and Collection.items

	items = items or {}

	for _, item in pairs(items) do
		if type(item) == "table" and item.slot and item.slot ~= "Phonk" and type(item.tier) == "number" and item.tier >= 1 and Collection.cost[item.tier] and not t75[item.slot] then
			t75[item.slot] = true
			table.insert(t76, tostring(item.slot))
		end
	end

	return v79(t76)
end
t64.step = function()
	if not t64.profile then
		if not v55("collload", 12) then
			t63.collection("load")
		end

		t64.note = "Loading your inventory"

		return
	end

	if t64.pending and os.clock() - t64.pendingAt > 10 then
		t64.pending = nil
	end

	if t64.pending then
		return
	end

	local Collection = t63.mod("Collection")
	local roll = Collection and Collection.coins and Collection.coins.roll or 100

	if t4.ff("autoRoll") and not v55("autoroll") then
		local v679 = t64.coins() or 0

		if roll + v58(t3.rollKeep, 0) <= v679 then
			t64.request("roll")
			v57("autoroll", 2.5)
			t64.note = "Rolling"

			return
		end

		t64.note = "Waiting for " .. roll + v58(t3.rollKeep, 0) .. " coins to roll"
	end

	if t4.ff("autoCraft") and not v55("autocraft") then
		local v680 = t64.craftable()
		local v681 = t64.shards() or 0

		for _, v in ipairs(v680) do
			if not (v.cost <= v681) then
				continue
			end

			t64.request("craft", v.id)
			v57("autocraft", 3)
			t64.note = "Unlocking " .. tostring(v.name)
			t8.add("Unlocked " .. tostring(v.name) .. " for " .. v.cost .. " shards", "craft" .. tostring(v.id))

			return
		end

		if #v680 > 0 then
			t64.note = "Next unlock: " .. tostring(v680[1].name) .. " (" .. v680[1].cost .. " shards)"
		end
	end
end
t64.trackList = function(p102)
	local Collection = t63.mod("Collection")
	local t77 = {}

	if not Collection then
		return t77
	end

	local v686 = Collection.sides[p102] or {}

	for _, v in ipairs(v686) do
		local v689 = Collection.tracks[v]
		local v690 = v689 and Collection.items[v689]

		if v690 and t64.owned(v689) then
			table.insert(t77, tostring(v690.name))
		end
	end

	return t77
end
t64.equipTrack = function(p103, p104)
	local Collection = t63.mod("Collection")

	if Collection then
		if p104 then
			local ipairs_ = ipairs
			local v693 = Collection.sides[p103] or {}

			for _, v in ipairs_(v693) do
				local v696 = Collection.tracks[v]
				local v697 = v696 and Collection.items[v696]

				if v697 and tostring(v697.name) == p104 then
					return t63.collection("equip", v696, p103)
				end
			end

			return false
		end
	end

	return false
end
t64.cosmeticList = function()
	local Collection = t63.mod("Collection")
	local t78 = {}
	local items = Collection and Collection.items or {}

	for k, item in pairs(items) do
		if type(item) == "table" and item.slot and item.slot ~= "Phonk" and item.name then
			if t64.owned(k) then
				table.insert(t78, tostring(item.slot) .. ": " .. tostring(item.name))
			end
		end
	end

	return v79(t78)
end
t64.equipCosmetic = function(p105)
	local Collection = t63.mod("Collection")

	if not Collection or type(p105) ~= "string" then
		return false
	end

	for k, item in pairs(Collection.items) do
		if type(item) == "table" and item.slot and item.name and tostring(item.slot) .. ": " .. tostring(item.name) == p105 then
			return t63.collection("equip", k)
		end
	end

	return false
end
t64.challenges = function()
	local Progression = t63.mod("Progression")
	local profile = t64.profile

	if not Progression or not profile then
		return "Loading"
	end

	local challenges = type(profile.challenges) == "table" and profile.challenges or {}
	local v709 = tonumber(challenges.day)

	if not v709 then
		return "Play a game to load today's challenges"
	end

	local ok, result = pcall(Progression.goals, v709)

	if not ok or type(result) ~= "table" then
		return "Unknown"
	end

	local t79 = {}

	for _, v in ipairs(result) do
		local v715 = math.min(v58(challenges[v.key], 0), v58(v.target, 1))

		table.insert(t79, tostring(v.title) .. ": " .. v715 .. "/" .. tostring(v.target) .. (v715 >= v58(v.target, 1) and " (done)" or " (+" .. tostring(v.coins) .. " coins)"))
	end

	return table.concat(t79, "\n")
end

local t80

t80 = {
	root = nil,
	parts = {},
	stage = function()
		local v717 = t63.gui()
		local Backdrop = v717 and v717:FindFirstChild("Backdrop")
		local Stage = Backdrop and Backdrop:FindFirstChild("Stage")

		return Stage, Stage and Stage:FindFirstChild("Board")
	end,
	flipped = function()
		local cur = t65.cur

		if cur and (cur.color == "w" or cur.color == "b") then
			return cur.color == "b"
		end

		return t63.attr("PlayerSide") == "b"
	end,
	point = function(p106)
		local v721 = p106:byte(1) - 96.5
		local v722 = 8.5 - tonumber(p106:sub(2))

		if t80.flipped() then
			return 8 - v721, 8 - v722
		end

		return v721, v722
	end
}
t80.clear = function()
	if t80.root then
		pcall(function()
			t80.root:Destroy()
		end)
	end

	t80.root = nil
	t80.parts = {}
	t80.drawn = {}
end
t80.ensure = function()
	local v723, v724 = t80.stage()

	if not v723 or not v724 then
		t80.clear()

		return nil
	end

	if not t80.root or t80.root.Parent ~= v723 then
		t80.clear()

		local Frame = Instance.new("Frame")

		Frame.Name = "NEOXHints"
		Frame.BackgroundTransparency = 1
		Frame.BorderSizePixel = 0
		Frame.ZIndex = 60
		pcall(function()
			Frame.Interactable = false
		end)
		Frame.Active = false
		Frame.Parent = v723
		t80.root = Frame
		t80.parts = {}
	end

	local root = t80.root

	if root.AnchorPoint ~= v724.AnchorPoint then
		root.AnchorPoint = v724.AnchorPoint
	end

	if root.Position ~= v724.Position then
		root.Position = v724.Position
	end

	if root.Size ~= v724.Size then
		root.Size = v724.Size
	end

	if root.Rotation ~= v724.Rotation then
		root.Rotation = v724.Rotation
	end

	return root
end
t80.part = function(p107, p108, p109)
	local instance = t80.parts[p107]

	if not instance or not instance.Parent then
		instance = Instance.new(p108)
		instance.Name = p107
		instance.BorderSizePixel = 0
		pcall(function()
			instance.Interactable = false
		end)
		instance.Parent = t80.root
		t80.parts[p107] = instance

		if p109.corner then
			local UICorner = Instance.new("UICorner")

			UICorner.CornerRadius = p109.corner
			UICorner.Parent = instance
		end
	end

	for k, v in pairs(p109) do
		if k ~= "corner" then
			instance[k] = v
		end
	end

	return instance
end
t80.hide = function(p110)
	t80.drawn[p110] = nil

	for k, part in pairs(t80.parts) do
		if k:sub(1, #p110) == p110 and part.Parent then
			part.Visible = false
		end
	end
end
t80.drawn = {}
t80.arrow = function(p111, p112, p113, p114)
	local v733 = p112 .. p113 .. tostring(t80.flipped())
	local v734 = t80.parts[p111 .. "Head"]

	if t80.drawn[p111] == v733 and v734 then
		if v734.Parent and v734.Visible then
			return
		end
	end

	t80.drawn[p111] = v733

	local v735, v736 = t80.point(p112)
	local v737, v738 = t80.point(p113)

	for i, v in ipairs({
		{
			v735,
			v736
		},
		{
			v737,
			v738
		}
	}) do
		t80.part(p111 .. "Sq" .. i, "Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(v[1] / 8, v[2] / 8),
			Size = UDim2.fromScale(0.125, 0.125),
			BackgroundColor3 = p114,
			BackgroundTransparency = i == 1 and 0.72 or 0.55,
			ZIndex = 61,
			Visible = true
		})
	end

	local v741 = v737 - v735
	local v742 = v738 - v736
	local v743 = math.sqrt(v741 * v741 + v742 * v742)
	local v744 = v741 / v743
	local v745 = v742 / v743
	local v746 = math.deg(math.atan2(v742, v741))
	local v747 = math.max(v743 - 0.1, 0.59597979746446661)
	local v748 = math.max(v747 - 0.3959797974644666 + 0.04, 0.1)

	t80.part(p111 .. "Line", "Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale((v735 + v744 * v748 / 2) / 8, (v736 + v745 * v748 / 2) / 8),
		Size = UDim2.fromScale(v748 / 8, 0.024),
		Rotation = v746,
		BackgroundColor3 = p114,
		BackgroundTransparency = 0.1,
		ZIndex = 62,
		Visible = true
	})

	local v749 = t80.part(p111 .. "Head", "Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale((v735 + v744 * (v747 - 0.3959797974644666)) / 8, (v736 + v745 * (v747 - 0.3959797974644666)) / 8),
		Size = UDim2.fromScale(0.07, 0.07),
		Rotation = v746 - 45,
		BackgroundColor3 = p114,
		BackgroundTransparency = 0.1,
		ZIndex = 63,
		Visible = true
	})

	if not v749:FindFirstChildOfClass("UIGradient") then
		local UIGradient = Instance.new("UIGradient")

		UIGradient.Rotation = 45
		UIGradient.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.499, 1),
			NumberSequenceKeypoint.new(0.5, 0),
			NumberSequenceKeypoint.new(1, 0)
		})
		UIGradient.Parent = v749
	end
end
t80.evalBar = function(p115)
	local v751 = t80.flipped()
	local eval = string.format("%.3f", p115) .. tostring(v751)
	local EvalFill = t80.parts.EvalFill

	if t80.drawn.Eval == eval and EvalFill and EvalFill.Parent and EvalFill.Visible then
		return
	end

	t80.drawn.Eval = eval
	t80.part("EvalBack", "Frame", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(0, -10, 0, 0),
		Size = UDim2.new(0, 10, 1, 0),
		BackgroundColor3 = Color3.fromRGB(28, 28, 32),
		BackgroundTransparency = 0,
		ZIndex = 61,
		Visible = true,
		corner = UDim.new(0, 3)
	})

	local v754 = math.clamp(p115, 0.02, 0.98)

	t80.part("EvalFill", "Frame", {
		AnchorPoint = v751 and Vector2.new(1, 0) or Vector2.new(1, 1),
		Position = v751 and UDim2.new(0, -10, 0, 0) or UDim2.new(0, -10, 1, 0),
		Size = UDim2.new(0, 10, v754, 0),
		BackgroundColor3 = Color3.fromRGB(236, 236, 240),
		BackgroundTransparency = 0,
		ZIndex = 62,
		Visible = true,
		corner = UDim.new(0, 3)
	})
end
t80.GREEN = Color3.fromRGB(96, 214, 120)
t80.RED = Color3.fromRGB(240, 96, 96)
t80.ALT = Color3.fromRGB(150, 200, 235)
t80.step = function()
	if not (not not (v43("hintBest") or v43("hintOpponent") or v43("hintEval") or v43("hintTop")) and t65.active()) then
		t80.clear()

		return
	end

	if not t80.ensure() then
		return
	end

	local state = t65.state
	local v756 = t67.result(state)
	local v757 = t65.myTurn()

	if v756 and v757 and v43("hintBest") then
		t80.arrow("Best", v756.from, v756.to, t80.GREEN)
	else
		t80.hide("Best")
	end

	local alternatives = v756 and v757 and v43("hintTop") and v756.alternatives or nil

	for i = 1, 2 do
		local v760 = alternatives and alternatives[i + 1]

		if v760 and v756.alternatives[1].score - v760.score <= 150 then
			local v761, v762 = v453.moveInfo(v760.move)

			if v761 == v756.from and v762 == v756.to then
				t80.hide("Alt" .. i)
			else
				t80.arrow("Alt" .. i, v761, v762, t80.ALT)
			end
		else
			t80.hide("Alt" .. i)
		end
	end

	if v756 and not v757 and v43("hintOpponent") then
		t80.arrow("Opp", v756.from, v756.to, t80.RED)
	else
		t80.hide("Opp")
	end

	if v43("hintEval") then
		local live = v756 or t67.live and t67.key == t67.posKey(state) and t67.live or nil

		if live then
			t80.evalBar(t67.whiteShare(live, state))
		end
	else
		t80.hide("Eval")
	end
end
t4.FUI = {
	bg = Color3.fromRGB(15, 16, 19),
	panel = Color3.fromRGB(21, 22, 26),
	line = Color3.fromRGB(37, 39, 46),
	text = Color3.fromRGB(234, 235, 238),
	dim = Color3.fromRGB(150, 154, 164),
	faint = Color3.fromRGB(98, 102, 112),
	accent = Color3.fromRGB(96, 165, 250)
}
t4.FUI.new = function(p116, p117, p118)
	local instance = Instance.new(p116)
	local v765 = p117 or {}

	for k, v in pairs(v765) do
		instance[k] = v
	end

	if p118 then
		instance.Parent = p118
	end

	return instance
end
t4.FUI.mount = function(p119)
	if pcall(function()
		if type(gethui) == "function" then
			p119.Parent = gethui()
		else
			p119.Parent = game:GetService("CoreGui")
		end
	end) then
		if not p119.Parent then
			p119.Parent = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		end
	else
		p119.Parent = LocalPlayer:FindFirstChildOfClass("PlayerGui")

		return
	end
end
t4.Panel = {
	gui = nil,
	rows = {}
}
t4.Panel.close = function()
	local Panel = t4.Panel
	local conns = Panel.conns
	local v770, v771, v772 = ipairs(conns or {})
	local v773 = geniter(v770, v771, v772)
	local v774 = table.pack(v773())

	if v774[1] then
		local v775 = v774[3]

		while true do
			pcall(function()
				v775:Disconnect()
			end)

			local v776 = table.pack(v773())

			if not v776[1] then
				break
			end

			v775 = v776[3]
		end
	end

	Panel.conns = {}

	if Panel.gui then
		pcall(function()
			Panel.gui:Destroy()
		end)
	end

	Panel.gui = nil
	Panel.rows = {}
end
t4.Panel.build = function()
	local Panel = t4.Panel
	local FUI = t4.FUI

	Panel.close()

	local ScreenGui = FUI.new("ScreenGui", {
		Name = "NEOXEngine",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 90,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	})

	FUI.mount(ScreenGui)

	local Frame = FUI.new("Frame", {
		Size = UDim2.fromOffset(250, 128),
		Position = UDim2.new(1, -270, 0, 90),
		BackgroundColor3 = FUI.bg,
		BorderSizePixel = 0,
		Active = true
	}, ScreenGui)

	FUI.new("UICorner", {
		CornerRadius = UDim.new(0, 8)
	}, Frame)
	FUI.new("UIStroke", {
		Color = FUI.line,
		Thickness = 1
	}, Frame)

	local Frame2 = FUI.new("Frame", {
		Size = UDim2.new(1, 0, 0, 34),
		BackgroundTransparency = 1,
		Active = true
	}, Frame)

	FUI.new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(14, 0),
		Size = UDim2.new(1, -28, 1, 0),
		Text = "Engine",
		TextColor3 = FUI.text,
		TextSize = 14,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left
	}, Frame2)
	FUI.new("Frame", {
		Size = UDim2.new(1, 0, 0, 1),
		Position = UDim2.fromOffset(0, 34),
		BackgroundColor3 = FUI.line,
		BorderSizePixel = 0
	}, Frame)

	for i, v in ipairs({
		"Best Move",
		"Evaluation",
		"Depth",
		"Status"
	}) do
		local v784 = 42 + (i - 1) * 20

		FUI.new("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(14, v784),
			Size = UDim2.fromOffset(84, 18),
			Text = v,
			TextColor3 = FUI.faint,
			TextSize = 12,
			Font = Enum.Font.GothamMedium,
			TextXAlignment = Enum.TextXAlignment.Left
		}, Frame)
		Panel.rows[i] = FUI.new("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(100, v784),
			Size = UDim2.new(1, -114, 0, 18),
			Text = "...",
			TextColor3 = FUI.text,
			TextSize = 12,
			Font = Enum.Font.GothamMedium,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd
		}, Frame)
	end

	Panel.conns = {}

	local u785
	local u786
	local u787

	Frame2.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			local Position = input.Position
			local Position2 = Frame.Position

			u785 = true
			u786 = Position
			u787 = Position2

			return
		elseif input.UserInputType == Enum.UserInputType.Touch then
			local Position = input.Position
			local Position2 = Frame.Position

			u785 = true
			u786 = Position
			u787 = Position2
		end
	end)
	table.insert(Panel.conns, UserInputService.InputChanged:Connect(function(input)
		if u785 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local v792 = input.Position - u786

			Frame.Position = UDim2.new(u787.X.Scale, u787.X.Offset + v792.X, u787.Y.Scale, u787.Y.Offset + v792.Y)
		end
	end))
	table.insert(Panel.conns, UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			u785 = false

			return
		elseif input.UserInputType == Enum.UserInputType.Touch then
			u785 = false
		end
	end))
	Panel.gui = ScreenGui
end
t4.Panel.step = function()
	local Panel = t4.Panel

	if not v43("hintPanel") then
		if Panel.gui then
			Panel.close()
		end

		return
	end

	if not Panel.gui or not Panel.gui.Parent then
		Panel.build()
	end

	local state = t65.state
	local v795 = t65.active()
	local v796 = v795 and t67.result(state) or nil
	local live = v795 and t67.live

	if live then
		live = t67.key == (state and t67.posKey(state))
	end

	local live2 = v796 or live and t67.live or nil

	local function v799(p120, p121)
		if Panel.rows[p120] and Panel.rows[p120].Text ~= p121 then
			Panel.rows[p120].Text = p121
		end
	end

	if not v795 then
		v799(1, "...")
		v799(2, "...")
		v799(3, "...")
		v799(4, t65.cur and "Game over" or "Waiting for a match")

		return
	end

	local v800 = t65.myTurn() and "" or " (their move)"
	local v801 = v799
	local n40 = 1
	local v803 = live2

	if v803 then
		v803 = live2.from .. " to " .. live2.to .. (live2.promotion and " = " .. live2.promotion:upper() or "") .. v800
	end

	v801(n40, v803 or "...")
	v799(2, live2 and t67.scoreText(live2, state) or "...")

	local v804 = v799
	local n41 = 3
	local v806 = live2

	if v806 then
		v806 = tostring(live2.depth) .. (v796 and v796.nodes and "   " .. v66(v796.nodes) .. " nodes" or "")
	end

	v804(n41, v806 or "...")
	v799(4, v796 and "Ready" or t67.busy and "Thinking" or "Idle")
end
t4.Hook = {}
t4.Hook.request = function()
	local request_ = syn and syn.request or http and http.request or http_request

	request_ = request_ or request

	return type(request_) == "function" and request_ or nil
end
t4.Hook.post = function(p122, p123, p124)
	local v808 = tostring(t3.webhookUrl or "")

	if not v808:match("^https://") then
		return false
	end

	local v809 = t4.Hook.request()

	if v809 then
		return (pcall(v809, {
			Url = v808,
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json"
			},
			Body = HttpService:JSONEncode({
				username = "NEOX HUB",
				embeds = { {
					title = p122,
					description = p123,
					color = p124 or 6334460,
					footer = {
						text = "NEOX HUB | Phonk Chess | " .. LocalPlayer.Name
					},
					timestamp = DateTime.now():ToIsoDate()
				} }
			})
		}))
	end

	return false
end
t4.Hook.result = function(p125, p126, p127)
	if not v43("hookResults") then
		return
	end

	local bot = p127

	if bot then
		bot = p127.bot

		if bot then
			bot = tostring(p127.tier or "Bot") .. " bot"
		end

		if not bot then
			bot = tostring(p127.name or "Player")
		end
	end

	bot = bot or "?"

	local t81 = {
		"**Result:** " .. p125 .. " (" .. p126 .. ")",
		"**Opponent:** " .. bot,
		"**Session:** " .. t2.wins .. "W " .. t2.losses .. "L " .. t2.draws .. "D",
		"**Elo:** " .. tostring(t63.elo() or "?"),
		"**Coins:** " .. tostring(t64.coins() or "?")
	}

	t4.Hook.post("Game Finished", table.concat(t81, "\n"), p125 == "Win" and 5025616 or p125 == "Loss" and 15684432 or 12632256)
end
t4.Hook.roll = function(p128, p129)
	if not v43("hookRolls") then
		return
	end

	t4.Hook.post(p129 and "New Phonk Unlocked" or "Roll", tostring(p128) .. "\n**Coins left:** " .. tostring(t64.coins() or "?"), p129 and 16766720 or 9807270)
end
t4.Misc = {
	muted = setmetatable({}, {
		__mode = "k"
	}),
	cpuOff = false,
	fpsSet = false
}
t4.Misc.silence = function(p130)
	if not v43("muteGame") then
		return
	end

	if p130:IsA("AudioPlayer") or p130:IsA("Sound") then
		local Misc = t4.Misc

		if Misc.muted[p130] == nil then
			Misc.muted[p130] = p130.Volume
		end

		if p130.Volume ~= 0 then
			p130.Volume = 0
		end
	end
end
t4.Misc.muteStep = function()
	local Misc = t4.Misc
	local v819 = t63.gui()

	if v43("muteGame") then
		if v819 and Misc.watched ~= v819 then
			Misc.watched = v819

			if Misc.addConn then
				pcall(function()
					Misc.addConn:Disconnect()
				end)
			end

			Misc.addConn = v819.DescendantAdded:Connect(function(descendant)
				pcall(t4.Misc.silence, descendant)
			end)
			table.insert(t6, Misc.addConn)

			for i, descendant in ipairs(v819:GetDescendants()) do
				pcall(t4.Misc.silence, descendant)

				if i % 400 == 0 then
					task.wait()
				end
			end
		end

		for k in pairs(Misc.muted) do
			if k.Parent and k.Volume ~= 0 then
				pcall(function()
					k.Volume = 0
				end)
			end
		end
	else
		if Misc.addConn then
			pcall(function()
				Misc.addConn:Disconnect()
			end)
			Misc.addConn = nil
			Misc.watched = nil
		end

		for k, v in pairs(Misc.muted) do
			pcall(function()
				k.Volume = v
			end)
			Misc.muted[k] = nil
		end
	end
end
t4.Misc.cpuStep = function()
	local Misc = t4.Misc
	local v826 = v43("lowCpu")

	if v826 ~= Misc.cpuOff then
		Misc.cpuOff = v826
		pcall(function()
			RunService:Set3dRenderingEnabled(not v826)
		end)
	end

	if v43("fpsOn") then
		if type(setfpscap) == "function" then
			pcall(setfpscap, math.clamp(v58(t3.fpsCap, 60), 5, 360))
			Misc.fpsSet = true
		end
	elseif Misc.fpsSet then
		Misc.fpsSet = false

		if type(setfpscap) == "function" then
			pcall(setfpscap, 0)
		end
	end

	local v827 = t63.gui()

	if v827 and v43("coachHints") and v827:GetAttribute("CoachHints") ~= true then
		pcall(v827.SetAttribute, v827, "CoachHints", true)
	end
end

local s2 = "rejoin"

local function v829()
	pcall(function()
		TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
	end)
end

t4.Misc[s2] = v829
t4.Misc.hop = function()
	local ok, result = pcall(game.HttpGet, game, "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100")

	if ok and type(result) == "string" then
		local ok2, result2 = pcall(HttpService.JSONDecode, HttpService, result)

		if ok2 and type(result2) == "table" then
			if type(result2.data) == "table" then
				local t82 = {}

				for _, v in ipairs(result2.data) do
					if type(v) == "table" and v.id ~= game.JobId and v58(v.playing, 0) < v58(v.maxPlayers, 0) then
						table.insert(t82, v.id)
					end
				end

				if #t82 > 0 then
					pcall(function()
						TeleportService:TeleportToPlaceInstance(game.PlaceId, t82[math.random(1, #t82)], LocalPlayer)
					end)

					return
				end
			end
		end
	end

	pcall(function()
		TeleportService:Teleport(game.PlaceId, LocalPlayer)
	end)
end
t4.Stats = {}
t4.Stats.winRate = function()
	if t2.games == 0 then
		return "0%"
	end

	return math.floor(t2.wins / t2.games * 100 + 0.5) .. "%"
end
t4.Stats.eloText = function()
	local v837 = t63.elo()

	if not v837 then
		return "Unknown"
	end

	if t2.eloStart == nil then
		t2.eloStart = v837
	end

	local v838 = v837 - t2.eloStart
	local v839 = t63.rankName(v837)

	return tostring(v837) .. (v839 and " (" .. v839 .. ")" or "") .. (v838 ~= 0 and string.format("  %+d this session", v838) or "")
end
t4.Stats.coinsText = function()
	local v840 = t64.coins()

	if not v840 then
		return "Loading"
	end

	local v841 = t2.coinsStart and v840 - t2.coinsStart or 0

	return v66(v840) .. (v841 ~= 0 and string.format("  (%+d this session)", v841) or "")
end
t4.Stats.perHour = function()
	return string.format("%.1f", t2.games / math.max((os.clock() - t2.startClock) / 3600, 0.016666666666666666))
end
t4.Panic = {}
t4.Panic.go = function()
	for _, v in ipairs({
		"FullFarm",
		"AutoPlayBot",
		"AutoPlayPlayers",
		"AutoBot",
		"AutoRated",
		"AutoRoll",
		"AutoCraft",
		"HintBest",
		"HintOpponent",
		"HintTop",
		"HintEval",
		"HintPanel"
	}) do
		pcall(function()
			if t5.els[v] then
				if t5.els[v].Value then
					t5.els[v]:Set(false)
				end
			end
		end)
	end

	for k, v in pairs(t3) do
		if v == true then
			t3[k] = false
		end
	end

	pcall(t4.Farm.cancelSearch)
	t80.clear()
	t4.Panel.close()
end
t63.hook = function()
	local ChessBattle = ReplicatedStorage:WaitForChild("ChessBattle", 30)

	if ChessBattle and t2.alive then
		v46(ChessBattle.OnClientEvent, t65.onBattle)
	end

	local ChessCollection = ReplicatedStorage:WaitForChild("ChessCollection", 30)

	if ChessCollection and t2.alive then
		v46(ChessCollection.OnClientEvent, t64.onEvent)
	end
end
t4.AutoExec = {
	file = "NEOX HUB/PhonkChess_AutoExec.txt",
	queued = false
}
t4.AutoExec.CODE = [[if not game:IsLoaded() then
    game.Loaded:Wait()
end
local ok, v = pcall(readfile, "NEOX HUB/PhonkChess_AutoExec.txt")
if ok and v == "on" then
    task.wait(2)
    loadstring(game:HttpGet("https://api.neoxsoftworks.eu/loader", true))()
end
]]
t4.AutoExec.queueFn = function()
	local queue_on_teleport_ = syn and syn.queue_on_teleport or queue_on_teleport or queueonteleport or fluxus and fluxus.queue_on_teleport

	return type(queue_on_teleport_) == "function" and queue_on_teleport_ or nil
end
t4.AutoExec.write = function(p131)
	pcall(function()
		if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder("NEOX HUB") then
			makefolder("NEOX HUB")
		end

		if type(writefile) == "function" then
			writefile(t4.AutoExec.file, p131 and "on" or "off")
		end
	end)
end
t4.AutoExec.queue = function()
	local AutoExec = t4.AutoExec

	if AutoExec.queued or not v43("autoExec") then
		return
	end

	local v850 = AutoExec.queueFn()

	if v850 then
		if pcall(v850, AutoExec.CODE) then
			AutoExec.queued = true
		end
	end
end
t4.AutoExec.set = function(p132)
	t4.AutoExec.write(p132)

	if p132 then
		if not t4.AutoExec.queueFn() or type(writefile) ~= "function" then
			v54("Auto Execute", "Your executor does not support this.", "Warning")

			return
		end

		t4.AutoExec.queue()
	end
end
t4.AutoExec.onTeleport = function(p133)
	if p133 == Enum.TeleportState.Started or p133 == Enum.TeleportState.InProgress then
		t4.AutoExec.queue()
	end
end
t4.Rejoin = {
	at = 0
}
t4.Rejoin.onError = function()
	if not v43("autoRejoin") then
		return
	end

	local GuiService = game:GetService("GuiService")
	local s3 = ""

	pcall(function()
		s3 = GuiService:GetErrorMessage()
	end)

	if s3 == "" or os.clock() - t4.Rejoin.at < 20 then
		return
	end

	t4.Rejoin.at = os.clock()
	t4.AutoExec.queue()
	task.wait(3)
	pcall(function()
		TeleportService:Teleport(game.PlaceId, LocalPlayer)
	end)
end
t4.Hook.lastSummary = os.clock()
t4.Hook.summaryStep = function()
	if not v43("hookSummary") then
		t4.Hook.lastSummary = os.clock()

		return
	end

	if os.clock() - t4.Hook.lastSummary < 1800 then
		return
	end

	t4.Hook.lastSummary = os.clock()

	local t83 = {
		"**Time:** " .. v60(os.clock() - t2.startClock),
		"**Games:** " .. t2.games .. " (" .. t2.wins .. "W " .. t2.losses .. "L " .. t2.draws .. "D)",
		"**Elo:** " .. t4.Stats.eloText(),
		"**Coins:** " .. t4.Stats.coinsText(),
		"**Rolls:** " .. t2.rolls
	}

	t4.Hook.post("Session Summary", table.concat(t83, "\n"), 6334460)
end
t4.Neox = {
	base = "https://neoxsoftworks.eu/api/neoxid",
	live = false,
	at = -1000,
	tryAt = -1000,
	note = "Off",
	result = nil,
	matchId = nil
}
t4.Neox.req = function(p134, p135)
	local v859 = t4.Hook.request()

	if not v859 then
		return nil, "Your executor can not send web requests"
	end

	local ok, result = pcall(v859, {
		Url = t4.Neox.base .. p134,
		Method = "POST",
		Headers = {
			["Content-Type"] = "application/json"
		},
		Body = HttpService:JSONEncode(p135)
	})

	if not ok or type(result) ~= "table" then
		return nil, "Could not reach the NEOX server"
	end

	local ok2, result2 = pcall(HttpService.JSONDecode, HttpService, tostring(result.Body or ""))

	if not ok2 or type(result2) ~= "table" then
		return nil, "Could not reach the NEOX server"
	end

	if result2.ok == true then
		return result2, nil
	end

	return nil, tostring(result2.error or "error")
end
t4.Neox.me = function()
	return {
		game = "phonkchess",
		name = LocalPlayer.Name,
		display = LocalPlayer.DisplayName
	}
end
t4.Neox.identity = function()
	local genv = getgenv and getgenv()

	genv = genv or _G

	local NEOX_ACTIVE_HWID = genv.NEOX_ACTIVE_HWID

	if type(NEOX_ACTIVE_HWID) ~= "string" or NEOX_ACTIVE_HWID == "" then
		pcall(function()
			NEOX_ACTIVE_HWID = game:GetService("RbxAnalyticsService"):GetClientId()
		end)
	end

	local NEOX_ACTIVE_KEY = genv.NEOX_ACTIVE_KEY

	if type(NEOX_ACTIVE_KEY) ~= "string" or NEOX_ACTIVE_KEY == "" then
		pcall(function()
			if type(isfile) == "function" and isfile("neoxkey.txt") then
				NEOX_ACTIVE_KEY = readfile("neoxkey.txt")
			end
		end)
	end

	NEOX_ACTIVE_KEY = type(NEOX_ACTIVE_KEY) == "string" and NEOX_ACTIVE_KEY:gsub("%s", "") or ""

	local v867 = NEOX_ACTIVE_HWID or ""

	return tostring(v867), NEOX_ACTIVE_KEY
end
t4.Neox.pingStep = function()
	local v868 = t4.Neox.live and os.clock() - t4.Neox.at >= 300

	if v868 or not t4.Neox.live and os.clock() - t4.Neox.tryAt >= 30 then
		t4.Neox.tryAt = os.clock()

		local ping, v870 = t4.Neox.req("/ping", t4.Neox.me())

		t4.Neox.live = ping ~= nil

		if ping then
			t4.Neox.at = os.clock()
		else
			t4.Neox.note = "Could not reach the NEOX player check: " .. tostring(v870)
		end
	end
end
t4.Neox.targets = function(p136)
	local t84 = {}
	local t85 = {}

	local function v873(p137)
		local v874 = tostring(p137 or "")

		if not (v874 == "" or t85[v874:lower()]) then
			t85[v874:lower()] = true
			table.insert(t84, v874)
		end
	end

	v873(p136)

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and (player.Name == p136 or player.DisplayName == p136) then
			v873(player.Name)
			v873(player.DisplayName)
		end
	end

	return t84
end
t4.Neox.checkStep = function()
	if not t5.prem then
		t4.Neox.note = "NEOX Player Check is a Premium feature. Get Premium at neoxsoftworks.eu/getneox"

		return
	end

	local cur = t65.cur

	if not cur or t65.kind() ~= "player" then
		t4.Neox.note = t4.Neox.live and "Ready. You will see it here when you play a real player." or "Connecting to the NEOX player check..."

		return
	end

	if not t4.Neox.live then
		return
	end

	local matchId = tostring(cur.id or cur.name or "")

	if t4.Neox.matchId == matchId and t4.Neox.result ~= nil then
		return
	end

	if v55("neoxCheck" .. matchId, 10) then
		return
	end

	local v879 = tostring(cur.name or "")

	if v879 == "" then
		t4.Neox.note = "Could not read your opponent's name"

		return
	end

	local v880 = t4.Neox.me()

	v880.targets = t4.Neox.targets(v879)

	local v881, v882 = t4.Neox.identity()

	v880.hwid = v881
	v880.key = v882

	local check, v884 = t4.Neox.req("/check", v880)

	if not check then
		if v884 == "opt_in" then
			t4.Neox.live = false
		end

		if v884 == "not_premium" then
			local Neox = t4.Neox

			t4.Neox.matchId = matchId
			Neox.result = false
			t4.Neox.note = "The NEOX server could not confirm your Premium. Re-execute the script, or ask in our Discord."

			return
		end

		t4.Neox.note = "Could not check your opponent: " .. tostring(v884)

		return
	end

	local result = false
	local results = type(check.results) == "table" and check.results or {}

	for _, result2 in pairs(results) do
		if result2 == true then
			result = true
		end
	end

	local Neox = t4.Neox

	t4.Neox.matchId = matchId
	Neox.result = result

	if result then
		t4.Neox.note = v879 .. " is using NEOX HUB"
		v54("NEOX Player Check", v879 .. " is also using NEOX HUB.", "Warning")
	else
		t4.Neox.note = v879 .. " is not showing as a NEOX HUB user"
		v54("NEOX Player Check", v879 .. " is not showing as a NEOX HUB user.", "Info")
	end
end
t4.Neox.tag = function()
	local cur = t65.cur

	if cur and t5.prem then
		if t4.Neox.matchId == tostring(cur.id or cur.name or "") then
			return t4.Neox.result and " [NEOX]" or ""
		end
	end

	return ""
end
t4.Neox.text = function()
	return t4.Neox.note
end

local t86 = {
	list = {},
	started = false
}

t86.start = function()
	if t86.started then
		return
	end

	t86.started = true
	task.spawn(function()
		local n42 = 0
		local n43 = 1

		while t2.alive do
			local now = os.clock()

			if now - n42 > 3 then
				n42 = now

				local realPhysicsFPS = workspace:GetRealPhysicsFPS()

				n43 = realPhysicsFPS < 25 and 3 or realPhysicsFPS < 40 and 2 or 1
			end

			local n44 = 0

			for _, v in ipairs(t86.list) do
				if v.rate * n43 <= now - v.last then
					v.last = now
					pcall(v.tick)
					n44 += 1

					if n44 >= 8 then
						task.wait()
						n44 = 0
						now = os.clock()
					end
				end
			end

			task.wait(0.1)
		end
	end)
end

local function v900(p138, p139)
	pcall(function()
		p138:Set(p139)
	end)
	pcall(function()
		local value = rawget(p138, "_frame")
		local Content = value and value:FindFirstChild("Content", true)

		if Content and Content:IsA("TextLabel") and Content.Text ~= p139 then
			Content.Text = p139
		end
	end)
end
local function v903(p140, p141, p142)
	if type(p140) ~= "table" then
		return
	end

	local v904 = p142 or 0.5

	for _, v in ipairs(p141) do
		v.value = nil
		v.busy = false
		v.startedAt = 0
	end

	local function v907()
		local t87 = {}

		for _, v in ipairs(p141) do
			local value = v.value

			if v.busy and os.clock() - v.startedAt > 4 then
				value = "Not responding"
			end

			if value ~= false then
				table.insert(t87, (v.label and v.label .. ": " or "") .. tostring(value or "Checking..."))
			end
		end

		return table.concat(t87, "\n")
	end
	local function v912(p143)
		if p143.busy then
			if os.clock() - p143.startedAt < 4 then
				return
			end
		end

		local now = os.clock()

		p143.busy = true
		p143.startedAt = now
		task.spawn(function()
			local ok, result = pcall(p143.fn)

			if ok and result == false then
				p143.value = false
			elseif ok then
				p143.value = result ~= nil and tostring(result) or "None"
			else
				p143.value = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
			end

			p143.busy = false
		end)
	end

	local u916

	local function v917()
		if type(p140) ~= "table" then
			return true
		end

		local ok, result = pcall(function()
			local value = rawget(p140, "_frame")

			if typeof(value) ~= "Instance" then
				return true
			end

			local LayerCollector = value:FindFirstAncestorWhichIsA("LayerCollector")

			if LayerCollector and LayerCollector:IsA("ScreenGui") and not LayerCollector.Enabled then
				return false
			end

			local Parent = value

			while Parent and Parent:IsA("GuiObject") do
				if not Parent.Visible then
					return false
				end

				Parent = Parent.Parent
			end

			return true
		end)
		local v923 = not ok or result ~= false

		return v923
	end
	local function v924()
		if not t2.alive or not v917() then
			return
		end

		for _, v in ipairs(p141) do
			v912(v)
		end

		local v927 = v907()

		if v927 ~= u916 then
			u916 = v927
			v900(p140, v927)
		end
	end

	v900(p140, v907())
	table.insert(t86.list, {
		rate = v904,
		last = os.clock() - math.random() * v904,
		tick = v924
	})
	t86.start()
end
local function v928(p144, p145, p146)
	v903(p144, { {
		fn = p145
	} }, p146)
end
local function v930(p147, p148)
	local ok, result = pcall(p148)

	if not ok then
		v54("NEOX HUB", p147 .. " failed to load: " .. tostring(result), "Error")
	end
end
local function v933(p149, p150)
	local ok, result = pcall(p150)

	if not ok then
		v54("NEOX HUB", p149 .. " section failed: " .. tostring(result), "Error")
	end
end

t5.PLACEHOLDER = {
	["Loading..."] = true,
	["None Found Yet"] = true
}

local function v936(p151)
	local function v937(p152)
		if type(p152) == "table" then
			p152 = p152[1]
		end

		if type(p152) == "string" and t5.PLACEHOLDER[p152] then
			p152 = nil
		end

		t3[p151] = p152
	end

	return v937
end
local function v938(p153)
	local function v939(p154)
		local v940 = v75(p154)

		for k in pairs(t5.PLACEHOLDER) do
			v940[k] = nil
		end

		t3[p153] = v940
	end

	return v939
end

local t89 = {}

local function v943(p155, p156, p157, p158, p159)
	local v944
	local v945 = t5.PREMIUM[p157] ~= nil

	v944 = p155:Toggle({
		Title = p156,
		Value = p159 == true,
		Flag = p157,
		Callback = function(p160)
			if v945 and p160 and not t5.prem then
				t5.premiumNote(p156)
				task.defer(function()
					pcall(function()
						if v944 and v944.Value then
							v944:Set(false)
						end
					end)
					t5.lockSync()
				end)

				return
			end

			pcall(p158, p160)
		end
	})

	if v945 and v944 then
		t5.lockEls[p157] = v944

		if not t5.prem then
			if type(v944.SetLocked) == "function" then
				pcall(v944.SetLocked, v944, true, "Premium Only")
			end
		end
	end

	if v944 and p156:sub(1, 5) == "Auto " then
		table.insert(t89, v944)
	end

	if v944 then
		t5.els[p157] = v944
	end

	return v944
end
local function v946(p161, p162, p163, p164, p165, p166, p167, p168)
	local v947 = p161
	local Slider = p161.Slider
	local t90 = {
		Title = p162
	}

	t90.Step = p167 or 1
	t90.Value = {
		Min = p164,
		Max = p165,
		Default = p166
	}
	t90.Flag = p163
	t90.Callback = function(p169)
		pcall(p168, p169)
	end

	return Slider(v947, t90)
end
local function v950(p170, p171, p172)
	local _

	return p170:Button({
		Title = p171,
		Callback = function()
			task.spawn(pcall, p172)
		end
	})
end
local function v954(p173, p174, p175)
	return p173:Paragraph({
		Title = p174,
		Content = p175
	})
end

t5.fills = {}

local function v955(p176)
	if type(p176) ~= "function" then
		return type(p176) == "table" and p176 or {}
	end

	local ok, result = pcall(p176)
	local v958 = ok and type(result) == "table"

	return v958 and result or {}
end
local function v959(p177)
	local t91 = {}

	for i, v in ipairs(p177) do
		t91[i] = tostring(v)
	end

	return table.concat(t91, "|")
end
local function v963(p178, p179, p180, p181)
	if type(p178) ~= "table" or type(p179) ~= "function" then
		return p178
	end

	local v964 = p181 or v955(p179)

	table.insert(t5.fills, {
		el = p178,
		src = p179,
		none = p180 or "None Found Yet",
		placeholder = #v964 == 0,
		last = #v964 > 0 and v959(v964) or nil,
		at = os.clock()
	})

	return p178
end

t5.fillStep = function()
	local now = os.clock()
	local v966 = now - t2.startClock < 180

	for _, fill in ipairs(t5.fills) do
		if fill.placeholder and (v966 or now - fill.at > 10) or now - fill.at > 60 then
			fill.at = now

			local ok, result = pcall(fill.src)

			if ok and type(result) == "table" then
				if #result > 0 then
					local v971 = v959(result)

					if v971 ~= fill.last then
						fill.last = v971
						fill.placeholder = false
						pcall(function()
							fill.el:Refresh(result, true)
						end)
					end
				elseif not fill.marked and (not fill.placeholder or now - t2.startClock > 45) then
					fill.marked = true
					fill.placeholder = true
					fill.last = nil
					pcall(function()
						fill.el:Refresh({ fill.none }, true)
					end)
				end

				if #result > 0 then
					fill.marked = false
				end
			end

			task.wait()
		end
	end
end

local function v972(p182, p183, p184, p185, p186)
	local v973 = type(p184) == "function" and p184 or nil

	if v973 then
		p184 = v955(v973)
	end

	local v974 = p184
	local v975

	if type(p184) == "table" and #p184 ~= 0 then
		v975 = p182:Dropdown({
			Title = p183,
			Values = p184,
			Multi = true,
			AllowNone = true,
			Flag = p185,
			Callback = v938(p186)
		})

		if v973 then
			v963(v975, v973, nil, type(v974) == "table" and v974 or {})
		end
	else
		v975 = p182:Dropdown({
			Title = p183,
			Values = { "Loading..." },
			Multi = true,
			AllowNone = true,
			Flag = p185,
			Callback = v938(p186)
		})

		if v973 then
			v963(v975, v973, nil, type(v974) == "table" and v974 or {})
		end
	end

	return v975
end
local function v976(p187, p188, p189, p190, p191)
	local v977 = type(p189) == "function" and p189 or nil

	if v977 then
		p189 = v955(v977)
	end

	local v978 = p189

	if type(p189) ~= "table" or #p189 == 0 then
		p189 = { "Loading..." }
	end

	local v979 = p187:Dropdown({
		Title = p188,
		Values = p189,
		AllowNone = true,
		Flag = p190,
		Callback = v936(p191)
	})

	if v977 then
		v963(v979, v977, nil, type(v978) == "table" and v978 or {})

		if v979 and p190 and t5.els[p190] == nil then
			t5.els[p190] = v979
		end
	elseif v979 and p190 and t5.els[p190] == nil then
		t5.els[p190] = v979

		return v979
	end

	return v979
end
local function v980(p192, p193, p194, p195)
	local u981
	local v982 = type(p194) == "function" and p194 or nil

	if v982 then
		p194 = v955(v982)
	end

	local v983 = type(p194) == "table" and p194 or {}
	local v984 = p192
	local Dropdown = p192.Dropdown
	local t92 = {
		Title = p193
	}
	local values = type(p194) == "table" and #p194 > 0 and p194

	if not values then
		values = { p195 or "Loading..." }
	end

	t92.Values = values
	t92.AllowNone = true
	t92.Callback = function(p196)
		if type(p196) == "table" then
			p196 = p196[1]
		end

		u981 = p196
	end

	local v988 = Dropdown(v984, t92)

	if v982 then
		v963(v988, v982, p195, v983)
	end

	local function v989()
		return u981
	end

	return v988, v989
end
local function v990(p197, p198, p199, p200, p201)
	return v943(p197, p198, p199, v936(p200), p201)
end

t5.offOther = function(p202, p203, p204)
	if t3[p203] then
		t3[p203] = false

		local v991 = t5.els[p202]

		if v991 and v991.Value then
			pcall(v991.Set, v991, false)
		end

		v54("NEOX HUB", p204 .. " was turned off, only one can run at a time.", "Info")
	end
end
t5.ffBlock = function(p205, p206)
	if not v43("fullFarm") then
		return false
	end

	v54("Full Auto Farm", p206 .. " is already part of Full Auto Farm.", "Info")
	task.defer(function()
		local v992 = t5.els[p205]

		if v992 and v992.Value then
			pcall(v992.Set, v992, false)
		end
	end)

	return true
end
t5.ffToggle = function(p207, p208, p209, p210)
	local function v993(p211)
		if p211 and t5.ffBlock(p209, p208) then
			t3[p210] = false

			return
		end

		t3[p210] = p211
	end

	return v943(p207, p208, p209, v993)
end

local t88 = {
	buildPlay = function(p212)
		p212:Section("NEOX Player Check")
		v933("NEOX Player Check", function()
			v928(v954(p212, "Your Opponent", "Checking..."), t4.Neox.text, 2)
			v954(p212, "How It Works", "Premium. Always on. At the start of every game against a real player it tells you if they are also using NEOX HUB, so NEOX users can avoid playing each other. Names are never stored as plain text on our server.")
		end)
		p212:Section("Auto Play")
		v933("Auto Play", function()
			t5.ffToggle(p212, "Auto Play My Moves Vs Bots", "AutoPlayBot", "autoPlayBot")
			v943(p212, "Auto Play My Moves Vs Players (Rated And Friends)", "AutoPlayPlayers", v936("autoPlayPlayers"))
		end)
		p212:Section("Engine")
		v933("Engine", function()
			v976(p212, "Engine Strength (Empty = Unbeatable)", {
				"Beginner",
				"Casual",
				"Strong",
				"Master",
				"Unbeatable"
			}, "Strength", "strength")
			v946(p212, "Think Time Per Move (Seconds)", "ThinkTime", 0.2, 8, 1.5, 0.1, function(p213)
				t3.thinkTime = p213
			end)
			v946(p212, "Shortest Wait Before Moving (Seconds)", "DelayMin", 0, 5, 0.3, 0.1, function(p214)
				t3.delayMin = p214
			end)
			v946(p212, "Longest Wait Before Moving (Seconds)", "DelayMax", 0, 8, 1.2, 0.1, function(p215)
				t3.delayMax = p215
			end)
			v946(p212, "Play Some Weaker Moves, Looks Human (%)", "Mistakes", 0, 40, 0, 1, function(p216)
				t3.mistakes = p216
			end)
			v990(p212, "Play Instantly (No Waiting)", "InstantMove", "instantMove")
			v990(p212, "Vary My Openings (Harder To Spot)", "VaryOpen", "varyOpen")
		end)
		p212:Section("Auto Resign")
		v933("Auto Resign", function()
			v990(p212, "Resign Lost Games Vs Players", "ResignLost", "resignLost")
			v946(p212, "Resign When Down (Pawns)", "ResignAt", 3, 20, 8, 1, function(p217)
				t3.resignAt = p217
			end)
		end)
		p212:Section("Status")
		v933("Status", function()
			v903(v954(p212, "Auto Play", "Checking..."), {
				{
					label = "Match",
					fn = t65.describe
				},
				{
					label = "Auto Play",
					fn = function()
						return t4.Play.note
					end
				},
				{
					label = "Engine",
					fn = function()
						local state = t65.state
						local v995 = t65.active() and t67.result(state) or nil

						if v995 then
							return v995.from .. " to " .. v995.to .. ", " .. t67.scoreText(v995, state) .. ", depth " .. v995.depth
						end

						return t67.busy and "Thinking" or "Idle"
					end
				},
				{
					label = "Moves Played",
					fn = function()
						return tostring(t2.movesPlayed)
					end
				}
			}, 0.5)
		end)
	end,
	buildHints = function(p218)
		p218:Section("Arrows On The Board")
		v933("Arrows On The Board", function()
			v990(p218, "Show My Best Move (Green Arrow)", "HintBest", "hintBest")
			v990(p218, "Show Opponent's Next Move (Red Arrow)", "HintOpponent", "hintOpponent")
			v990(p218, "Show 2nd And 3rd Best Moves (Blue Arrows)", "HintTop", "hintTop")
		end)
		p218:Section("Extra Info")
		v933("Extra Info", function()
			v990(p218, "Show Evaluation Bar (Who Is Winning)", "HintEval", "hintEval")
			v990(p218, "Show Engine Window (Best Move, Score, Depth)", "HintPanel", "hintPanel")
			v990(p218, "Show Game's Threat Warnings (Bot Games)", "CoachHints", "coachHints")
		end)
	end
}

local function buildFarm(p219)
	p219:Section("Full Auto Farm")
	v933("Full Auto Farm", function()
		v943(p219, "Full Auto Farm (Bot Games, Auto Play, Rolls And Unlocks)", "FullFarm", function(p220)
			t3.fullFarm = p220

			if p220 then
				t5.offOther("AutoRated", "autoRated", "Auto Queue Rated Games")

				for _, v in ipairs({
					{
						"AutoBot",
						"autoBot"
					},
					{
						"AutoPlayBot",
						"autoPlayBot"
					},
					{
						"AutoRoll",
						"autoRoll"
					},
					{
						"AutoCraft",
						"autoCraft"
					}
				}) do
					if t3[v[2]] then
						t3[v[2]] = false

						local v999 = t5.els[v[1]]

						if v999 and v999.Value then
							pcall(v999.Set, v999, false)
						end
					end
				end
			end
		end)
	end)
	p219:Section("Bot Games")
	v933("Bot Games", function()
		v943(p219, "Auto Start Bot Games", "AutoBot", function(p221)
			if p221 and t5.ffBlock("AutoBot", "Auto Start Bot Games") then
				t3.autoBot = false

				return
			end

			t3.autoBot = p221

			if p221 then
				t5.offOther("AutoRated", "autoRated", "Auto Queue Rated Games")
			end
		end)
		v976(p219, "Bot Difficulty (Empty = Hard)", t4.Farm.TIERS, "BotTier", "botTier")
		v976(p219, "Play As (Empty = White)", t4.Farm.COLORS, "BotColor", "botColor")
		v946(p219, "Wait Between Games (Seconds)", "GameGap", 1, 30, 3, 1, function(p222)
			t3.gameGap = p222
		end)
	end)
	p219:Section("Rated Games")
	v933("Rated Games", function()
		v943(p219, "Auto Queue Rated Games", "AutoRated", function(p223)
			t3.autoRated = p223

			if p223 then
				t5.offOther("AutoBot", "autoBot", "Auto Start Bot Games")
				t5.offOther("FullFarm", "fullFarm", "Full Auto Farm")
			else
				t4.Farm.cancelSearch()
			end
		end)
		v976(p219, "Rated Mode (Empty = Any Mode)", t4.Farm.MODES, "RatedMode", "ratedMode")
		v950(p219, "Cancel Rated Search", function()
			t4.Farm.cancelSearch()
			v54("Farm", "Rated search cancelled.", "Info")
		end)
	end)
	p219:Section("Challenges")
	v933("Challenges", function()
		v943(p219, "Auto Accept Challenges", "AutoAccept", function(p224)
			t3.autoAccept = p224

			if p224 then
				t5.offOther("AutoDecline", "autoDecline", "Auto Decline Challenges")
			end
		end)
		v943(p219, "Auto Decline Challenges", "AutoDecline", function(p225)
			t3.autoDecline = p225

			if p225 then
				t5.offOther("AutoAccept", "autoAccept", "Auto Accept Challenges")
			end
		end)
	end)
	p219:Section("Limits")
	v933("Limits", function()
		v946(p219, "Stop After This Many Games (0 = Never)", "StopAfter", 0, 500, 0, 1, function(p226)
			t3.stopAfter = p226
		end)
		v946(p219, "Stop At This Elo (0 = Never)", "StopElo", 0, 3000, 0, 50, function(p227)
			t3.stopElo = p227
		end)
		v946(p219, "Stop At This Many Coins (0 = Never)", "StopCoins", 0, 100000, 0, 500, function(p228)
			t3.stopCoins = p228
		end)
		v950(p219, "Reset Game Counter", function()
			t4.Farm.played = 0
			v54("Farm", "Game counter reset.", "Info")
		end)
	end)
	p219:Section("Quick Actions")
	v933("Quick Actions", function()
		v950(p219, "Start One Bot Game Now", function()
			if t4.Farm.inMatch() then
				v54("Farm", "You are already in a match.", "Warning")

				return
			end

			if t4.Farm.waiting and os.clock() - t4.Farm.waitAt < 10 then
				return
			end

			local Farm = t4.Farm
			local Farm2 = t4.Farm
			local now = os.clock()

			Farm.waiting = true
			Farm2.waitAt = now

			local v1003, v1004 = t63.tracks()
			local botColor = t3.botColor or "White"

			if botColor == "Random" then
				botColor = math.random() < 0.5 and "White" or "Black"
			end

			t63.battle("bot", botColor == "Black" and "b" or "w", t3.botTier or "Hard", v1003, v1004)
		end)
		v950(p219, "Resign Current Game", function()
			if t65.cur and not t65.ended then
				t63.battle("resign", t65.cur.id)
			else
				v54("Farm", "You are not in a match.", "Warning")
			end
		end)
	end)
	p219:Section("Status")
	v933("Farm Status", function()
		local v1006 = v903
		local farm = v954(p219, "Farm", "Checking...")
		local t93 = {
			label = "Match",
			fn = t65.describe
		}
		local t94 = {
			label = "Coins",
			fn = t4.Stats.coinsText
		}

		v1006(farm, {
			{
				label = "Farm",
				fn = function()
					return t4.Farm.note
				end
			},
			t93,
			{
				label = "Games This Run",
				fn = function()
					local v1010 = v58(t3.stopAfter, 0)

					return tostring(t4.Farm.played) .. (v1010 > 0 and " of " .. v1010 or "")
				end
			},
			{
				label = "Record",
				fn = function()
					return t2.wins .. " wins, " .. t2.losses .. " losses, " .. t2.draws .. " draws"
				end
			},
			t94
		}, 0.5)
	end)
end

t88.buildFarm = buildFarm
t88.buildCollection = function(p229)
	p229:Section("Rolls")
	v933("Rolls", function()
		t5.ffToggle(p229, "Auto Roll Phonks", "AutoRoll", "autoRoll")
		v946(p229, "Keep At Least (Coins)", "RollKeep", 0, 5000, 0, 50, function(p230)
			t3.rollKeep = p230
		end)
		v950(p229, "Roll Once", function()
			local Collection = t63.mod("Collection")
			local roll = Collection and Collection.coins and Collection.coins.roll or 100

			if not ((t64.coins() or 0) < roll) then
				t64.request("roll")

				return
			end

			v54("Rolls", "You need " .. roll .. " coins to roll.", "Warning")
		end)
	end)
	p229:Section("Unlock With Shards")
	v933("Unlock With Shards", function()
		t5.ffToggle(p229, "Auto Unlock Items With Shards", "AutoCraft", "autoCraft")
		v972(p229, "Only These Types (Empty = All)", t64.slots, "CraftSlots", "craftSlots")
	end)
	p229:Section("Equip Phonks")
	v933("Equip Phonks", function()
		local _, v1014 = v980(p229, "White Phonk", function()
			return t64.trackList("w")
		end)

		v950(p229, "Equip White Phonk", function()
			local v1015 = v1014()

			if v1015 then
				if not t5.PLACEHOLDER[v1015] then
					t64.equipTrack("w", v1015)
					v54("Equip", "Equipped " .. v1015 .. " for White.", "Success")

					return
				end
			end

			v54("Equip", "Pick a White phonk first.", "Warning")
		end)

		local _, v1017 = v980(p229, "Black Phonk", function()
			return t64.trackList("b")
		end)

		v950(p229, "Equip Black Phonk", function()
			local v1018 = v1017()

			if not v1018 or t5.PLACEHOLDER[v1018] then
				v54("Equip", "Pick a Black phonk first.", "Warning")

				return
			end

			t64.equipTrack("b", v1018)
			v54("Equip", "Equipped " .. v1018 .. " for Black.", "Success")
		end)
	end)
	p229:Section("Equip Cosmetics")
	v933("Equip Cosmetics", function()
		local _, v1020 = v980(p229, "Owned Cosmetic", t64.cosmeticList)

		v950(p229, "Equip Cosmetic", function()
			local v1021 = v1020()

			if v1021 then
				if not t5.PLACEHOLDER[v1021] then
					t64.equipCosmetic(v1021)
					v54("Equip", "Equipped " .. v1021 .. ".", "Success")

					return
				end
			end

			v54("Equip", "Pick a cosmetic first.", "Warning")
		end)
	end)
	p229:Section("Wallet")
	v933("Wallet", function()
		v903(v954(p229, "Wallet", "Checking..."), {
			{
				label = "Coins",
				fn = t4.Stats.coinsText
			},
			{
				label = "Shards",
				fn = function()
					local v1022 = t64.shards()

					return v1022 and v66(v1022) or "Loading"
				end
			},
			{
				label = "Rolls This Session",
				fn = function()
					return tostring(t2.rolls)
				end
			},
			{
				label = "Last Roll",
				fn = function()
					return t64.lastRoll or "None yet"
				end
			},
			{
				label = "Inventory",
				fn = function()
					return t64.note
				end
			}
		}, 1)
	end)
end
t88.buildStats = function(p231)
	p231:Section("Session")
	v933("Session", function()
		v903(v954(p231, "Session", "Checking..."), {
			{
				label = "Games",
				fn = function()
					return t2.games .. " (" .. t4.Stats.perHour() .. " per hour)"
				end
			},
			{
				label = "Record",
				fn = function()
					return t2.wins .. " W  " .. t2.losses .. " L  " .. t2.draws .. " D  (" .. t4.Stats.winRate() .. " wins)"
				end
			},
			{
				label = "Win Streak",
				fn = function()
					return t2.streak .. " (best " .. t2.bestStreak .. ")"
				end
			},
			{
				label = "Bot Wins",
				fn = function()
					return tostring(t2.botWins)
				end
			},
			{
				label = "Rated Wins",
				fn = function()
					return tostring(t2.ratedWins)
				end
			},
			{
				label = "Moves Played For You",
				fn = function()
					return tostring(t2.movesPlayed)
				end
			},
			{
				label = "Time",
				fn = function()
					return v60(os.clock() - t2.startClock)
				end
			}
		}, 1)
	end)
	p231:Section("Rank")
	v933("Rank", function()
		v903(v954(p231, "Rank", "Checking..."), {
			{
				label = "Elo",
				fn = t4.Stats.eloText
			},
			{
				label = "Coins",
				fn = t4.Stats.coinsText
			}
		}, 2)
	end)
	p231:Section("Daily Challenges")
	v933("Daily Challenges", function()
		v928(v954(p231, "Today", "Checking..."), t64.challenges, 3)
	end)
	p231:Section("Activity")
	v933("Activity", function()
		v928(v954(p231, "Recent", "Nothing yet"), t8.text, 2)
	end)
end
t88.buildWebhook = function(p232)
	p232:Section("Discord Webhook")
	v933("Discord Webhook", function()
		p232:Input({
			Title = "Webhook URL",
			Placeholder = "https://discord.com/api/webhooks/...",
			Flag = "WebhookUrl",
			Callback = function(p233)
				t3.webhookUrl = tostring(p233 or "")
			end
		})
		v990(p232, "Send Game Results", "HookResults", "hookResults")
		v990(p232, "Send Rolls", "HookRolls", "hookRolls")
		v990(p232, "Send Summary Every 30 Minutes", "HookSummary", "hookSummary")
		v950(p232, "Send Test Message", function()
			if not tostring(t3.webhookUrl or ""):match("^https://") then
				v54("Webhook", "Paste your webhook URL first.", "Warning")

				return
			end

			if t4.Hook.post("NEOX HUB", "Webhook works. Session: " .. t2.wins .. "W " .. t2.losses .. "L " .. t2.draws .. "D", 6334460) then
				v54("Webhook", "Test message sent.", "Success")
			else
				v54("Webhook", "Could not send. Check the URL or your executor.", "Error")
			end
		end)
	end)
end
t88.buildMisc = function(p234)
	p234:Section("Performance")
	v933("Performance", function()
		v990(p234, "Mute Game Music", "MuteGame", "muteGame")
		v990(p234, "Low CPU Mode (Turns Off 3D)", "LowCpu", "lowCpu")
		v990(p234, "FPS Cap", "FpsOn", "fpsOn")
		v946(p234, "FPS Cap Value", "FpsCap", 5, 240, 60, 5, function(p235)
			t3.fpsCap = p235
		end)
	end)
	p234:Section("Player")
	v933("Player", function()
		v990(p234, "Anti AFK", "AntiAfk", "antiAfk")
	end)
	p234:Section("Auto Execute")
	v933("Auto Execute", function()
		v943(p234, "Auto Execute After Rejoin Or Server Hop", "AutoExec", function(p236)
			t3.autoExec = p236
			t4.AutoExec.set(p236)
		end)
		v990(p234, "Auto Rejoin When Kicked Or Disconnected", "AutoRejoin", "autoRejoin")
	end)
	p234:Section("Server")
	v933("Server", function()
		v950(p234, "Rejoin", t4.Misc.rejoin)
		v950(p234, "Server Hop", t4.Misc.hop)
	end)
end

local function v1023()
	if not t2.alive then
		return
	end

	t2.alive = false
	table.clear(t7)
	pcall(t80.clear)
	pcall(t4.Panel.close)
	t3.muteGame = false
	pcall(t4.Misc.muteStep)
	t3.lowCpu = false
	t3.fpsOn = false
	t3.fullFarm = false
	pcall(t4.Misc.cpuStep)

	for _, v in ipairs(t6) do
		pcall(function()
			v:Disconnect()
		end)
	end

	table.clear(t6)
	v16.NEOX_PHONKCHESS_Unload = nil
end

local v1026 = v25:CreateWindow({
	Title = "NEOX HUB",
	Subtitle = "Phonk Chess",
	Keybind = "RightControl",
	Size = UDim2.fromOffset(720, 480),
	ResetOnUnload = true,
	ErrorNotifications = false,
	Loading = {
		Title = "NEOX HUB",
		Text = "Loading Phonk Chess"
	},
	ConfigurationSaving = {
		Enabled = true,
		FolderName = "NEOX HUB",
		FileName = "PhonkChess",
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
			DiscordLink = "https://discord.gg/uC5e2NWFQX",
			Activate = function(p237)
				local HttpService2 = game:GetService("HttpService")
				local request_ = request or http_request or syn and syn.request

				if not request_ then
					return false, "Your executor can't send requests."
				end

				local clientId = game:GetService("RbxAnalyticsService"):GetClientId()
				local ok, result = pcall(request_, {
					Url = "https://neoxsoftworks.eu/api/keyless-activate",
					Method = "POST",
					Headers = {
						["Content-Type"] = "application/json"
					},
					Body = HttpService2:JSONEncode({
						key = p237,
						hwid = clientId,
						roblox_username = game.Players.LocalPlayer.Name
					})
				})

				if not ok or not result or not result.Body then
					return false, "Couldn't reach the server. Try again."
				end

				local ok2, result2 = pcall(HttpService2.JSONDecode, HttpService2, result.Body)

				if not ok2 or type(result2) ~= "table" then
					return false, "Server error. Try again."
				end

				if not result2.success then
					local v1034 = false
					local message = result2.message or "That key could not be activated."

					return v1034, message
				end

				pcall(function()
					if writefile then
						writefile("neoxkey.txt", p237)
					end
				end)

				local genv = getgenv()

				genv.NEOX_ACTIVE_KEY = p237
				genv.NEOX_ACTIVE_HWID = clientId
				genv.NEOX_KEY_TYPE = result2.key_type
				genv.NEOX_KEY_EXPIRY = result2.expiry
				genv.NEOX_KEY_IS_LIFETIME = result2.is_lifetime == true

				return true, "Premium activated. Re-execute the script to load every Premium feature."
			end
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
		},
		Pages = { {
			Name = "Update Log",
			Icon = "scroll-text",
			Entries = {
				{
					Title = "Update 1",
					Tag = "Dec 31, 2026",
					Changes = {
						"Added NEOX Player Check at the top of the Auto Play tab, see if your opponent also uses NEOX HUB",
						"Added a notification at the start of every game against a player telling you if they use NEOX HUB",
						"Added a [NEOX] tag next to NEOX opponents in the match status"
					}
				},
				{
					Title = "Release",
					Tag = "Dec 30, 2026",
					Changes = { "Release" }
				}
			}
		} }
	}
})

v16.NEOX_PHONKCHESS_Unload = function()
	v1023()
	pcall(function()
		v25:Destroy()
	end)
end
pcall(function()
	v25:OnUnload(v1023)
end)
pcall(function()
	v1026:HeaderButton({
		Icon = "discord",
		Tooltip = "Copy Discord invite",
		Callback = function()
			v25:Copy("https://discord.gg/uC5e2NWFQX")
		end
	})
end)

local function v1037(p238, p239)
	local _

	return setmetatable({}, {
		__index = function(p240, p241)
			local v1042 = p238[p241]

			if type(v1042) ~= "function" then
				return v1042
			end

			local function v1043(...)
				local ok, result = pcall(v1042, p238, select(2, ...))

				if ok then
					return result
				end

				v54("NEOX HUB", p239 .. ": " .. tostring(result), "Error")

				return nil
			end

			return v1043
		end
	})
end
local function v1046(p242, p243, p244, p245)
	local _

	return p242:Tab({
		Title = p243,
		Icon = p244,
		Build = function(p246)
			v930(p243, function()
				p245(v1037(p246, p243))
			end)
		end
	})
end

local v1049 = v1026:TabSection({
	Title = "Main"
})

pcall(t5.lockSync)
v1046(v1049, "Auto Play", "crown", t88.buildPlay)
v1046(v1049, "Hints", "lightbulb", t88.buildHints)
v1046(v1049, "Farm", "repeat", t88.buildFarm)
v1046(v1049, "Collection", "gem", t88.buildCollection)

local v1050 = v1026:TabSection({
	Title = "Info"
})

v1046(v1050, "Stats", "trophy", t88.buildStats)
v1046(v1050, "Webhook", "bell", t88.buildWebhook)
v1046(v1026:TabSection({
	Title = "Utility"
}), "Misc", "wrench", t88.buildMisc)

local t95 = {
	file = "NEOX HUB/PhonkChess_AutoLoad.txt"
}

t95.get = function()
	local ok, result = pcall(function()
		if type(isfile) == "function" and isfile(t95.file) then
			return readfile(t95.file)
		end

		return nil
	end)
	local v1054 = ok and type(result) == "string" and result:gsub("^%s+", ""):gsub("%s+$", "") or nil
	local v1055 = v1054 ~= "" and v1054 or nil

	return v1055
end
t95.set = function(p247)
	pcall(function()
		if type(isfolder) == "function" then
			if type(makefolder) == "function" and not isfolder("NEOX HUB") then
				makefolder("NEOX HUB")
			end
		end

		if not p247 or p247 == "" or p247 == "None" then
			if type(delfile) == "function" and type(isfile) == "function" and isfile(t95.file) then
				delfile(t95.file)
			end
		else
			writefile(t95.file, p247)
		end
	end)
end
t95.list = function()
	local t96 = { "None" }
	local ok, result = pcall(function()
		return v1026:ListConfigs()
	end)
	local v1059 = ok and type(result) == "table" and result or {}

	for _, v in ipairs(v1059) do
		table.insert(t96, v)
	end

	return t96
end

local t97 = {}

local function v1063()
	for _, v in ipairs(t89) do
		if type(v) == "table" and v.Value == true and type(v.Set) == "function" then
			pcall(v.Set, v, false)
		end
	end

	for k, v in pairs(t3) do
		if v == true and k:sub(1, 4) == "auto" then
			t3[k] = false
		end
	end

	pcall(t4.Farm.cancelSearch)
end

v930("Settings", function()
	local v1068 = v1026:SettingsTab({
		Server = false
	})

	v1068:Section("Premium")
	pcall(function()
		v928(v1068:Paragraph({
			Title = "Premium Status",
			Content = t5.premiumText()
		}), t5.premiumText, 5)
	end)
	v1068:Button({
		Title = "Get Premium",
		Callback = function()
			pcall(function()
				v25:Copy("https://neoxsoftworks.eu/getneox")
			end)
			v54("Premium", "Link copied: neoxsoftworks.eu/getneox", "Info")
		end
	})
	v1068:Section("Auto Load")

	local v1069 = t95.get()
	local v1070 = v1068:Dropdown({
		Title = "Auto Load This Config When The Script Starts",
		Values = t95.list(),
		Value = v1069,
		Callback = function(p248)
			if type(p248) == "table" then
				p248 = p248[1]
			end

			t95.set(p248)

			if p248 and p248 ~= "None" then
				v54("Auto Load", "\"" .. tostring(p248) .. "\" will load every time the script starts.", "Success")
			end
		end
	})

	v1068:Button({
		Title = "Refresh Config List",
		Callback = function()
			pcall(function()
				v1070:Refresh(t95.list(), true)
			end)
		end
	})
	v1068:Section("Keybinds")

	local function v1071(p249, p250, p251)
		t97[p250] = {
			element = v1068:Keybind({
				Title = p249,
				Flag = p250,
				Callback = function()
				end
			}),
			run = function()
				if t5.PREMIUM[p251] and not t5.prem then
					local premiumNote = t5.premiumNote
					local v1073 = p249:gsub(" Key$", "")

					premiumNote(v1073)

					return
				end

				if not t5.els[p251] then
					pcall(function()
						v1026:BuildAllTabs()
					end)
				end

				local v1074 = t5.els[p251]

				if v1074 then
					v1074:Set(not v1074.Value)
					v54("NEOX HUB", p249:gsub(" Key$", "") .. (v1074.Value and " on" or " off"), v1074.Value and "Success" or "Info")
				end
			end
		}
	end

	v1071("Full Auto Farm Key", "FullFarmKey", "FullFarm")
	v1071("Auto Play Vs Bots Key", "AutoPlayBotKey", "AutoPlayBot")
	v1071("Auto Start Bot Games Key", "AutoBotKey", "AutoBot")
	v1071("Show Best Move Key", "HintBestKey", "HintBest")
	v1071("Engine Window Key", "HintPanelKey", "HintPanel")
	t97.PanicKey = {
		element = v1068:Keybind({
			Title = "Panic Key",
			Flag = "PanicKey",
			Callback = function()
			end
		}),
		run = function()
			t4.Panic.go()
			v54("NEOX HUB", "Panic! Everything is off.", "Warning")
		end
	}
	t97.StopAllKey = {
		element = v1068:Keybind({
			Title = "Stop Every Auto Feature Key",
			Flag = "StopAllKey",
			Callback = function()
			end
		}),
		run = function()
			v1063()
			v54("NEOX HUB", "Stopped every auto feature.", "Warning")
		end
	}
end)

local function v1075(p252)
	local element = p252 and p252.element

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
	local v1082 = ok and result or nil

	return v1082
end

pcall(function()
	v46(UserInputService.InputBegan, function(p253)
		if p253.UserInputType ~= Enum.UserInputType.Keyboard or UserInputService:GetFocusedTextBox() then
			return
		end

		local KeyCode = p253.KeyCode

		task.defer(function()
			local u1084 = false

			pcall(function()
				u1084 = v1026._consumedKey == KeyCode or v1026._consumedAt and os.clock() - v1026._consumedAt < 0.3
			end)

			if u1084 then
				return
			end

			for _, v in pairs(t97) do
				local element = v.element

				if not (type(element) == "table" and element.Listening or v1075(v) ~= KeyCode) then
					task.spawn(pcall, v.run)
				end
			end
		end)
	end)
end)
task.spawn(function()
	task.wait(1)

	local t98 = {}

	pcall(function()
		t98 = table.clone(v1026.Tabs or {})
	end)

	for _, v in ipairs(t98) do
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
		v1026:BuildAllTabs()
	end)

	local v1091 = t95.get()

	if v1091 and t2.alive then
		local ok, result, result2 = pcall(function()
			return v1026:LoadConfig(v1091)
		end)

		if ok and result then
			v54("Auto Load", "Loaded config \"" .. v1091 .. "\".", "Success")
		else
			v54("Auto Load", "Could not load \"" .. v1091 .. "\": " .. tostring(result2 or result), "Warning")
		end
	end
end)
v46(LocalPlayer.Idled, function()
	if v43("antiAfk") then
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end
end)
task.spawn(t63.hook)
v50("Sync", 1, t65.syncStep)
v50("NeoxPing", 5, t4.Neox.pingStep)
v50("NeoxCheck", 2, t4.Neox.checkStep)
v50("Summary", 60, t4.Hook.summaryStep)
pcall(function()
	v46(LocalPlayer.OnTeleport, t4.AutoExec.onTeleport)
end)
pcall(function()
	v46(game:GetService("GuiService").ErrorMessageChanged, t4.Rejoin.onError)
end)
v50("Brain", 0.05, t67.step)
v50("BrainWant", 0.2, t67.step2)
v50("Play", 0.1, t4.Play.step)
v50("Farm", 1, t4.Farm.step)
v50("Collection", 1.5, t64.step)
v50("Hints", 0.15, t80.step)
v50("Panel", 0.3, t4.Panel.step)
v50("Mute", 2, t4.Misc.muteStep)
v50("Cpu", 1, t4.Misc.cpuStep)
v50("Premium", 10, t5.lockSync)
v50("AutoFill", 3, t5.fillStep)