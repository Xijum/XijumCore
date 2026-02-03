-- Demo usage of the Xijum-Core module
local XijumCore = _G.XijumCore
local Players = game:GetService("Players")
-- Example: Check if a user has a specific permission

Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function()
		local permission = "OpenGate"
		if XijumCore:HasPermission(player, permission) then
			print("User has the permission:", permission)
		else
			print("User does not have the permission:", permission)
		end
	end)
end)
