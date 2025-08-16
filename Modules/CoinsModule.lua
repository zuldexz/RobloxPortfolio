local Forms = {}

-- Table to keep track of cooldowns per coin per player
local Cooldowns = {}
local FuncModule = require(script.Parent:WaitForChild("FunctionsModule"))

function Forms.SetupCoin(Coin: BasePart, Name, Color, Value, Position: Vector3)
	-- Set the name and color
	Coin.Name = Name
	Coin.BrickColor = BrickColor.new(Color)
	Coin.Position = Position
	Coin.Anchored = true

	-- Store the coin value safely inside the part
	local CoinValue = Instance.new("IntValue")
	CoinValue.Name = "Value"
	CoinValue.Value = Value
	CoinValue.Parent = Coin

	-- Touch event with cooldown
	local COOLDOWN_TIME = 0.3 -- seconds

	Coin.Touched:Connect(function(hit)
		local player = game.Players:GetPlayerFromCharacter(hit.Parent)
		if not player then return end

		-- Check if leaderstats and Cash exist
		local leaderstats = player:FindFirstChild("leaderstats")
		if not leaderstats then return end
		local Cash = leaderstats:FindFirstChild("Cash")
		if not Cash then return end

		-- Create table for this coin if not exists
		if not Cooldowns[Coin] then
			Cooldowns[Coin] = {}
		end

		-- Check cooldown
		if Cooldowns[Coin][player.UserId] then
			return -- player still in cooldown
		end

		-- Add coin value to player's leaderstats
		Coin.CanTouch = false
		local Tween = FuncModule.CreateTween(Coin, 1, {Transparency = 1, Position = Coin.Position + Vector3.new(0, 3, 0)}, "Linear", "Out")
		Cash.Value += CoinValue.Value
		
		Tween.Completed:Connect(function()
			Coin:Destroy()
		end)

		-- Set cooldown
		Cooldowns[Coin][player.UserId] = true
		task.delay(COOLDOWN_TIME, function()
			Cooldowns[Coin][player.UserId] = nil
		end)
	end)
end

return Forms
