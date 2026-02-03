-- XOTL License | © Xijum
-- Free use in Roblox games/groups
-- Modify & redistribute with credit
-- No warranty • No paid exclusivity
local RoleConfig = {}

RoleConfig.Roles = {
	Admin = {
		Permissions = { "*" },
	},

	Officer = {
		Permmissions = {
			"AccessBase",
			"OpenGate",
			"UseTerminal",
		},
	},

	Staff = {
		Permmissions = {
			"UseTerminal",
		},
	},

	Visitor = {
		Permissions = {},
	},
}

return RoleConfig
