getgenv().ConfigAutoBounty = getgenv().ConfigAutoBounty
	or {
		Team = "Pirates",
		Settings = {
			SkipRaceV4 = true,
			SkipRace = { "Shark" },
			SkipFruits = { "Kitsune-Kitsune", "Buddha-Buddha", "Leopard-Leopard", "Yeti-Yeti" },
			AutoTurnV4 = true,
			AutoTurnV3 = true,
			SpectateTarget = true,
			DodgeSkills = {
				"Kitsune.C",
				"Kitsune.ZTransformed",
				"Ghoul.Grab",
				"Ghoul.Tentacle",
				"Portal.XInit",
				"Door.X",
				"CursedDualKatana.Z",
				"CursedDualKatana.X",
				"TrueTripleKatana.Skill2",
				"SoulGuitar.Z",
				"SoulGuitar.XChargeUp",
			},
			SkipSeaEvent = true,
			InstantTP = false,
			SafeMode = { true, 30, 50 },
		},
		Weapons = {
			Melee = {
				true,
				{ true, 0.0, 0.1 },
				{ true, 0.0, 0.1 },
				{ true, 0.0, 0.1 },
			},
			Sword = {
				true,
				{ true, 0.0, 0.1 },
				{ true, 0.0, 0.1 },
			},
			Gun = {
				true,
				{ true, 0.0, 0.1 },
				{ true, 0.0, 0.1 },
			},
			["Blox Fruit"] = {
				true,
				{ true, 0.0, 0.1 },
				{ true, 0.0, 0.1 },
				{ true, 0.0, 0.1 },
				{ true, 0.0, 0.1 },
				{ true, 0.0, 0.1 },
			},
		},
		Webhooks = { false, "" },
		BountyLock = { false, 30000000 },
	}

loadstring(game:HttpGet("https://raw.githubusercontent.com/kielsvu/utilities/refs/heads/main/lib/NexoraKaitun.lua"))()

do
	local Hooks = getgenv().AutoBountyHooks
	if Hooks and Hooks.OldIndex then
		hookmetamethod(game, "__index", Hooks.OldIndex)
		hookmetamethod(game, "__namecall", Hooks.OldNamecall)
	end
	getgenv().AutoBountyHooks, getgenv().AutoBountyRun = nil, nil
end


repeat
	wait()
until game:IsLoaded()

local Services = setmetatable({}, {
	__index = function(arg, arg2)
		return game:GetService(arg2)
	end,
})

local workspace = Services.Workspace
local replicatedStorage = Services.ReplicatedStorage
local players = Services.Players
local lighting = Services.Lighting
local virtualInputManager = Services.VirtualInputManager
local localPlayer = players and players.LocalPlayer
local genv = getgenv() or _G

local now = tick()
genv.AutoBountyRun = now

if not genv.ConfigAutoBounty then
	genv.ConfigAutoBounty = {
		Team = "Marines",
		Settings = {
			SkipRaceV4 = true,
			SkipRace = { "Shark" },
			SkipFruits = { "Kitsune-Kitsune", "Buddha-Buddha", "Leopard-Leopard", "Yeti-Yeti" },
			AutoTurnV4 = true,
			AutoTurnV3 = true,
			SpectateTarget = true,
			DodgeSkills = {
				"Kitsune.C",
				"Kitsune.ZTransformed",
				"Ghoul.Grab",
				"Ghoul.Tentacle",
				"Portal.XInit",
				"Door.X",
				"CursedDualKatana.Z",
				"CursedDualKatana.X",
				"TrueTripleKatana.Skill2",
				"SoulGuitar.Z",
				"SoulGuitar.XChargeUp",
			},
			SkipSeaEvent = true,
			InstantTP = true,
			SafeMode = { true, 30, 50 },
		},
		Weapons = {
			Melee = { true, { true, 0, 0.1 }, { true, 0, 0.1 }, { true, 0, 0.1 } },
			Sword = { true, { true, 0, 0.1 }, { true, 0, 0.1 } },
			Gun = { true, { true, 0, 0.1 }, { true, 0, 0.1 } },
			["Blox Fruit"] = {
				true,
				{ true, 0, 0.1 },
				{ true, 0, 0.1 },
				{ true, 0, 0.1 },
				{ true, 0, 0.1 },
				{ true, 0, 0.1 },
			},
		},
		Webhooks = { false, "" },
		BountyLock = { false, 30000000 },
	}
end

while true do
	local team = localPlayer.Team
	local flag = not team
	local neutral

	if team then
		neutral = localPlayer.Neutral
	else
		neutral = flag
	end

	if neutral then
		pcall(function()
			replicatedStorage:WaitForChild("Remotes").CommF_:InvokeServer("SetTeam2", genv.ConfigAutoBounty.Team)
		end)

		task.wait(1)
		continue
	end

	break
end

local character

if localPlayer then
	character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
else
	character = localPlayer.CharacterAdded:Wait()
end

local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
local humanoid = character:WaitForChild("Humanoid")

localPlayer.CharacterAdded:Connect(function(character2)
	character = character2
	humanoidRootPart = character2:WaitForChild("HumanoidRootPart")
	humanoid = character2:WaitForChild("Humanoid")
end)

local AutoBounty = { TargetUtility = {}, TweenUtility = {}, SkillsUtility = {} }
local tbl2 = { Blacklist = {} }
local v, data

local Folder = "NexoraHub"
if not isfolder(Folder) then
	makefolder(Folder)
end

if isfile(Folder .. "/Dangerous.json") then
	v = tbl2
	data = Services.HttpService:JSONDecode(readfile(Folder .. "/Dangerous.json")) or {}
else
	v = tbl2
	data = {}
end

v.Dangerous = data
AutoBounty.StateUtility = v
AutoBounty.AimUtility = {}
AutoBounty.BoatUtility = {}
AutoBounty.HopUtility = {}
AutoBounty.EspUtility = {}
AutoBounty.GravityUtility = {}

-- Headless tracker: no UI, just state needed for webhooks and file writes
local autoBountyUI = {
	Total = 0,
	Earned = 0,
	Kills = 0,
	UserId = nil,
}

autoBountyUI.SetStatus = function() end

autoBountyUI.SetTarget = function(arg)
	if arg then
		autoBountyUI.UserId = arg.UserId
	else
		autoBountyUI.UserId = nil
	end
end

autoBountyUI.AddEarned = function(n)
	autoBountyUI.Earned = autoBountyUI.Earned + n
end

autoBountyUI.AddKill = function()
	autoBountyUI.Kills = autoBountyUI.Kills + 1
end

autoBountyUI.SetTotal = function(n)
	autoBountyUI.Total = n
end

autoBountyUI.AddTotal = function(n)
	autoBountyUI.SetTotal(autoBountyUI.Total + n)
end

local tweenUtility = AutoBounty.TweenUtility

tweenUtility.FlyTo = function(goal, look, speed)
	AutoBounty.BoatUtility.Stop()
	tweenUtility.Goal = goal
	tweenUtility.Look = look
	tweenUtility.Speed = speed
	if tweenUtility.Connection then
		return
	end
	tweenUtility.Connection = Services.RunService.RenderStepped:Connect(function(A)
		if genv.AutoBountyRun ~= now then
			local N = tweenUtility.Stop
			return N()
		end
		if tweenUtility.Goal then
			if not humanoidRootPart.Parent then
				return
			end

			if tick() < (tweenUtility.FreeUntil or 0) then
				return
			end
		else
			return
		end
		local N = tweenUtility.Goal
		local p = N - humanoidRootPart.Position
		local d = tweenUtility.Speed or p.Magnitude < 300 and 300
		local D = d or 200
		local d, Q =
			p.Magnitude < 0.05 and N or humanoidRootPart.Position + p.Unit * math.min(
				D * A,
				p.Magnitude * math.min(1, A * 25)
			),
			tweenUtility.Look
		if Q and Q.Parent and (Q.Position - d) * Vector3.new(1, 0, 1) ~= Vector3.new(0.0, 0.0, 0.0) then
			humanoidRootPart.CFrame = CFrame.lookAt(d, Vector3.new(Q.Position.X, d.Y, Q.Position.Z))
		else
			humanoidRootPart.CFrame = CFrame.new(d)
		end
		humanoidRootPart.Velocity = Vector3.new(0, 0, 0)
	end)
end

tweenUtility.Stop = function()
	tweenUtility.Goal = nil

	if tweenUtility.Connection then
		tweenUtility.Connection:Disconnect()
		tweenUtility.Connection = nil
		return
	end
end

tweenUtility.Noclip = Services.RunService.Stepped:Connect(function()
	if genv.AutoBountyRun ~= now then
		local A = tweenUtility.Noclip
		return A:Disconnect()
	end
	if not tweenUtility.Connection and not AutoBounty.BoatUtility.Connection then
		return
	end
	local A = character
	for N, N in pairs(A:GetChildren()) do
		if N:IsA("BasePart") then
			N.CanCollide = false
		end
	end
end)


local boatUtility = AutoBounty.BoatUtility

boatUtility.GetBoat = function()
	boatUtility.Cheapest = boatUtility.Cheapest or boatUtility.CheapestName()
	local v3, v4, v5 = pairs(workspace.Boats:GetChildren())

	for _, v8 in v3, v4, v5 do
		local flag = v8.Name == boatUtility.Cheapest
		local owner

		if flag then
			owner = v8:FindFirstChild("Owner")
		else
			owner = flag
		end

		owner = owner and v8.Owner.Value == localPlayer and v8:FindFirstChildWhichIsA("VehicleSeat", true)

		if owner then
			if owner.Position.Y > -20 then
				if (owner.Position - humanoidRootPart.Position).Magnitude < 1000 then
					return owner, v8
				end

				continue
			end

			continue
		end
	end
end

boatUtility.GetDealer = function()
	local huge = math.huge
	local position = nil

	for _, v5 in pairs({ workspace.NPCs, replicatedStorage.NPCs }) do
		local v6, v7, v8 = pairs(v5:GetChildren())

		for _, v11 in v6, v7, v8 do
			local flag = v11.Name == "Boat Dealer"
			local basePart

			if flag then
				local humanoidRootPart2 = v11:FindFirstChild("HumanoidRootPart")

				if humanoidRootPart2 then
					basePart = humanoidRootPart2
				else
					basePart = v11:FindFirstChildWhichIsA("BasePart", true)
				end
			else
				basePart = flag
			end

			if basePart and (basePart.Position - humanoidRootPart.Position).Magnitude < huge then
				huge = (basePart.Position - humanoidRootPart.Position).Magnitude
				position = basePart.Position
			end
		end
	end

	return position
end

boatUtility.CheapestName = function()
	local BoatInfo = require(replicatedStorage.Modules.BoatInfo)
	local v3 = pairs
	local getForDealer = BoatInfo.getForDealer
	local str

	if tostring(localPlayer.Team) == "Marines" then
		str = "Marine"
	else
		str = "Pirate"
	end

	local v4, v5, v6 = v3(getForDealer(str))
	local huge = math.huge
	local str2 = "Dinghy"

	for _, v9 in v4, v5, v6 do
		local v10 = BoatInfo.List[v9]

		if not v10.Unlockable then
			local v14 = v10

			if v14.RequiresFastBoat then
			elseif v14.Cost >= 1000 then
				if v14.Cost < huge then
					huge = v14.Cost
					str2 = v9
				end
			end
		end
	end

	return str2
end

