local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ModulesFolder = ReplicatedStorage:WaitForChild("Modules")

local FormsModule = require(ModulesFolder:WaitForChild("FormsModule"))
local BasePart = workspace:WaitForChild("BasePart")

local function GetValidPosition() -- Gets a position inside the Basepart's area
	-- Get the BasePart's size and position
	local size = BasePart.Size
	local pos = BasePart.Position
	local offsetY = 5

	local minX = pos.X - size.X/2
	local maxX = pos.X + size.X/2
	local minZ = pos.Z - size.Z/2
	local maxZ = pos.Z + size.Z/2

	local x = math.random() * (maxX - minX) + minX
	local y = pos.Y + size.Y/2 + offsetY
	local z = math.random() * (maxZ - minZ) + minZ

	return Vector3.new(x, y, z)
end

local CoinsFolder = workspace:FindFirstChild("Coins") or Instance.new("Folder", workspace)
CoinsFolder.Name = "Coins"

local Coins = {}

local CoinTypes = {
	{"NormalCoin", "Deep orange", 1, 5},
	{"SilverCoin", "Medium stone grey", 3, 5},
	{"GoldenCoin", "Daisy orange", 7, 2},
	{"SecretCoin", "Really black", 100, 1}
}

for _, data in ipairs(CoinTypes) do
	local Name, Color, Value, Count = data[1], data[2], data[3], data[4]
	for i = 1, Count do
		local Coin = ReplicatedStorage:WaitForChild("BaseCoin"):Clone()
		Coin.Parent = CoinsFolder
		Coin.Anchored = true
		local pos = GetValidPosition()
		FormsModule.SetupCoin(Coin, Name, Color, Value, pos)
		table.insert(Coins, Coin)
	end
end

RunService.Heartbeat:Connect(function()
	for _, Coin in pairs(Coins) do
		Coin.CFrame = Coin.CFrame * CFrame.Angles(0, math.rad(2), 0)
	end
end)
