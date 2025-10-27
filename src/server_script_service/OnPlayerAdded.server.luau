game:GetService("Players").PlayerAdded:Connect(function(player)
    
    local stats = Instance.new("IntValue")
	stats.Name = "leaderstats"
	stats.Parent = player


	local currentPiecePosition = Instance.new("NumberValue")
	currentPiecePosition.Name = "CurrentPiecePosition"
	currentPiecePosition.Value = 0
	currentPiecePosition.Parent = stats

end)