boatUtility.Travel = function(arg)
	if tick() < (boatUtility.StuckUntil or 0) then
		return tweenUtility.FlyTo(arg)
	end
	local v3, v4 = boatUtility.GetBoat()

	if v3 then
		local v5 = v3
		local v6 = v4
		local v7 = v5

		if humanoid.SeatPart == v7 then
			if not boatUtility.Connection then
				local v8 = boatUtility
				local position = v7.Position
				boatUtility.CheckAt = tick()
				v8.CheckPos = position
			end

			local checkAt = boatUtility.CheckAt

			if tick() - checkAt > 2 then
				if (v7.Position - boatUtility.CheckPos).Magnitude < 100 then
					local v8 = boatUtility
					local stucks

					if tick() - (boatUtility.StuckAt or 0) < 30 then
						stucks = boatUtility.Stucks + 1
					else
						stucks = 1
					end

					v8.Stucks = stucks
					boatUtility.StuckAt = tick()
					local v9 = boatUtility
					local now2 = tick()
					local v10, v11, n

					if boatUtility.Stucks >= 3 then
						v10 = v9
						v11 = now2
						n = 30
					else
						v10 = v9
						v11 = now2
						n = 1
					end

					v10.StuckUntil = v11 + n
					return tweenUtility.FlyTo(arg)
				end

				local v8 = boatUtility
				local position = v7.Position
				boatUtility.CheckAt = tick()
				v8.CheckPos = position
			end

			return boatUtility.Sail(v7, v6, arg)
		end

		v3 = v7

		if humanoid.SeatPart then
			if humanoid.SeatPart.Parent then
				if humanoid.SeatPart then
					boatUtility.Stop()

					if v3 then
						boatUtility.DealerUntil = 0
						if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
							return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
						end
						tweenUtility.Stop()
						humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
						return v3:Sit(humanoid)
					end
				elseif v3 then
					boatUtility.DealerUntil = 0
					if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
						return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
					end
					tweenUtility.Stop()
					humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
					return v3:Sit(humanoid)
				end
			else
				humanoid.Sit = true
				task.wait(0.2)

				if humanoid.SeatPart then
					boatUtility.Stop()

					if v3 then
						boatUtility.DealerUntil = 0
						if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
							return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
						end
						tweenUtility.Stop()
						humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
						return v3:Sit(humanoid)
					end
				elseif v3 then
					boatUtility.DealerUntil = 0
					if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
						return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
					end
					tweenUtility.Stop()
					humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
					return v3:Sit(humanoid)
				end
			end
		elseif humanoid.SeatPart then
			boatUtility.Stop()

			if v3 then
				boatUtility.DealerUntil = 0
				if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
					return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
				end
				tweenUtility.Stop()
				humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
				return v3:Sit(humanoid)
			end
		elseif v3 then
			boatUtility.DealerUntil = 0
			if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
				return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
			end
			tweenUtility.Stop()
			humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
			return v3:Sit(humanoid)
		end
	elseif humanoid.SeatPart then
		if humanoid.SeatPart.Parent then
			if humanoid.SeatPart then
				boatUtility.Stop()

				if v3 then
					boatUtility.DealerUntil = 0
					if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
						return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
					end
					tweenUtility.Stop()
					humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
					return v3:Sit(humanoid)
				end
			elseif v3 then
				boatUtility.DealerUntil = 0
				if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
					return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
				end
				tweenUtility.Stop()
				humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
				return v3:Sit(humanoid)
			end
		else
			humanoid.Sit = true
			task.wait(0.2)

			if humanoid.SeatPart then
				boatUtility.Stop()

				if v3 then
					boatUtility.DealerUntil = 0
					if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
						return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
					end
					tweenUtility.Stop()
					humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
					return v3:Sit(humanoid)
				end
			elseif v3 then
				boatUtility.DealerUntil = 0
				if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
					return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
				end
				tweenUtility.Stop()
				humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
				return v3:Sit(humanoid)
			end
		end
	elseif humanoid.SeatPart then
		boatUtility.Stop()

		if v3 then
			boatUtility.DealerUntil = 0
			if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
				return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
			end
			tweenUtility.Stop()
			humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
			return v3:Sit(humanoid)
		end
	elseif v3 then
		boatUtility.DealerUntil = 0
		if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
			return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
		end
		tweenUtility.Stop()
		humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
		return v3:Sit(humanoid)
	end

	local flag = tick() < (boatUtility.DealerUntil or 0)
	local dealer

	if flag then
		dealer = boatUtility.Dealer

		if not dealer then
			dealer = boatUtility.GetDealer()
			if not dealer then
				return tweenUtility.FlyTo(arg)
			end
		end
	else
		dealer = boatUtility.GetDealer()
		if not dealer then
			return tweenUtility.FlyTo(arg)
		end
	end

	if tick() < (boatUtility.FailUntil or 0) then
		return tweenUtility.FlyTo(arg)
	end
	local v5

	if flag then
		v5 = dealer
	else
		if (dealer - humanoidRootPart.Position).Magnitude > (arg - humanoidRootPart.Position).Magnitude * 0.5 then
			return tweenUtility.FlyTo(arg)
		end

		if flag then
			v5 = dealer
		else
			v5 = dealer
			local v6 = boatUtility
			local v7 = boatUtility
			local dealerUntil = tick() + 30
			v6.Dealer = v5
			v7.DealerUntil = dealerUntil
		end
	end

	if (v5 - humanoidRootPart.Position).Magnitude > 10 then
		return tweenUtility.FlyTo(v5 + Vector3.new(0, 3, 0))
	end

	if tick() < (boatUtility.BuyUntil or 0) then
		return
	end
	boatUtility.BuyUntil = tick() + 5

	if replicatedStorage.Remotes.CommF_:InvokeServer("BuyBoat", boatUtility.CheapestName()) ~= 1 then
		local v6 = boatUtility
		boatUtility.FailUntil = tick() + 60
		v6.DealerUntil = 0
	end
end

boatUtility.Sail = function(seat, arg, goal)
	boatUtility.Goal = goal
	boatUtility.Seat = seat
	if boatUtility.Connection then
		return
	end
	tweenUtility.Stop()

	for _, descendant in pairs(arg:GetDescendants()) do
		if descendant:IsA("BasePart") then
			descendant.CanCollide = false
		end
	end

	boatUtility.Connection = Services.RunService.Heartbeat:Connect(function(A)
		if genv.AutoBountyRun ~= now then
			local N = boatUtility.Stop
			return N()
		elseif seat.Parent then
			if humanoid.SeatPart ~= seat then
				local N = boatUtility.Stop
				return N()
			end
		else
			local N = boatUtility.Stop
			return N()
		end
		if seat:FindFirstChildOfClass("BodyVelocity") then
			seat:FindFirstChildOfClass("BodyVelocity").MaxForce = Vector3.new(1 / 0, 1 / 0, 1 / 0)
		end
		if seat:FindFirstChildOfClass("BodyPosition") then
			seat:FindFirstChildOfClass("BodyPosition").MaxForce = Vector3.new(0, 0, 0)
		end
		local N = seat.Position
		local p = Vector3.new(boatUtility.Goal.X - N.X, 0, boatUtility.Goal.Z - N.Z)
		if p.Magnitude < 20 then
			return
		end
		local b = Vector3.new(N.X, N.Y + math.clamp(160 - N.Y, -200 * A, 200 * A), N.Z)
			+ p.Unit * math.min(p.Magnitude, 450 * A)
		seat.CFrame = CFrame.lookAt(b, b + p.Unit)
		seat.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
		seat.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
	end)
end

boatUtility.Stop = function()
	local seat

	if boatUtility.Connection then
		boatUtility.Connection:Disconnect()
		boatUtility.Connection = nil
		seat = boatUtility.Seat
	else
		seat = boatUtility.Seat
	end

	if seat and seat.Parent then
		local bodyVelocity = seat:FindFirstChildOfClass("BodyVelocity")

		if bodyVelocity then
			bodyVelocity.Velocity = Vector3.zero
		end

		seat.AssemblyLinearVelocity = Vector3.zero
	end

	boatUtility.Seat = nil

	if humanoid.SeatPart then
		local seatWeld = humanoid.SeatPart:FindFirstChild("SeatWeld")

		if seatWeld then
			seatWeld:Destroy()
		end

		humanoid.Sit = false
		return
	end
end


local gravityUtility = AutoBounty.GravityUtility

gravityUtility.GetRemote = function(arg)
	for _, child in pairs(arg:GetChildren()) do
		if child.Name == "" then
			return arg:FindFirstChild("RemoteFunction")
		end
	end

	local tbl3 = {}

	for _, v3 in pairs({ localPlayer.Backpack, character }) do
		for _, child in pairs(v3:GetChildren()) do
			if child:IsA("Tool") then
				table.insert(tbl3, child)
			end
		end
	end

	local v3, v4, v5 = pairs(humanoid:GetChildren())

	for _, v8 in v3, v4, v5 do
		local flag = v8.Name == ""
		local isRemoteFunction

		if flag then
			isRemoteFunction = v8:IsA("RemoteFunction")
		else
			isRemoteFunction = flag
		end

		if isRemoteFunction then
			local num = tonumber(v8:GetDebugId(0))
			local v17, v18, v19 = pairs(tbl3)

			local v23 = num
			local n3 = -1
			local v24 = nil

			for _, v31 in v17, v18, v19 do
				local v32 = v23
				local v33 = n3
				local v34 = v24
				local v35 = v32
				local num2 = tonumber(v31:GetDebugId(0))

				if num2 < v35 then
					local v36 = v33

					v23 = v35
					local v43 = num2
					local v44 = v36

					if v43 > v44 then
						n3 = v43
						v24 = v31
					else
						local v53 = v34
						n3 = v44
						v24 = v53
					end
				else
					local v36 = v33
					local v37 = v34
					v23 = v35
					n3 = v36
					v24 = v37
				end
			end

			local v31 = v24

			if v31 == arg then
				return v8
			end

			continue
		end
	end
end

gravityUtility.Locked = function()
	for _, v3 in pairs({ localPlayer.Backpack, character }) do
		for _, child in pairs(v3:GetChildren()) do
			if tostring(child:GetAttribute("Locks")):find("GravityFlight") then
				return true
			end
		end
	end
end

gravityUtility.Owned = function()
	local gravityGravity = localPlayer.Backpack:FindFirstChild("Gravity-Gravity")

	if gravityGravity then
		if gravityGravity:FindFirstChild("Level") and gravityGravity.Level.Value >= 100 then
			return gravityGravity
		end
	else
		gravityGravity = character:FindFirstChild("Gravity-Gravity")

		if gravityGravity and gravityGravity:FindFirstChild("Level") and gravityGravity.Level.Value >= 100 then
			return gravityGravity
		end
	end
end

gravityUtility.Ready = function()
	if tick() >= (gravityUtility.NextAt or 0) then
		return gravityUtility.Owned()
	end
end

gravityUtility.Teleport = function(arg, arg2)
	local v3 = gravityUtility.GetRemote(arg)

	if v3 then
		tweenUtility.Stop()
		boatUtility.Stop()

		if arg.Parent ~= character then
			humanoid:EquipTool(arg)
			task.wait(0.5)
			for _, conn in pairs(getconnections(replicatedStorage.Effect.Bindable.Event)) do
				conn:Disable()
			end
		end

		local now2 = tick()
		local position = humanoidRootPart.Position
		pcall(v3.InvokeServer, v3, "F", true, CFrame.new(arg2), arg2, true)
		local v4 = gravityUtility
		local now3 = tick()
		local v5, v6, n

		if tick() - now2 < 0.3 then
			v5 = v4
			v6 = now3
			n = 1
		else
			local v7 = position
			v5 = v4
			v6 = now3

			if (humanoidRootPart.Position - v7).Magnitude < 300 then
				n = 1
			else
				n = 8
			end
		end

		v5.NextAt = v6 + n

				for _, conn in pairs(getconnections(replicatedStorage.Effect.Bindable.Event)) do
			conn:Disable()
		end

		for i = 1, 8 do
			task.wait(0.25)

			if gravityUtility.Locked() then
				if arg.Parent ~= character then
					humanoid:EquipTool(arg)
				end

				pcall(v3.InvokeServer, v3, "F", humanoidRootPart.CFrame)
				continue
			end

			break
		end

		tweenUtility.FlyTo(humanoidRootPart.Position)
		return
	end

	gravityUtility.NextAt = tick() + 30
end


local hopUtility = AutoBounty.HopUtility

hopUtility.AtRisk = function()
	local inCombat = localPlayer.PlayerGui.Main.BottomHUDList.InCombat
	return inCombat.Visible and inCombat.Text:find("risk")
end

