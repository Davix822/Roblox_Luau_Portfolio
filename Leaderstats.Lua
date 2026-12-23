local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")
local RunService = game:GetService("RunService")

local playerDataStore = DataStoreService:GetDataStore("PlayerDataStore")
local loadedPlayers = {}

local function onPlayerAdded(player)
	local stats = Instance.new("Folder")
	stats.Name = "leaderstats"
	stats.Parent = player

	local money = Instance.new("IntValue")
	money.Name = "Money"
	money.Value = 0
	money.Parent = stats

	local playerKey = "Player_" .. player.UserId
	local success, data = pcall(function()
		return playerDataStore:GetAsync(playerKey)
	end)

	if success then
		if data then
			money.Value = data
		end
		loadedPlayers[player.UserId] = true
	end
end

local function savePlayerData(player)
	if not loadedPlayers[player.UserId] then return end

	local leaderstats = player:FindFirstChild("leaderstats")
	local money = leaderstats and leaderstats:FindFirstChild("Money")
	if not money then return end

	local playerKey = "Player_" .. player.UserId
	pcall(function()
		playerDataStore:SetAsync(playerKey, money.Value)
		print(player.UserId .. " has " .. money.Value)
	end)
end

local function onPlayerRemoving(player)
	savePlayerData(player)
	loadedPlayers[player.UserId] = nil
end

game:BindToClose(function()
	if RunService:IsStudio() then
		task.wait(2)
		return
	end

	for _, player in Players:GetPlayers() do
		savePlayerData(player)
	end
end)

for _, player in Players:GetPlayers() do
	task.spawn(onPlayerAdded, player)
end

Players.PlayerAdded:Connect(onPlayerAdded)
Players.PlayerRemoving:Connect(onPlayerRemoving)
