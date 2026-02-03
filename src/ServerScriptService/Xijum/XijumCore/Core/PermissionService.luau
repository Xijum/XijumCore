-- XOTL License | © Xijum
-- Free use in Roblox games/groups
-- Modify & redistribute with credit
-- No warranty • No paid exclusivity
local RoleService = require(script.Parent.RoleService)

local PermissionService = {}

local function permissionExists(permissionList, permission)
	for _, perm in ipairs(permissionList) do
		if perm == "*" or perm == permission then
			return true
		end
	end
	return false
end

function PermissionService:HasPermission(player: Player, permission: string)
	local role = RoleService:GetRole(player)
	local permissions = RoleService:GetPermissions(role)
	return permissionExists(permissions, permission)
end

function PermissionService:GetRole(player: Player)
	return RoleService:GetRole(player)
end

return PermissionService
