-- XOTL License | © Xijum
-- Free use in Roblox games/groups
-- Modify & redistribute with credit
-- No warranty • No paid exclusivity
local GroupConfig = require(script.Parent.Parent.Config.GroupConfig)
local RoleConfig = require(script.Parent.Parent.Config.RoleConfig)
local RankService = require(script.Parent.RankService)

local RoleService = {}

function RoleService:GetRole(player: Player)
	local rank = RankService:GetRank(player, GroupConfig.GroupId)
	return GroupConfig.RankMap[rank] or GroupConfig.DefaultRole
end

function RoleService:GetPermissions(roleName: string)
	local role = RoleConfig.Roles[roleName]
	if not role then
		return {}
	end
	return role.Permissions or {}
end

return RoleService
