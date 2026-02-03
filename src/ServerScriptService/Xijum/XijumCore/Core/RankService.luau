-- XOTL License | © Xijum
-- Free use in Roblox games/groups
-- Modify & redistribute with credit
-- No warranty • No paid exclusivity
local Players = game:GetService("Players")

local RankService = {}
RankService._rankCache = {}

function RankService:GetRank(player: Player, groupId: number)
	if self._rankCache[player] then
		return self._rankCache[player]
	end

	local rank = 0
	pcall(function()
		rank = player:GetRankInGroupAsync(groupId)
	end)

	self._rankCache[player] = rank
	return rank
end

function RankService:Clear(player: Player)
	self._rankCache[player] = nil
end

Players.PlayerRemoving:Connect(function(player: Player)
	RankService:Clear(player)
end)

return RankService
