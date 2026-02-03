-- XOTL License | © Xijum
-- Free use in Roblox games/groups
-- Modify & redistribute with credit
-- No warranty • No paid exclusivity
local Logger = {}

function Logger:Info(msg)
	print("[XijumCore]", msg)
end

function Logger:Warn(msg)
	warn("[XijumCore]", msg)
end

return Logger
