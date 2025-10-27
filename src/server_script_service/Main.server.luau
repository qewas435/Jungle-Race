local Players = game:GetService("Players")
local ServerStorage = game:GetService("ServerStorage")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")

local RemoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")
local MovePieceEvent = RemoteEvents:WaitForChild("MovePiece")

local PiecesFolder = ServerStorage:WaitForChild("Pieces")

local Points = workspace:WaitForChild("Points")
local Start = Points:WaitForChild("Start")

Players.PlayerAdded:Connect(function(player)
    local pieces = PiecesFolder:GetChildren()
    local randomPiece = pieces[math.random(1, #pieces)]
    local newPiece = randomPiece:Clone()
    newPiece:SetAttribute("OwnerUserName", player.Name)
    newPiece.Parent = workspace.Pieces
    newPiece.Position = Start.Position + Vector3.new(0, 5, 0)

    local currentPiecePosition = player:WaitForChild("leaderstats"):WaitForChild("CurrentPiecePosition")

    --print("Spawned piece for player:", player.Name, "at start position.")
    MovePieceEvent.OnServerEvent:Connect(function(UserName, moveIndex)
        --print("Received move request from UserName:", UserName, "to move by:", moveIndex)
        for _, piece in pairs(workspace.Pieces:GetChildren()) do
            --print("Checking piece with OwnerUserName:", piece:GetAttribute("OwnerUserName"))
            if piece:GetAttribute("OwnerUserName") == tostring(UserName) then
                --print("Found matching piece for UserName:", UserName)
                local newPosition = currentPiecePosition.Value + tonumber(moveIndex)
                local targetPoint = Points:FindFirstChild(tostring(newPosition))
                --print("Moving piece for UserName:", UserName, "to position:", newPosition)
                if targetPoint then
                    --print("Target point found at position:", targetPoint.Position)
                    newPiece.Position = targetPoint.Position + Vector3.new(0, 5, 0)
                    currentPiecePosition.Value = newPosition
                else
                    warn("Target point does not exist or Player exceeded board limits.")
                end
            else
                warn("No matching piece for UserName:", UserName, "on this piece.")
            end
        end
    end)
end)