hopUtility.Hop = function()
	if hopUtility.AtRisk() then
		return
	end

	if tick() < (hopUtility.HopUntil or 0) then
		return
	end
	hopUtility.HopUntil = tick() + 30

	local ok, result = pcall(function()
		return Services.HttpService:JSONDecode(request({
			Url = "https://games.roblox.com/v1/games/"
				.. game.PlaceId
				.. "/servers/Public?sortOrder=Desc&limit=100&excludeFullGames=true",
			Method = "GET",
		}).Body)
	end)

	local tbl3 = {}
	local v3 = pairs
	local v4, v5, tbl4

	if ok then
		local v6 = result
		local v7 = tbl3
		local v8 = v3
		local data2 = v6.data

		if data2 then
			v4 = v7
			v5 = v8
			tbl4 = data2
		else
			v4 = v7
			v5 = v8
			tbl4 = {}
		end
	else
		v4 = tbl3
		v5 = v3
		tbl4 = {}
	end

	for _, v6 in v5(tbl4) do
		if v6.id ~= game.JobId and v6.playing < v6.maxPlayers then
			table.insert(v4, v6.id)
		end
	end

	if #v4 == 0 then
		return
	end
	local tbl5 = { table.unpack(v4, 1, math.min(#v4, 5)) }
	replicatedStorage.__ServerBrowser:InvokeServer("teleport", tbl5[math.random(#tbl5)])
end


AutoBounty.TargetUtility.TeamCheck = function(arg)
	local str = tostring(localPlayer.Team)

	if not arg then
		return false
	end

	if not arg.Team then
		return false
	end

	if str == "Marines" and tostring(arg.Team) == str then
		return false
	end

	return true
end

AutoBounty.TargetUtility.OutsideSafeZone = function(arg)
	if arg:GetAttribute("IslandRaiding") == true then
		return false
	end

	if arg.Character and arg.Character:GetAttribute("InCombat") then
		return true
	end

	if arg:GetAttribute("InSafeZone") == true then
		return false
	end
	local humanoidRootPart2 = arg.Character and arg.Character:FindFirstChild("HumanoidRootPart")
	local safeZones = workspace._WorldOrigin:FindFirstChild("SafeZones")

	if not humanoidRootPart2 then
		return true
	end

	if not safeZones then
		return true
	end

	local v3, v4, v5 = pairs(safeZones:GetChildren())

	for _, v8 in v3, v4, v5 do
		local specialMesh = v8:FindFirstChildOfClass("SpecialMesh")

		if specialMesh then
			local v9 = humanoidRootPart2

			local v13 = specialMesh
			local v14 = v9

			if (v14.Position - v8.Position).Magnitude < v8.Size.X * v13.Scale.X / 2 + 30 then
				return false
			end
			humanoidRootPart2 = v14
		end
	end

	return true
end

AutoBounty.TargetUtility.Alive = function(arg)
	return arg
		and arg.Parent
		and arg:FindFirstChild("Humanoid")
		and arg.Humanoid.Health >= 0.36
		and arg:FindFirstChild("HumanoidRootPart")
end

AutoBounty.TargetUtility.PvpDisabled = function(arg)
	local flag = not arg

	if arg then
		flag = arg:GetAttribute("PvpDisabled") and arg:GetAttribute("PvpDisabled") == true
	end

	return flag
end

AutoBounty.TargetUtility.RaceV4Enabled = function(arg)
	return arg and arg:FindFirstChild("RaceTransformed") and arg.RaceTransformed.Value
end

AutoBounty.TargetUtility.GetEnemies = function()
	local tbl3 = {}
	local v3 = pairs
	local players2 = players:GetPlayers()

	for _, v4 in v3(players2) do
		if
			v4 ~= localPlayer
			and v4.Character
			and AutoBounty.TargetUtility.Alive(v4.Character)
			and AutoBounty.TargetUtility.TeamCheck(v4)
			and not AutoBounty.TargetUtility.PvpDisabled(v4)
		then
			table.insert(tbl3, v4)
		end
	end

	return tbl3
end

AutoBounty.TargetUtility.NearbyV4 = function(arg, arg2)
	local v3, v4, v5 = pairs(players:GetPlayers())

	for _, v8 in v3, v4, v5 do
		if v8 ~= localPlayer then
			local humanoidRootPart2 = AutoBounty.TargetUtility.TeamCheck(v8)

			humanoidRootPart2 = humanoidRootPart2 and v8.Character and v8.Character:FindFirstChild("HumanoidRootPart")

			if humanoidRootPart2 then
				local position = humanoidRootPart2.Position
				local v16

				if arg then
					v16 = position
				else
					v16 = position
				end

				local position2 = arg or humanoidRootPart.Position
				local magnitude = (v16 - position2).Magnitude
				local v21, n3

				if arg2 then
					v21 = magnitude
					n3 = arg2
				else
					v21 = magnitude
					n3 = 250
				end

				if v21 <= n3 then
					if AutoBounty.TargetUtility.RaceV4Enabled(v8.Character) then
						return humanoidRootPart2
					end

					continue
				end

				continue
			end
		end
	end
end

local IsTransformed = require(replicatedStorage.Util.IsTransformed)

AutoBounty.TargetUtility.OnEventIsland = function(arg, arg2)
	local targetUtility = AutoBounty.TargetUtility

	if tick() - (targetUtility.IslandsAt or 0) > 2 then
		targetUtility.IslandsAt = tick()
		targetUtility.Islands = {}
		local v3, v4, v5 = pairs(workspace._WorldOrigin.Locations:GetChildren())

		for _, v8 in v3, v4, v5 do
			local specialMesh = v8:FindFirstChildOfClass("SpecialMesh")
			local pos = v8.Name:find("Prehistoric")
			local pos2

			if pos then
				pos2 = pos
			else
				pos2 = v8.Name:find("Kitsune")
			end

			local pos3

			if specialMesh then
				if pos2 then
					pos3 = pos2
				else
					pos3 = v8.Name:find("Mirage")
				end

				pos3 = pos3 or v8.Name:find("Mystic")
			else
				pos3 = specialMesh
			end

			if pos3 then
				local insert = table.insert
				local islands = targetUtility.Islands
				local tbl3 = {}
				local position = v8.Position
				local n3 = v8.Size.X * specialMesh.Scale.X / 2
				local str

				if pos2 then
					str = "Lethal"
				else
					str = pos2
				end

				if not str then
					str = "Event"
				end

				tbl3[1] = position
				tbl3[2] = n3
				tbl3[3] = str
				insert(islands, tbl3)
			end
		end

		local v8, v9, v10 = pairs({ "MirageIsland", "MysticIsland", "PrehistoricIsland", "KitsuneIsland" })

		for _, v13 in v8, v9, v10 do
			local v14 = workspace.Map:FindFirstChild(v13)

			if v14 then
				local v18 = v14

				if v18:FindFirstChildWhichIsA("BasePart", true) then
					local boundingBox, v23 = v18:GetBoundingBox()
					local insert = table.insert
					local islands = targetUtility.Islands
					local tbl3 = {}
					local position = boundingBox.Position
					local n5 = math.max(v23.X, v23.Z) / 2 + 300
					local flag = v13 == "PrehistoricIsland"
					local flag2

					if flag then
						flag2 = flag
					else
						flag2 = v13 == "KitsuneIsland"
					end

					if flag2 then
						flag2 = "Lethal"
					end

					if not flag2 then
						flag2 = "Event"
					end

					tbl3[1] = position
					tbl3[2] = n5
					tbl3[3] = flag2
					insert(islands, tbl3)
				end
			end
		end

		local v13 = pairs
		local children

		if workspace:FindFirstChild("SeaBeasts") then
			children = workspace.SeaBeasts:GetChildren() or {}
		else
			children = {}
		end

		local v14, v15, v16 = v13(children)

		for _, v19 in v14, v15, v16 do
			local humanoidRootPart2 = v19:FindFirstChild("HumanoidRootPart")

			if humanoidRootPart2 then
				local v23 = humanoidRootPart2

				local insert = table.insert
				local islands = targetUtility.Islands
				local tbl3 = {}
				local position = v23.Position
				local pos = v19.Name:find("Leviathan")
				local str

				if pos then
					str = "Lethal"
				else
					str = pos
				end

				str = str or "Sea"
				tbl3[1] = position
				tbl3[2] = 1500
				tbl3[3] = str
				insert(islands, tbl3)
			end
		end
	end

	for _, island in pairs(targetUtility.Islands) do
		if island[3] == arg2 and (arg - island[1]).Magnitude < island[2] then
			return true
		end
	end
end

AutoBounty.TargetUtility.CanTarget = function(arg)
	if not arg.Character then
		return false
	end

	if not AutoBounty.TargetUtility.Alive(arg.Character) then
		return false
	end

	local settings = genv.ConfigAutoBounty.Settings

	if settings.SkipSeaEvent and arg.Character.Humanoid.Sit then
		return false
	end

	if settings.SkipRaceV4 then
		if AutoBounty.TargetUtility.RaceV4Enabled(arg.Character) then
			return false
		end

		if AutoBounty.TargetUtility.NearbyV4(arg.Character.HumanoidRootPart.Position, 400) then
			return false
		end
	end

	local position = arg.Character.HumanoidRootPart.Position
	if position.Y < -500 then
		return false
	end

	if AutoBounty.TargetUtility.OnEventIsland(position, "Lethal") then
		return false
	end
	local v3

	if settings.InstantTP then
		if not AutoBounty.GravityUtility.Owned() then
			if AutoBounty.TargetUtility.OnEventIsland(position, "Event") then
				return false
			end

			if settings.SkipSeaEvent then
				v3 = position
				local attribute = arg:GetAttribute("DangerLevel") or 0
				if attribute > 1 then
					return false
				end

				if arg:GetAttribute("InDangerZone") then
					return false
				end
				local attribute2 = arg:GetAttribute("DistanceFromIslands") or 0
				if attribute2 > 300 then
					return false
				end

				if AutoBounty.TargetUtility.OnEventIsland(v3, "Sea") then
					return false
				end
			end
		end
	else
		if AutoBounty.TargetUtility.OnEventIsland(position, "Event") then
			return false
		end

		if settings.SkipSeaEvent then
			v3 = position
			if (arg:GetAttribute("DangerLevel") or 0) > 1 then
				return false
			end

			if arg:GetAttribute("InDangerZone") then
				return false
			end

			if (arg:GetAttribute("DistanceFromIslands") or 0) > 300 then
				return false
			end

			if AutoBounty.TargetUtility.OnEventIsland(v3, "Sea") then
				return false
			end
		end
	end

	if arg.Data.Level.Value < localPlayer.Data.Level.Value * 0.75 then
		return false
	end
	local flag = AutoBounty.TargetUtility.OutsideSafeZone(arg)

	if flag then
		local v4 = AutoBounty.TargetUtility.PvpDisabled(arg)
		local flag2 = not v4

		if v4 then
			flag = flag2
		else
			local v5 = IsTransformed(arg, true)
			local flag3 = not v5

			if v5 then
				flag = flag3
			else
				local v6 = AutoBounty.StateUtility.Blacklist[arg]
				local flag4 = not v6

				if v6 then
					flag = flag4
				else
					flag = not AutoBounty.StateUtility.Dangerous[tostring(arg.UserId)]
				end
			end
		end
	end

	return flag
end

AutoBounty.TargetUtility.PickNearest = function()
	local target = AutoBounty.TargetUtility.Target

	if
		target
		and target:FindFirstChild("Humanoid")
		and target.Humanoid.Health <= 0
		and players:FindFirstChild(target.Name)
	then
		AutoBounty.StateUtility.Blacklist[players[target.Name]] = true
	end

	local v3, v4, v5 = pairs(AutoBounty.TargetUtility.GetEnemies())
	local huge = math.huge
	local character2 = nil

	for _, v6 in v3, v4, v5 do
		if AutoBounty.TargetUtility.CanTarget(v6) then
			local magnitude = (v6.Character.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude

			if magnitude <= huge then
				huge = magnitude
				character2 = v6.Character
			end
		end
	end

	AutoBounty.TargetUtility.Target = character2
	return character2
end


local mouse = localPlayer:GetMouse()
local reShootGunEvent = replicatedStorage.Modules.Net:WaitForChild("RE/ShootGunEvent")

AutoBounty.AimUtility.TargetInRange = function()
	if genv.AutoBountyRun == now then
		local target = AutoBounty.TargetUtility.Target

		if target then
			local humanoidRootPart2 = target:FindFirstChild("HumanoidRootPart")

			if humanoidRootPart2 and (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude < 200 then
				return target
			end
		end

		return
	end
end

AutoBounty.AimUtility.Velocity = Vector3.zero

AutoBounty.AimUtility.Predict = function(arg)
	local velocity = AutoBounty.AimUtility.Velocity
	local position = arg.HumanoidRootPart.Position
	if (position - humanoidRootPart.Position).Magnitude < 30 then
		return position
	end
	local v3 = velocity
	local v4 = position
	local n = Vector3.new(v3.X, v3.Y * 0.5, v3.Z) * (localPlayer:GetNetworkPing() + 0.1)
	local n2

	if n.Magnitude > 20 then
		n2 = n.Unit * 20
	else
		n2 = n
	end

	return v4 + n2
end

AutoBounty.AimUtility.Connection = Services.RunService.Heartbeat:Connect(function(A)
	local A = AutoBounty.AimUtility
	if genv.AutoBountyRun ~= now then
		return A.Connection:Disconnect()
	end
	local p = AutoBounty.TargetUtility.Target
	local N = p and (p:FindFirstChild("HumanoidRootPart"))
		if (N and N ~= A.Part) or not N then
		A.Part, A.Last, A.LastAt, A.Velocity = N, N and N.Position, tick(), Vector3.new(0.0, 0.0, 0.0)
		return
	end
	if tick() - A.LastAt < 0.15 then
		return
	end
	local l = (N.Position - A.Last) / (tick() - A.LastAt)
	local b = (l * Vector3.new(1, 0, 1)).Magnitude > 450 and not p.Humanoid.SeatPart
	A.Fast = b and (A.Fast or 0) + 1 or 0
	A.Velocity = A.Fast >= 3 and Vector3.new(0.0, 0.0, 0.0) or b and A.Velocity or A.Velocity:Lerp(l, 0.5)
	A.Last, A.LastAt = N.Position, tick()
end)

AutoBounty.AimUtility.FacingCFrame = function(arg)
	if (arg - humanoidRootPart.Position).Magnitude < 1 then
		return CFrame.new(arg)
	end
	return CFrame.lookAt(arg, arg + (arg - humanoidRootPart.Position).Unit)
end


local espUtility = AutoBounty.EspUtility
local v3 = pairs
local autoBountyEsp = genv.AutoBountyEsp
local v4, tbl3

if autoBountyEsp then
	v4 = v3
	tbl3 = autoBountyEsp
else
	v4 = v3
	tbl3 = {}
end

for _, v5 in v4(tbl3) do
	pcall(v5.Destroy, v5)
end

espUtility.Highlight = Instance.new("Highlight")
espUtility.Highlight.FillColor = Color3.new(1, 0.23529411852359772, 0.23529411852359772)
espUtility.Highlight.FillTransparency = 0.6
espUtility.Highlight.OutlineColor = Color3.new(1, 1, 1)
espUtility.Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
espUtility.Highlight.Parent = workspace.CurrentCamera
espUtility.Info = Drawing.new("Text")
local info = espUtility.Info
local info2 = espUtility.Info
local info3 = espUtility.Info
espUtility.Info.Center = true
info.Outline = true
info2.Size = 15
info3.Color = Color3.new(1, 1, 1)
espUtility.Line = Drawing.new("Line")
local line = espUtility.Line
espUtility.Line.Thickness = 1.5
line.Color = Color3.new(1, 0.23529411852359772, 0.23529411852359772)
espUtility.Aim = Drawing.new("Circle")
local aim = espUtility.Aim
local aim2 = espUtility.Aim
espUtility.Aim.Radius = 6
aim.Thickness = 1.5
aim2.Color = Color3.new(1, 0.23529411852359772, 0.23529411852359772)
genv.AutoBountyEsp = { espUtility.Highlight, espUtility.Info, espUtility.Line, espUtility.Aim }

espUtility.Spectate = function(arg, wanted)
	if wanted == espUtility.Wanted then
		if arg.CameraSubject == wanted then
			return
		end

		if espUtility.Moving then
			return
		end
	else
		local v5 = espUtility
		local v6 = espUtility
		local now2 = tick()
		v5.Wanted = wanted
		v6.WantedAt = now2
		if arg.CameraSubject == wanted then
			return
		end

		if espUtility.Moving then
			return
		end
	end

	if espUtility.Subject == wanted then
		arg.CameraSubject = wanted
		return
	end
	local wantedAt = espUtility.WantedAt
	local n = tick() - wantedAt
	local flag

	if wanted == humanoid then
		flag = n < 2
	else
		flag = n < 0.5
	end

	if flag then
		return
	end

	if wanted.Parent then
		local humanoidRootPart2 = wanted.Parent:FindFirstChild("HumanoidRootPart")

		if humanoidRootPart2 then
			local now2 = tick()
			local position = arg.Focus.Position
			local n2 = arg.CFrame.Position - position
			local n3 = math.max(n2.Magnitude, 5)
			local cameraMaxZoomDistance = localPlayer.CameraMaxZoomDistance
			local n4 = math.max((humanoidRootPart2.Position - position).Magnitude, 1)

			local function fn2(arg2)
				local log = math.log
				return math.sign(arg2) * log(math.abs(arg2) + math.sqrt(arg2 * arg2 + 1))
			end

			local n5 = -fn2((cameraMaxZoomDistance ^ 2 - n3 ^ 2 + n4 ^ 2) / 2 * n3 * n4)
			local n6 = -fn2((cameraMaxZoomDistance ^ 2 - n3 ^ 2 - n4 ^ 2) / 2 * cameraMaxZoomDistance * n4)
			local n7 = math.clamp(1.5 + (n6 - n5) * 0.25, 2.5, 5)
			local unit, cameraMinZoomDistance, str, raycastParams

			if (n2 * Vector3.new(1, 0, 1)).Magnitude > 0.1 then
				unit = (n2 * Vector3.new(1, 0, 1)).Unit or Vector3.new(0, 0, 1)
			else
				unit = Vector3.new(0, 0, 1)
				cameraMinZoomDistance = localPlayer.CameraMinZoomDistance
				str = "AutoBountySpectate" .. now
				raycastParams = RaycastParams.new()
				raycastParams.FilterDescendantsInstances = { character, humanoidRootPart2.Parent }
				raycastParams.RespectCanCollide = true
				espUtility.Moving = true
				localPlayer.CameraMinZoomDistance = cameraMaxZoomDistance
				Services.RunService:BindToRenderStep(str, Enum.RenderPriority.Camera.Value + 1, function()
					local A = humanoidRootPart2.Parent
							and genv.AutoBountyRun == now
							and math.min((tick() - now2) / n7, 1)
						or 1
					local b = 1 - (1 - A ^ 1.5) ^ 3
					local d = n5 + (n6 - n5) * b
					local Q, L, X =
						6000 * math.tanh(n3 * math.cosh(n5) / math.cosh(d) / 6000),
						position:Lerp(
							humanoidRootPart2.Position + Vector3.new(0, 1.5, 0),
							n3 * math.cosh(n5) * (math.tanh(d) - math.tanh(n5)) / n4
						),
						math.clamp((A - 0.45) / 0.55, 0, 1)
					d = CFrame.Angles(0, 6.283185307179586 * X * X * (3 - 2 * X), 0)
					X = d:VectorToWorldSpace(
						n2.Unit:Lerp(
							Vector3.new(0.0, 1.0, 0.0),
							0.9 * math.max(1 - (n3 + (cameraMaxZoomDistance - n3) * b) / Q, 0)
						).Unit
					)
					b = A > 0.7 and workspace:Raycast(L, X * Q, raycastParams)
					if b then
							Q = math.max((b.Position - L).Magnitude - 1, 5)
						end
					arg.CFrame = CFrame.lookAt(
						L + X * Q,
						L,
						Vector3.new(0.0, 1.0, 0.0):Lerp(-d:VectorToWorldSpace(unit), math.abs(X.Y) ^ 4)
					)
					if A < 1 then
						return
					end
					Services.RunService:UnbindFromRenderStep(str)
					arg.CameraSubject = genv.AutoBountyRun == now and wanted or humanoid
					localPlayer.CameraMinZoomDistance = cameraMinZoomDistance
					espUtility.Subject = wanted
					espUtility.Moving = false
				end)
				return
			end

			cameraMinZoomDistance = localPlayer.CameraMinZoomDistance
			str = "AutoBountySpectate" .. now
			raycastParams = RaycastParams.new()
			raycastParams.FilterDescendantsInstances = { character, humanoidRootPart2.Parent }
			raycastParams.RespectCanCollide = true
			espUtility.Moving = true
			localPlayer.CameraMinZoomDistance = cameraMaxZoomDistance
			Services.RunService:BindToRenderStep(str, Enum.RenderPriority.Camera.Value + 1, function()
				local A = humanoidRootPart2.Parent and genv.AutoBountyRun == now and math.min((tick() - now2) / n7, 1)
					or 1
				local b = 1 - (1 - A ^ 1.5) ^ 3
				local d = n5 + (n6 - n5) * b
				local Q, L, X =
					6000 * math.tanh(n3 * math.cosh(n5) / math.cosh(d) / 6000),
					position:Lerp(
						humanoidRootPart2.Position + Vector3.new(0, 1.5, 0),
						n3 * math.cosh(n5) * (math.tanh(d) - math.tanh(n5)) / n4
					),
					math.clamp((A - 0.45) / 0.55, 0, 1)
				d = CFrame.Angles(0, 6.283185307179586 * X * X * (3 - 2 * X), 0)
				X = d:VectorToWorldSpace(
					n2.Unit:Lerp(
						Vector3.new(0.0, 1.0, 0.0),
						0.9 * math.max(1 - (n3 + (cameraMaxZoomDistance - n3) * b) / Q, 0)
					).Unit
				)
				b = A > 0.7 and workspace:Raycast(L, X * Q, raycastParams)
				Q = if b then math.max((b.Position - L).Magnitude - 1, 5) else Q
				arg.CFrame = CFrame.lookAt(
					L + X * Q,
					L,
					Vector3.new(0.0, 1.0, 0.0):Lerp(-d:VectorToWorldSpace(unit), math.abs(X.Y) ^ 4)
				)
				if A < 1 then
					return
				end
				Services.RunService:UnbindFromRenderStep(str)
				arg.CameraSubject = genv.AutoBountyRun == now and wanted or humanoid
				localPlayer.CameraMinZoomDistance = cameraMinZoomDistance
				espUtility.Subject = wanted
				espUtility.Moving = false
			end)
			return
		end
	end
end

espUtility.Connection = Services.RunService.RenderStepped:Connect(function()
	local A = workspace.CurrentCamera
	if genv.AutoBountyRun ~= now then
		A.CameraType = Enum.CameraType.Custom
		A.CameraSubject = humanoid
		local N = espUtility.Connection
		return N:Disconnect()
	end
	local N = AutoBounty.TargetUtility.Target
	local l = N and (N:FindFirstChild("HumanoidRootPart"))
	local U = l and (players:GetPlayerFromCharacter(N))
	espUtility.Highlight.Adornee = U and N
	local Q = genv.ConfigAutoBounty.Settings.SpectateTarget and U and N.Humanoid or humanoid
	espUtility.Spectate(A, Q)
	local p, b = A:WorldToViewportPoint(l and l.Position + Vector3.new(0, 4, 0) or Vector3.new(0.0, 0.0, 0.0))
	espUtility.Info.Visible = U and b and p.Z > 0 or false
	if espUtility.Info.Visible then
		espUtility.Info.Position = Vector2.new(p.X, p.Y - 18)
		espUtility.Info.Text = string.format(
			"%s | %d%% | %d",
			U.DisplayName,
			N.Humanoid.Health / N.Humanoid.MaxHealth * 100,
			(l.Position - humanoidRootPart.Position).Magnitude
		)
	end
	p = AutoBounty.AimUtility.TargetInRange()
	b, Q =
		p and A:WorldToViewportPoint(humanoidRootPart.Position),
		p and A:WorldToViewportPoint(AutoBounty.AimUtility.Predict(N))
	espUtility.Line.Visible = p and b.Z > 0 and Q.Z > 0 or false
	espUtility.Aim.Visible = espUtility.Line.Visible
	if not espUtility.Line.Visible then
		return
	end
	espUtility.Line.From, espUtility.Line.To = Vector2.new(b.X, b.Y), Vector2.new(Q.X, Q.Y)
	espUtility.Aim.Position = espUtility.Line.To
end)


genv.AutoBountyHooks = genv.AutoBountyHooks or {}
local autoBountyHooks = genv.AutoBountyHooks
autoBountyHooks.Index = function(A, b)
	local d = b == "Hit" and A == mouse and not checkcaller() and AutoBounty.AimUtility.TargetInRange()
	if d then
		local N, D = AutoBounty.AimUtility.FacingCFrame, AutoBounty.AimUtility
		return N(D.Predict(d))
	end
	d = autoBountyHooks.OldIndex
	return d(A, b)
end
autoBountyHooks.Namecall = function(A, ...)
	local b = getnamecallmethod()
	if checkcaller() then
		local d = autoBountyHooks.OldNamecall
		return d(A, ...)
	end
	if b ~= "FireServer" then
		local d = autoBountyHooks.OldNamecall
		return d(A, ...)
	end
	b = A == reShootGunEvent or A.Parent and A.Parent.ClassName == "Tool"
	local d = b and AutoBounty.AimUtility.TargetInRange()
	if d and A == reShootGunEvent then
		b = autoBountyHooks.OldNamecall
		return b(A, d.HumanoidRootPart.Position, { d.HumanoidRootPart })
	end
	if d then
		local p, D = ..., AutoBounty.AimUtility.Predict(d)
		if typeof(p) == "Vector3" then
			b = autoBountyHooks.OldNamecall
			return b(A, D)
		end
		if typeof(p) == "CFrame" then
			local p, d = autoBountyHooks.OldNamecall, AutoBounty.AimUtility
			return p(A, d.FacingCFrame(D))
		end
	end
	b = autoBountyHooks.OldNamecall
	return b(A, ...)
end

if not autoBountyHooks.OldIndex then
	autoBountyHooks.OldIndex = hookmetamethod(
		game,
		"__index",
		newcclosure(function(A, p)
			local l = autoBountyHooks.Index
			return l(A, p)
		end)
	)
	autoBountyHooks.OldNamecall = hookmetamethod(
		game,
		"__namecall",
		newcclosure(function(A, ...)
			local p = autoBountyHooks.Namecall
			return p(A, ...)
		end)
	)
end

autoBountyHooks.AimHit = function()
	local v5 = AutoBounty.AimUtility.TargetInRange()
	local mouseHit

	if v5 then
		mouseHit = AutoBounty.AimUtility.FacingCFrame(AutoBounty.AimUtility.Predict(v5)) or autoBountyHooks.MouseHit
	else
		mouseHit = autoBountyHooks.MouseHit
		return mouseHit
	end

	return mouseHit
end

if not autoBountyHooks.MouseHit then
	local Mouse = require(replicatedStorage.Mouse)
	local v5 = getrawmetatable(Mouse)
	local index = v5.__index
	autoBountyHooks.MouseHit = rawget(Mouse, "Hit")
	rawset(Mouse, "Hit", nil)
	v5.__newindex = function(A, p, l)
		if p == "Hit" then
			autoBountyHooks.MouseHit = l
			return
		end
		rawset(A, p, l)
	end
	v5.__index = function(A, l)
		if l ~= "Hit" then
			return index(A, l)
		end

		local b = autoBountyHooks.AimHit
		return b()
	end
end

local Receiver = require(replicatedStorage.Effect.Receiver)
genv.AutoBountyHandle = genv.AutoBountyHandle or Receiver.handleClientEvent

Receiver.handleClientEvent = function(arg, arg2, arg3, arg4)
	if genv.AutoBountyRun == now then
		return
	end
	return genv.AutoBountyHandle(arg, arg2, arg3, arg4)
end

for _, v5 in pairs(getconnections(replicatedStorage.Effect.Bindable.Event)) do
	v5:Disable()
end

task.spawn(function()
	while task.wait(1) do
		if genv.AutoBountyRun == now then
			if not character:FindFirstChild("AntiMover") then
				local folder = Instance.new("Folder")
				folder.Name = "AntiMover"
				folder.Parent = character
			end

			lighting.FogEnd = 1000000
			local lightingLayers = lighting:FindFirstChild("LightingLayers")

			if lightingLayers then
				for _, child in pairs(lightingLayers:GetChildren()) do
					if child:GetAttribute("Intensity") then
						child:SetAttribute("Intensity", 0)
					end
				end
			end

			continue
		end

		break
	end
end)

task.spawn(function()
	while task.wait(1) do
		if genv.AutoBountyRun == now then
			local target = AutoBounty.TargetUtility.Target
			local flag = target
				and target:FindFirstChild("HumanoidRootPart")
				and (target.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude < 300

			if not character:FindFirstChild("HasBuso") then
				pcall(replicatedStorage.Remotes.CommF_.InvokeServer, replicatedStorage.Remotes.CommF_, "Buso")
			end

			if localPlayer:GetAttribute("PvpDisabled") then
				replicatedStorage.Remotes.CommF_:InvokeServer("EnablePvp")
			end

			if flag then
				local om = require(replicatedStorage.Global).OM

				if om and not localPlayer:GetAttribute("KenActive") then
					om:setActive(true)
					replicatedStorage.Remotes.CommE:FireServer("Ken", true)
				end

				if genv.ConfigAutoBounty.Settings.AutoTurnV3 then
					replicatedStorage.Remotes.CommE:FireServer("ActivateAbility")
				end

				local raceEnergy = character:FindFirstChild("RaceEnergy")
				local raceTransformed = character:FindFirstChild("RaceTransformed")
				local awakening = localPlayer.Backpack:FindFirstChild("Awakening")
					or character:FindFirstChild("Awakening")

				if genv.ConfigAutoBounty.Settings.AutoTurnV4 and raceEnergy and raceEnergy.Value >= 1 then
					local v5 = awakening

					if raceTransformed and not raceTransformed.Value and v5 and v5:FindFirstChild("RemoteFunction") then
						task.spawn(pcall, v5.RemoteFunction.InvokeServer, v5.RemoteFunction, true)
					end
				end
			end

			continue
		end

		break
	end
end)


local stateUtility = AutoBounty.StateUtility

stateUtility.MarkDangerous = function(arg)
	if arg then
		stateUtility.Blacklist[arg] = true
		stateUtility.Dangerous[tostring(arg.UserId)] = true
		writefile(Folder .. "/Dangerous.json", Services.HttpService:JSONEncode(stateUtility.Dangerous))
		return
	end
end

require(replicatedStorage.Effect.Payload)

replicatedStorage.Remotes.FX.OnClientEvent:Connect(function(arg, arg2)
	local sender = arg2.Sender

	if genv.AutoBountyRun == now then
		if not sender then
			return
		end

		if sender == localPlayer then
			return
		end

		if not sender.Character then
			return
		end

		local dodgeSkills = genv.ConfigAutoBounty.Settings.DodgeSkills or {
							"Kitsune.C", "Kitsune.ZTransformed", "Ghoul.Grab", "Ghoul.Tentacle",
							"Portal.XInit", "Door.X", "CursedDualKatana.Z", "CursedDualKatana.X",
							"TrueTripleKatana.Skill2", "SoulGuitar.Z", "SoulGuitar.XChargeUp",
						}
						if not table.find(dodgeSkills, arg2.Name) then
							
		local humanoidRootPart2 = sender.Character:FindFirstChild("HumanoidRootPart")
		local n = humanoidRootPart2 and humanoidRootPart.Position - humanoidRootPart2.Position

		if not n then
			return
		end

		if n.Magnitude > 150 then
			return
		end
		stateUtility.DodgeUntil = tick() + 0.6
		stateUtility.DodgeFrom = humanoidRootPart2
		return
	end
end)

stateUtility.ShouldRetreat = function()
	local safeMode = genv.ConfigAutoBounty.Settings.SafeMode
	local n = humanoid.Health / humanoid.MaxHealth * 100
	local target = AutoBounty.TargetUtility.Target
	local playerFromCharacter, safe

	if n < safeMode[2] then
		if stateUtility.Safe then
			if target then
				playerFromCharacter = players:GetPlayerFromCharacter(target)

				if n < 50 then
					if playerFromCharacter then
						if stateUtility.Blacklist[playerFromCharacter] then
							if n < safeMode[2] then
								stateUtility.Safe = true

								if n > safeMode[3] then
									stateUtility.Safe = false
									safe = safeMode[1] and stateUtility.Safe
								else
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								end
							elseif n > safeMode[3] then
								stateUtility.Safe = false
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							else
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							end
						elseif target:FindFirstChild("HumanoidRootPart") then
							if (target.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude < 150 then
								if target.Humanoid.Health / target.Humanoid.MaxHealth * 100 > n then
									stateUtility.MarkDangerous(playerFromCharacter)

									if n < safeMode[2] then
										stateUtility.Safe = true

										if n > safeMode[3] then
											stateUtility.Safe = false
											safe = safeMode[1]
											if safe then
												safe = stateUtility.Safe
												return safe
											end
										else
											safe = safeMode[1]
											if safe then
												safe = stateUtility.Safe
												return safe
											end
										end
									elseif n > safeMode[3] then
										stateUtility.Safe = false
										safe = safeMode[1]
										if safe then
											safe = stateUtility.Safe
											return safe
										end
									else
										safe = safeMode[1]
										if safe then
											safe = stateUtility.Safe
											return safe
										end
									end
								elseif n < safeMode[2] then
									stateUtility.Safe = true

									if n > safeMode[3] then
										stateUtility.Safe = false
										safe = safeMode[1]
										if safe then
											safe = stateUtility.Safe
											return safe
										end
									else
										safe = safeMode[1]
										if safe then
											safe = stateUtility.Safe
											return safe
										end
									end
								elseif n > safeMode[3] then
									stateUtility.Safe = false
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								else
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								end
							elseif n < safeMode[2] then
								stateUtility.Safe = true

								if n > safeMode[3] then
									stateUtility.Safe = false
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								else
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								end
							elseif n > safeMode[3] then
								stateUtility.Safe = false
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							else
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							end
						elseif n < safeMode[2] then
							stateUtility.Safe = true

							if n > safeMode[3] then
								stateUtility.Safe = false
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							else
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							end
						elseif n > safeMode[3] then
							stateUtility.Safe = false
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						else
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						end
					elseif n < safeMode[2] then
						stateUtility.Safe = true

						if n > safeMode[3] then
							stateUtility.Safe = false
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						else
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						end
					elseif n > safeMode[3] then
						stateUtility.Safe = false
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					else
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					end
				elseif n < safeMode[2] then
					stateUtility.Safe = true

					if n > safeMode[3] then
						stateUtility.Safe = false
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					else
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					end
				elseif n > safeMode[3] then
					stateUtility.Safe = false
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				else
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				end
			elseif n < safeMode[2] then
				stateUtility.Safe = true

				if n > safeMode[3] then
					stateUtility.Safe = false
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				else
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				end
			elseif n > safeMode[3] then
				stateUtility.Safe = false
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			else
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			end
		elseif target then
			stateUtility.MarkDangerous(players:GetPlayerFromCharacter(target))
			playerFromCharacter = players:GetPlayerFromCharacter(target)

			if n < 50 then
				if playerFromCharacter then
					if stateUtility.Blacklist[playerFromCharacter] then
						if n < safeMode[2] then
							stateUtility.Safe = true

							if n > safeMode[3] then
								stateUtility.Safe = false
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							else
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							end
						elseif n > safeMode[3] then
							stateUtility.Safe = false
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						else
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						end
					elseif target:FindFirstChild("HumanoidRootPart") then
						if (target.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude < 150 then
							if target.Humanoid.Health / target.Humanoid.MaxHealth * 100 > n then
								stateUtility.MarkDangerous(playerFromCharacter)

								if n < safeMode[2] then
									stateUtility.Safe = true

									if n > safeMode[3] then
										stateUtility.Safe = false
										safe = safeMode[1]
										if safe then
											safe = stateUtility.Safe
											return safe
										end
									else
										safe = safeMode[1]
										if safe then
											safe = stateUtility.Safe
											return safe
										end
									end
								elseif n > safeMode[3] then
									stateUtility.Safe = false
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								else
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								end
							elseif n < safeMode[2] then
								stateUtility.Safe = true

								if n > safeMode[3] then
									stateUtility.Safe = false
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								else
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								end
							elseif n > safeMode[3] then
								stateUtility.Safe = false
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							else
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							end
						elseif n < safeMode[2] then
							stateUtility.Safe = true

							if n > safeMode[3] then
								stateUtility.Safe = false
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							else
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							end
						elseif n > safeMode[3] then
							stateUtility.Safe = false
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						else
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						end
					elseif n < safeMode[2] then
						stateUtility.Safe = true

						if n > safeMode[3] then
							stateUtility.Safe = false
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						else
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						end
					elseif n > safeMode[3] then
						stateUtility.Safe = false
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					else
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					end
				elseif n < safeMode[2] then
					stateUtility.Safe = true

					if n > safeMode[3] then
						stateUtility.Safe = false
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					else
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					end
				elseif n > safeMode[3] then
					stateUtility.Safe = false
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				else
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				end
			elseif n < safeMode[2] then
				stateUtility.Safe = true

				if n > safeMode[3] then
					stateUtility.Safe = false
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				else
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				end
			elseif n > safeMode[3] then
				stateUtility.Safe = false
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			else
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			end
		elseif n < safeMode[2] then
			stateUtility.Safe = true

			if n > safeMode[3] then
				stateUtility.Safe = false
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			else
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			end
		elseif n > safeMode[3] then
			stateUtility.Safe = false
			safe = safeMode[1]
			if safe then
				safe = stateUtility.Safe
				return safe
			end
		else
			safe = safeMode[1]
			if safe then
				safe = stateUtility.Safe
				return safe
			end
		end
	elseif target then
		playerFromCharacter = players:GetPlayerFromCharacter(target)

		if n < 50 then
			if playerFromCharacter then
				if stateUtility.Blacklist[playerFromCharacter] then
					if n < safeMode[2] then
						stateUtility.Safe = true

						if n > safeMode[3] then
							stateUtility.Safe = false
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						else
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						end
					elseif n > safeMode[3] then
						stateUtility.Safe = false
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					else
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					end
				elseif target:FindFirstChild("HumanoidRootPart") then
					if (target.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude < 150 then
						if target.Humanoid.Health / target.Humanoid.MaxHealth * 100 > n then
							stateUtility.MarkDangerous(playerFromCharacter)

							if n < safeMode[2] then
								stateUtility.Safe = true

								if n > safeMode[3] then
									stateUtility.Safe = false
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								else
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								end
							elseif n > safeMode[3] then
								stateUtility.Safe = false
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							else
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							end
						elseif n < safeMode[2] then
							stateUtility.Safe = true

							if n > safeMode[3] then
								stateUtility.Safe = false
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							else
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							end
						elseif n > safeMode[3] then
							stateUtility.Safe = false
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						else
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						end
					elseif n < safeMode[2] then
						stateUtility.Safe = true

						if n > safeMode[3] then
							stateUtility.Safe = false
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						else
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						end
					elseif n > safeMode[3] then
						stateUtility.Safe = false
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					else
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					end
				elseif n < safeMode[2] then
					stateUtility.Safe = true

					if n > safeMode[3] then
						stateUtility.Safe = false
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					else
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					end
				elseif n > safeMode[3] then
					stateUtility.Safe = false
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				else
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				end
			elseif n < safeMode[2] then
				stateUtility.Safe = true

				if n > safeMode[3] then
					stateUtility.Safe = false
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				else
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				end
			elseif n > safeMode[3] then
				stateUtility.Safe = false
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			else
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			end
		elseif n < safeMode[2] then
			stateUtility.Safe = true

			if n > safeMode[3] then
				stateUtility.Safe = false
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			else
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			end
		elseif n > safeMode[3] then
			stateUtility.Safe = false
			safe = safeMode[1]
			if safe then
				safe = stateUtility.Safe
				return safe
			end
		else
			safe = safeMode[1]
			if safe then
				safe = stateUtility.Safe
				return safe
			end
		end
	elseif n < 50 then
		if n < safeMode[2] then
			stateUtility.Safe = true

			if n > safeMode[3] then
				stateUtility.Safe = false
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			else
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			end
		elseif n > safeMode[3] then
			stateUtility.Safe = false
			safe = safeMode[1]
			if safe then
				safe = stateUtility.Safe
				return safe
			end
		else
			safe = safeMode[1]
			if safe then
				safe = stateUtility.Safe
				return safe
			end
		end
	elseif n < safeMode[2] then
		stateUtility.Safe = true

		if n > safeMode[3] then
			stateUtility.Safe = false
			safe = safeMode[1]
			if safe then
				safe = stateUtility.Safe
				return safe
			end
		else
			safe = safeMode[1]
			if safe then
				safe = stateUtility.Safe
				return safe
			end
		end
	elseif n > safeMode[3] then
		stateUtility.Safe = false
		safe = safeMode[1]
		if safe then
			safe = stateUtility.Safe
			return safe
		end
	else
		safe = safeMode[1]
		if safe then
			safe = stateUtility.Safe
			return safe
		end
	end

	return safe
end

stateUtility.RetreatGoal = function()
	local position = humanoidRootPart.Position
	local v5, v6, v7 = pairs(AutoBounty.TargetUtility.GetEnemies())
	local n = 600
	local v8 = nil

	for _, v11 in v5, v6, v7 do
		local humanoidRootPart2 = v11.Character:FindFirstChild("HumanoidRootPart")

		if humanoidRootPart2 then
			local v12 = n

			local v16 = v8
			local v17 = v12
			local v18 = humanoidRootPart2

			if (v18.Position - position).Magnitude < v17 then
				n = (v18.Position - position).Magnitude
				v8 = v18
			else
				local v23 = v16
				n = v17
				v8 = v23
			end
		end
	end

	local v11 = v8

	if not v11 then
		return Vector3.new(position.X, 2000, position.Z)
	end

	local n4 = (position - v11.Position) * Vector3.new(1, 0, 1)
	local cframe = CFrame.Angles(0, math.sin(tick() * 2) * 0.7, 0)
	local v12 = cframe
	local vectorToWorldSpace = cframe.VectorToWorldSpace
	local v13 = v12
	local v14, v15, unit, v16

	if n4.Magnitude > 0.1 then
		local v17 = n4
		v14 = vectorToWorldSpace
		v15 = v13
		unit = v17.Unit or Vector3.new(1, 0, 0)
	else
		v14 = vectorToWorldSpace
		v15 = v13
		unit = Vector3.new(1, 0, 0)
		v16 = v14(v15, unit)
		return Vector3.new(position.X, 2000, position.Z) + v16 * 400
	end

	v16 = v14(v15, unit)
	return Vector3.new(position.X, 2000, position.Z) + v16 * 400
end


local skillsUtility = AutoBounty.SkillsUtility

skillsUtility.IsReady = function(arg, arg2)
	local flag = localPlayer.PlayerGui.Main.Skills:FindFirstChild(arg.Name)
	flag = flag and flag:FindFirstChild(arg2)

	if flag then
		local cooldown = flag:FindFirstChild("Cooldown")

		if cooldown then
			flag = flag.Cooldown.Size.X.Scale == 0 and flag.Title.TextColor3 == Color3.new(1, 1, 1)
		else
			flag = cooldown
		end
	end

	return flag
end

skillsUtility.GetTool = function(arg)
	local v5 = nil

	for _, child in pairs(localPlayer.Backpack:GetChildren()) do
		if child:IsA("Tool") and child.ToolTip == arg then
			v5 = child
		end
	end

	for _, child in pairs(character:GetChildren()) do
		if child:IsA("Tool") and child.ToolTip == arg then
			v5 = child
		end
	end

	return v5
end

skillsUtility.SkipUntil = {}

skillsUtility.UseReady = function(arg)
	local flag = arg.Humanoid.Health <= arg.Humanoid.MaxHealth * 0.4
	local v5, v6, v7 = pairs({ "Blox Fruit", "Sword", "Gun", "Melee" })
	local flag2 = false

	for _, v10 in v5, v6, v7 do
		local v11 = genv.ConfigAutoBounty.Weapons[v10]
		local v12 = skillsUtility.GetTool(v10)

		if v11 and v11[1] and v12 then
			local now2 = tick()
			local v13 = skillsUtility.SkipUntil[v12.Name]
			local flag3

			if v13 then
				flag3 = now2 > v13
			else
				flag3 = now2 > 0
			end

			if flag3 then
				local flag4

				if flag then
					flag4 = v10 == "Melee"
				else
					flag4 = flag
				end

				if not flag4 then
					if v12.Parent ~= character then
						humanoid:EquipTool(v12)
						localPlayer.PlayerGui.Main.Skills:WaitForChild(v12.Name, 0.5)
						task.wait(0.05)
					end

					local v30, v31, v32 = pairs({ "Z", "X", "C", "V", "F" })

					local flag5 = false

					for k, v42 in v30, v31, v32 do
						local v43 = v11[k + 1]

						if v43 then
							local v50 = v43

							if v50[1] and AutoBounty.TargetUtility.Target and skillsUtility.IsReady(v12, v42) then
								local v59 = v50

								skillsUtility.CastingAt = tick()
								local n5 = 15
								local n6 = 1
								local n7 = 0 + n6

								while not ((arg.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude < 8) do
									task.wait(0.03)
									if n7 + n6 <= n5 then
										n7 += n6
										continue
									end
									break
								end

								virtualInputManager:SendKeyEvent(true, Enum.KeyCode[v42], false, game)
								task.wait(v59[2])
								virtualInputManager:SendKeyEvent(false, Enum.KeyCode[v42], false, game)
								task.wait(v59[3])
								flag5 = true
							end
						end
					end

					if not flag5 then
						skillsUtility.SkipUntil[v12.Name] = tick() + 1
					end

					if not flag2 then
						flag2 = flag5
					end
				end
			end
		end
	end

	skillsUtility.Empty = not flag2
	local Melee = skillsUtility.GetTool("Melee")
	if flag2 then
		return
	end

	if Melee then
		if flag then
			return
		end

		if (arg.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude > 15 then
			return
		end

		if Melee.Parent ~= character then
			humanoid:EquipTool(Melee)
		end

		local n3 = workspace.CurrentCamera.ViewportSize / 2
		virtualInputManager:SendMouseButtonEvent(n3.X, n3.Y, 0, true, game, 0)
		task.wait(0.05)
		virtualInputManager:SendMouseButtonEvent(n3.X, n3.Y, 0, false, game, 0)
		return
	end
end

task.spawn(function()
	while task.wait(0.05) do
		if genv.AutoBountyRun == now then
			local target = AutoBounty.TargetUtility.Target

			if
				target
				and target:FindFirstChild("HumanoidRootPart")
				and not stateUtility.Safe
				and (target.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude < 50
			then
				pcall(skillsUtility.UseReady, target)
			end

			continue
		end

		break
	end
end)

task.spawn(function()
	while task.wait(math.random(3, 8) / 10) do
		if genv.AutoBountyRun == now then
			local target = AutoBounty.TargetUtility.Target

			if
				target
				and target:FindFirstChild("HumanoidRootPart")
				and not stateUtility.Safe
				and tick() - (skillsUtility.CastingAt or 0) > 0.8
				and (target.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude < 50
			then
				local v5 = ({ "Q", "Space", "Space" })[math.random(3)]
				tweenUtility.FreeUntil = tick() + 0.35
				virtualInputManager:SendKeyEvent(true, Enum.KeyCode[v5], false, game)
				task.wait(0.05)
				virtualInputManager:SendKeyEvent(false, Enum.KeyCode[v5], false, game)
			end

			continue
		end

		break
	end
end)


autoBountyUI.SetTotal(tonumber(isfile(Folder .. "/TotalBounty.txt") and readfile(Folder .. "/TotalBounty.txt")) or 0)

local suspiciousKills

if genv.AutoBountySuspicious then
	if genv.AutoBountySuspicious[1] == game.JobId then
		suspiciousKills = genv.AutoBountySuspicious[2] or 0
	else
		suspiciousKills = 0
	end
else
	suspiciousKills = 0
end

hopUtility.SuspiciousKills = suspiciousKills

hopUtility.SuspiciousWatcher = replicatedStorage.Remotes.CommE.OnClientEvent:Connect(function(arg, arg2)
	if genv.AutoBountyRun ~= now then
		return hopUtility.SuspiciousWatcher:Disconnect()
	end

	if arg ~= "Notify" then
		return
	end

	if not tostring(arg2):find("uspicious") then
		return
	end

	hopUtility.SuspiciousKills = hopUtility.SuspiciousKills + 1
	genv.AutoBountySuspicious = { game.JobId, hopUtility.SuspiciousKills }
	return
end)

stateUtility.Format = function(arg)
	return (tostring(math.floor(arg)):reverse():gsub("%d%d%d", "%1,"):reverse():gsub("^,", ""))
end

stateUtility.Webhook = function(arg, arg2, arg3, arg4)
	local webhooks = genv.ConfigAutoBounty.Webhooks

	if webhooks and webhooks[1] then
		if webhooks[2] == "" then
			return
		end

		task.spawn(function()
			local imageUrl = arg4
				and Services.HttpService:JSONDecode(request({
					Url = "https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds="
						.. arg4
						.. "&size=150x150&format=Png",
					Method = "GET",
				}).Body).data[1].imageUrl

			local v8 = request
			local tbl4 = { Url = webhooks[2], Method = "POST", Headers = { ["Content-Type"] = "application/json" } }
			local httpService = Services.HttpService
			local v9 = httpService
			local jsonEncode = httpService.JSONEncode
			local v10 = v9
			local tbl5 = { username = "Night Hub", avatar_url = "https://nighthub.site/logo.png" }
			local tbl6 = {}

			local tbl7 = {
				author = { name = "Auto Bounty", icon_url = "https://nighthub.site/logo.png" },
				title = arg,
				description = arg2,
				color = 16747208,
				fields = arg3,
			}

			local v11 = imageUrl
			local thumbnail

			if v11 then
				thumbnail = { url = v11 }
			else
				thumbnail = v11
			end

			tbl7.thumbnail = thumbnail
			tbl7.image = { url = "https://nighthub.site/bounty.gif?v=2" }
			tbl7.footer = { text = "discord.gg/VnHnDCTVCE" }
			tbl7.timestamp = DateTime.now():ToIsoDate()
			tbl6[1] = tbl7
			tbl5.embeds = tbl6
			tbl4.Body = jsonEncode(v10, tbl5)
			v8(tbl4)
		end)

		return
	end
end

task.spawn(function()
	local value = localPlayer.leaderstats["Bounty/Honor"].Value
	local v8 = nil
	local str = "Unknown"

	while task.wait(0.5) do
		if genv.AutoBountyRun == now then
			local value2 = localPlayer.leaderstats["Bounty/Honor"].Value

			if value2 > value then
				autoBountyUI.AddEarned(value2 - value)
				autoBountyUI.AddKill()
				autoBountyUI.AddTotal(value2 - value)
				writefile(Folder .. "/TotalBounty.txt", tostring(autoBountyUI.Total))
				local webhook = stateUtility.Webhook
				local str2 = "+" .. stateUtility.Format(value2 - value)
				local tbl4 = {}
				local tbl5 = { name = "Bounty", value = stateUtility.Format(value2), inline = true }
				local tbl6 = { name = "Total", value = stateUtility.Format(autoBountyUI.Total), inline = true }
				local tbl7 = { name = "Account", value = "||" .. localPlayer.Name .. "||", inline = true }
				tbl4[1] = tbl5
				tbl4[2] = tbl6
				tbl4[3] = tbl7
				webhook(str2, str, tbl4, v8)
				value = value2
			else
				value = value2
			end

			local target = AutoBounty.TargetUtility.Target
			local playerFromCharacter = target and players:GetPlayerFromCharacter(target)

			if playerFromCharacter and target:FindFirstChild("Humanoid") and target.Humanoid.Health <= 0 then
				stateUtility.Blacklist[playerFromCharacter] = true
			end

			if
				playerFromCharacter
				and target:FindFirstChild("HumanoidRootPart")
				and target:FindFirstChild("Humanoid")
			then
				local str2 = playerFromCharacter.DisplayName .. " (@" .. playerFromCharacter.Name .. ")"
				local userId = playerFromCharacter.UserId

				autoBountyUI.SetTarget({
					Name = playerFromCharacter.DisplayName,
					UserId = playerFromCharacter.UserId,
					Level = playerFromCharacter.Data.Level.Value,
					Sea = tonumber(string.match(tostring(workspace:GetAttribute("MAP")), "%d")),
					Bounty = playerFromCharacter.leaderstats["Bounty/Honor"].Value,
					Health = target.Humanoid.Health / target.Humanoid.MaxHealth * 100,
					Distance = (target.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude,
				})

				v8 = userId
				str = str2
			elseif autoBountyUI.UserId then
				autoBountyUI.SetTarget()
			end

			continue
		end

		break
	end
end)

task.spawn(function()
	local health = humanoid.Health

	while task.wait(1) do
		if genv.AutoBountyRun == now then
			local target = AutoBounty.TargetUtility.Target

			if target then
				local v8 = health
				local v9 = target

				if v8 - humanoid.Health > humanoid.MaxHealth * 0.3 then
					stateUtility.MarkDangerous(players:GetPlayerFromCharacter(v9))
				end
			end

			health = humanoid.Health
			continue
		end

		break
	end
end)


AutoBounty.Step = function()
	local state = 1
	local v8, unit, v9, magnitude, magnitude2, n, v10, seatPart, v11, children, v12, __fit1294, __fis1294, __fic1294, v13, v14, extentsSize, v15, v16, v17, v18, vector, now2, v19, castingAt, n2, n3, dodgeFrom, unit2, lastHealth, lastHealth2, hurtAt, hoverUntil, v20, v21, v22, position, n4, v23, v24

	while true do
		if state <= 23 then
			if state == 1 then
				local bountyLock = genv.ConfigAutoBounty.BountyLock
				if not bountyLock then
					state = 2
					continue
				end

				if not bountyLock[1] then
					state = 2
					continue
				end

				if not (localPlayer.leaderstats["Bounty/Honor"].Value >= bountyLock[2]) then
					state = 2
					continue
				end

				if stateUtility.Locked then
					autoBountyUI.SetStatus("Bounty Locked")
					tweenUtility.FlyTo(Vector3.new(humanoidRootPart.Position.X, 9999999, humanoidRootPart.Position.Z))
					return task.wait(1)
				end

				stateUtility.Locked = true
				AutoBounty.TargetUtility.Target = nil
				local webhook = stateUtility.Webhook
				local v25 = stateUtility.Format(bountyLock[2])
				local tbl4 = {}

				local tbl5 = {
					name = "Bounty",
					value = stateUtility.Format(localPlayer.leaderstats["Bounty/Honor"].Value),
					inline = true,
				}

				local tbl6 = { name = "Total", value = stateUtility.Format(autoBountyUI.Total), inline = true }
				local tbl7 = { name = "Account", value = "||" .. localPlayer.Name .. "||", inline = true }
				tbl4[1] = tbl5
				tbl4[2] = tbl6
				tbl4[3] = tbl7
				webhook("Bounty Lock", v25, tbl4, localPlayer.UserId)
				autoBountyUI.SetStatus("Bounty Locked")
				tweenUtility.FlyTo(Vector3.new(humanoidRootPart.Position.X, 9999999, humanoidRootPart.Position.Z))
				return task.wait(1)
			elseif state == 2 then
				if stateUtility.ShouldRetreat() then
					autoBountyUI.SetStatus("Low HP")
					tweenUtility.FlyTo(stateUtility.RetreatGoal())
					return
				end

				if not genv.ConfigAutoBounty.Settings.SkipRaceV4 then
					state = 3
					continue
				end
				local v25 = AutoBounty.TargetUtility.NearbyV4()
				if not v25 then
					state = 3
					continue
				end
				autoBountyUI.SetStatus("Avoid V4")
				local n5 = (humanoidRootPart.Position - v25.Position) * Vector3.new(1, 0, 1)
				local position2 = v25.Position

				if n5.Magnitude > 0.1 then
					v8 = position2
					unit = n5.Unit
					if unit then
						state = 46
						continue
					end
				else
					v8 = position2
				end

				unit = Vector3.new(1, 0, 0)
				state = 46
			elseif state == 3 then
				local target = AutoBounty.TargetUtility.Target

				if target then
					local playerFromCharacter = players:GetPlayerFromCharacter(target)
					if hopUtility.SuspiciousKills >= 2 then
						state = 44
						continue
					end

					if not playerFromCharacter then
						state = 4
						continue
					end

					if not AutoBounty.TargetUtility.CanTarget(playerFromCharacter) then
						state = 4
						continue
					end
					v9 = target
					magnitude = (v9.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude
					magnitude2 = ((v9.HumanoidRootPart.Position - humanoidRootPart.Position) * Vector3.new(1, 0, 1)).Magnitude
					n = AutoBounty.AimUtility.Velocity * Vector3.new(1, 0, 1)

					if n.Magnitude > 100 then
						state = 5
					else
						state = 6
					end
				else
					if hopUtility.SuspiciousKills >= 2 then
						state = 44
						continue
					end
					state = 4
				end
			elseif state == 4 then
				v9 = AutoBounty.TargetUtility.PickNearest()
				if not v9 then
					state = 45
					continue
				end
				magnitude = (v9.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude
				magnitude2 = ((v9.HumanoidRootPart.Position - humanoidRootPart.Position) * Vector3.new(1, 0, 1)).Magnitude
				n = AutoBounty.AimUtility.Velocity * Vector3.new(1, 0, 1)
				if n.Magnitude > 100 then
					state = 5
					continue
				end
				v10 = nil
				if humanoid.Health < humanoid.MaxHealth * 0.5 then
					state = 8
					continue
				end

				if humanoid.Health >= humanoid.MaxHealth * 0.7 then
					state = 10
					continue
				end

				if magnitude > 150 and stateUtility.Healing then
					autoBountyUI.SetStatus("Healing")
					return tweenUtility.FlyTo(stateUtility.RetreatGoal())
				end

				if magnitude2 > 1500 then
					state = 12
				else
					state = 13
				end
			elseif state == 5 then
				local n5 = math.min(n.Magnitude + 100, 400)
				if not n5 then
					state = 6
					continue
				end
				v10 = n5
				state = 7
			elseif state == 6 then
				v10 = nil
				state = 7
			elseif state == 7 then
				if humanoid.Health < humanoid.MaxHealth * 0.5 then
					state = 8
				else
					state = 9
				end
			elseif state == 8 then
				stateUtility.Healing = true
				state = 9
			elseif state == 9 then
				if humanoid.Health >= humanoid.MaxHealth * 0.7 then
					state = 10
				else
					state = 11
				end
			elseif state == 10 then
				stateUtility.Healing = false
				state = 11
			elseif state == 11 then
				if magnitude > 150 and stateUtility.Healing then
					autoBountyUI.SetStatus("Healing")
					return tweenUtility.FlyTo(stateUtility.RetreatGoal())
				end

				if magnitude2 > 1500 then
					state = 12
					continue
				end

				if magnitude2 > 800 then
					state = 14
				else
					state = 15
				end
			elseif state == 12 then
				local v25 = gravityUtility.Ready()
				if not v25 then
					state = 13
					continue
				end
				autoBountyUI.SetStatus("Teleport")

				if humanoidRootPart.Position.Y < 250 then
					return tweenUtility.FlyTo(
						Vector3.new(humanoidRootPart.Position.X, 300, humanoidRootPart.Position.Z)
					)
				else
					local n5 = v9.HumanoidRootPart.Position
						+ ((humanoidRootPart.Position - v9.HumanoidRootPart.Position) * Vector3.new(1, 0, 1)).Unit
							* 150
					local z = n5.Z
					return gravityUtility.Teleport(v25, Vector3.new(n5.X, math.max(n5.Y + 60, 100), z))
				end
			elseif state == 13 then
				if magnitude2 > 800 then
					state = 14
				else
					state = 15
				end
			elseif state == 14 then
				if gravityUtility.Owned() then
					state = 15
					continue
				end
				stateUtility.Sailing = true
				state = 15
			elseif state == 15 then
				if not (magnitude2 < 300) then
					state = 16
					continue
				end
				stateUtility.Sailing = false
				state = 16
			elseif state == 16 then
				seatPart = v9.Humanoid.SeatPart
				v11 = pairs
				if not seatPart then
					state = 17
					continue
				end
				children = workspace.Boats:GetChildren()

				if children then
					state = 18
				else
					state = 17
				end
			elseif state == 17 then
				children = {}
				state = 18
			elseif state == 18 then
				local v25, v26, v27 = v11(children)
				v12 = nil
				__fit1294, __fis1294, __fic1294 = v25, v26, v27
				if type(__fit1294) ~= "table" then
					state = 19
					continue
				end
				__fit1294, __fis1294, __fic1294 = pairs(__fit1294)
				state = 19
			elseif state == 19 then
				local v25, v26 = __fit1294(__fis1294, __fic1294)
				__fic1294 = v25

				if v25 == nil then
					local v27 = seatPart
					local v28 = v12
					local v29 = v27

					if stateUtility.Sailing then
						autoBountyUI.SetStatus("Sailing")
						boatUtility.Travel(v9.HumanoidRootPart.Position)
						return
					else
						local v30 = v28
						local v31 = v29
						local v32 = v30

						if v32 then
							local v33 = v31
							local v34 = v32
							local v35 = v33

							if magnitude2 < 1500 then
								local v36 = v34
								v13 = v35
								v14 = v36
								extentsSize = v14:GetExtentsSize()
								if not (n.Magnitude > 20) then
									state = 36
									continue
								end
								local v37 = v13
								v15 = v14
								local v38 = v37
								local unit3 = n.Unit

								if unit3 then
									v16 = extentsSize
									v17 = unit3
									state = 37
									continue
								else
									local v39 = v15
									v13 = v38
									v14 = v39
									state = 36
									continue
								end
							end
						end

						if magnitude > 150 then
							autoBountyUI.SetStatus("Chasing")
							local n5 = AutoBounty.AimUtility.Predict(v9)
								+ n * math.min(magnitude / 300, 2)
								+ Vector3.new(0, 20, 0)

							if magnitude2 > 300 then
								v18 = n5
								if not (humanoidRootPart.Position.Y < 140) then
									state = 34
									continue
								end
								local vector2 =
									Vector3.new(humanoidRootPart.Position.X, 160, humanoidRootPart.Position.Z)
								if not vector2 then
									state = 34
									continue
								end
								vector = vector2
								state = 35
							else
								vector = n5
								state = 35
							end
						else
							now2 = tick()
							local n5 = now2 * 4 + math.sin(now2 * 1.3) * 6
							local n6 = 10 + math.sin(now2 * 2.7) * 4
							local vector2 =
								Vector3.new(math.cos(n5) * n6, 9 + math.sin(now2 * 3.3) * 6, math.sin(n5) * n6)

							if skillsUtility.Empty then
								v19 = vector2
								state = 21
							else
								v19 = vector2
								castingAt = skillsUtility.CastingAt
								if castingAt then
									state = 20
									continue
								end
								castingAt = 0
								state = 20
							end
						end
					end
				else
					local v27 = seatPart
					local v28 = v12
					local v29 = v27

					if v29:IsDescendantOf(v26) then
						seatPart = v29
						v12 = v26
						state = 19
					else
						local v30 = v28
						seatPart = v29
						v12 = v30
						state = 19
					end
				end
			elseif state == 20 then
				if now2 - castingAt < 0.6 then
					state = 21
					continue
				end
				n2 = 1
				state = 22
			elseif state == 21 then
				n2 = 0.3
				state = 22
			elseif state == 22 then
				n3 = v19 * n2
				local dodgeUntil = stateUtility.DodgeUntil

				if dodgeUntil then
					local flag = now2 < dodgeUntil

					if flag then
						dodgeFrom = stateUtility.DodgeFrom
						if not dodgeFrom then
							state = 23
							continue
						end

						if not dodgeFrom.Parent then
							state = 23
							continue
						end
						local n5 = (humanoidRootPart.Position - dodgeFrom.Position) * Vector3.new(1, 0, 1)

						if n5.Magnitude > 0.1 then
							unit2 = n5.Unit
						else
							n3 = Vector3.new(1, 0, 0) * 40 + Vector3.new(0, 30, 0)
							state = 23
							continue
						end
					else
						dodgeFrom = flag
						state = 23
						continue
					end
				else
					local flag = now2 < 0

					if flag then
						dodgeFrom = stateUtility.DodgeFrom
						if not dodgeFrom then
							state = 27
							continue
						end

						if not dodgeFrom.Parent then
							state = 27
							continue
						end
						local n5 = (humanoidRootPart.Position - dodgeFrom.Position) * Vector3.new(1, 0, 1)
						if not (n5.Magnitude > 0.1) then
							state = 25
							continue
						end
						unit2 = n5.Unit
					else
						dodgeFrom = flag
						state = 27
						continue
					end
				end

				if unit2 then
					state = 26
				else
					state = 25
				end
			elseif state == 23 then
				lastHealth = stateUtility.LastHealth
				if lastHealth then
					state = 24
					continue
				end
				lastHealth = 0
				state = 24
			end
		elseif state == 24 then
			if lastHealth - humanoid.Health > humanoid.MaxHealth * 0.02 then
				state = 29
			else
				state = 30
			end
		elseif state == 25 then
			unit2 = Vector3.new(1, 0, 0)
			state = 26
		elseif state == 26 then
			n3 = unit2 * 40 + Vector3.new(0, 30, 0)
			state = 27
		elseif state == 27 then
			lastHealth2 = stateUtility.LastHealth
			if lastHealth2 then
				state = 28
				continue
			end
			lastHealth2 = 0
			state = 28
		elseif state == 28 then
			if lastHealth2 - humanoid.Health > humanoid.MaxHealth * 0.02 then
				state = 29
			else
				state = 30
			end
		elseif state == 29 then
			stateUtility.HurtAt = now2
			state = 30
		elseif state == 30 then
			stateUtility.LastHealth = humanoid.Health
			if not skillsUtility.Empty then
				state = 32
				continue
			end
			hurtAt = stateUtility.HurtAt
			if hurtAt then
				state = 31
				continue
			end
			hurtAt = 0
			state = 31
		elseif state == 31 then
			if not (now2 - hurtAt < 1) then
				state = 32
				continue
			end
			stateUtility.HoverUntil = now2 + 2
			state = 32
		elseif state == 32 then
			hoverUntil = stateUtility.HoverUntil
			if hoverUntil then
				state = 33
				continue
			end
			hoverUntil = 0
			state = 33
		elseif state == 33 then
			local setStatus, str

			if now2 < hoverUntil then
				n3 = Vector3.new(n3.X, 70, n3.Z)
				setStatus = autoBountyUI.SetStatus
				str = "Hovering"
			else
				setStatus = autoBountyUI.SetStatus

				if dodgeFrom then
					str = "Dodging"
				else
					str = "Hunting"
				end
			end

			setStatus(str)
			local n5 = v9.HumanoidRootPart.Position + n * 0.15 + n3
			local z = n5.Z
			tweenUtility.FlyTo(Vector3.new(n5.X, math.max(n5.Y, 12), z), v9.HumanoidRootPart, v10)
			return
		elseif state == 34 then
			local z = v18.Z
			vector = Vector3.new(v18.X, math.max(v18.Y, 150), z)
			state = 35
		elseif state == 35 then
			tweenUtility.FlyTo(vector, v9.HumanoidRootPart, v10)
			return
		elseif state == 36 then
			local unit3 = (v13.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit
			v15 = v14
			v16 = extentsSize
			v17 = unit3
			state = 37
		elseif state == 37 then
			local raycastParams = RaycastParams.new()
			raycastParams.FilterDescendantsInstances = { character, v9 }
			local hit = workspace:Raycast(humanoidRootPart.Position, Vector3.new(0, -30, 0), raycastParams)

			if hit then
				local v25 = v15
				v20 = v16
				local v26 = hit
				if not v26.Instance:IsDescendantOf(v25) then
					state = 38
					continue
				end
				tweenUtility.Stop()

				if humanoidRootPart.Position.Y - v26.Position.Y < 8 then
					return autoBountyUI.SetStatus("On Boat")
				else
					humanoidRootPart.AssemblyLinearVelocity = n
						+ Vector3.new(0, humanoidRootPart.AssemblyLinearVelocity.Y, 0)
					return autoBountyUI.SetStatus("Landing")
				end
			else
				v20 = v16
				state = 38
			end
		elseif state == 38 then
			v21 = (humanoidRootPart.Position - v9.HumanoidRootPart.Position):Dot(v17)
			local n5 = math.max(v20.X, v20.Z) / 2

			if v21 <= 0 then
				v22 = n5
				if not (magnitude > 300) then
					state = 39
					continue
				end
				local v25 = gravityUtility.Ready()

				if v25 then
					autoBountyUI.SetStatus("Teleport")
					local n6 = v9.HumanoidRootPart.Position + v17 * (v22 + 60 + n.Magnitude * 1.5)
					return gravityUtility.Teleport(v25, Vector3.new(n6.X, v9.HumanoidRootPart.Position.Y + 20, n6.Z))
				else
					state = 39
				end
			else
				v22 = n5
				position = v9.HumanoidRootPart.Position
				if v21 > 0 then
					state = 40
					continue
				end
				n4 = v22 + 40 + n.Magnitude * magnitude / 300
				state = 42
			end
		elseif state == 39 then
			position = v9.HumanoidRootPart.Position

			if v21 > 0 then
				state = 40
			else
				state = 41
			end
		elseif state == 40 then
			local v25 = v21
			if not v25 then
				state = 41
				continue
			end
			v23 = position
			v24 = v25
			state = 43
		elseif state == 41 then
			n4 = v22 + 40 + n.Magnitude * magnitude / 300
			state = 42
		elseif state == 42 then
			v23 = position
			v24 = n4
			state = 43
		elseif state == 43 then
			local n5 = v23 + v17 * v24
			local setStatus = autoBountyUI.SetStatus
			local v25, v26, str

			if v21 > 0 then
				v25 = n5
				v26 = setStatus
				str = "Waiting Boat"
			else
				v25 = n5
				v26 = setStatus
				str = "Boarding"
			end

			v26(str)
			local flyTo = tweenUtility.FlyTo
			local vector2 = Vector3.new
			local x = v25.X
			local y = v9.HumanoidRootPart.Position.Y
			local n6

			if v21 > 0 then
				n6 = 8
			else
				n6 = 40
			end

			flyTo(vector2(x, y + n6, v25.Z), v9.HumanoidRootPart, math.clamp(n.Magnitude + 100, 300, 450))
			return
		elseif state == 44 then
			AutoBounty.TargetUtility.Target = nil
			state = 45
		elseif state == 45 then
			autoBountyUI.SetStatus("Hopping")
			tweenUtility.FlyTo(Vector3.new(humanoidRootPart.Position.X, 9999999, humanoidRootPart.Position.Z))
			hopUtility.Hop()
			return task.wait(1)
		elseif state == 46 then
			local n5 = v8 + unit * 400
			local z = n5.Z
			tweenUtility.FlyTo(Vector3.new(n5.X, math.max(humanoidRootPart.Position.Y, 300), z))
			return
		end
	end
end

while task.wait() do
	if genv.AutoBountyRun == now then
		local ok, result = pcall(AutoBounty.Step)

		if not ok then
			warn("AutoBounty", result)
		end

		continue
	end

	break
end
