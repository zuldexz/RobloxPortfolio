-- Get the DataStoreService
local DataStoreService = game:GetService("DataStoreService")
local PlayerData = DataStoreService:GetDataStore("PlayerData")

-- When a player joins the game
game.Players.PlayerAdded:Connect(function(Player)
	-- Create leaderstats folder
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = Player

	-- Create Cash value
	local Cash = Instance.new("NumberValue")
	Cash.Name = "Cash"
	Cash.Parent = leaderstats

	-- Load player's data from DataStore
	local success, data = pcall(function()
		return PlayerData:GetAsync(Player.UserId)
	end)

	if success then
		if data then
			Cash.Value = data.Cash or 0
		else
			Cash.Value = 0
		end
	else
		warn("Failed to get data for "..Player.Name..": "..tostring(data))
		Cash.Value = 0
	end
end)

-- When a player leaves the game
game.Players.PlayerRemoving:Connect(function(Player)
	local leaderstats = Player:FindFirstChild("leaderstats")
	if leaderstats then
		local Cash = leaderstats:FindFirstChild("Cash")
		if Cash then
			-- Save player's data to DataStore
			local success, err = pcall(function()
				PlayerData:SetAsync(Player.UserId, {Cash = Cash.Value})
			end)
			if not success then
				warn("Failed to save data for "..Player.Name..": "..tostring(err))
			end
		end
	end
end)
