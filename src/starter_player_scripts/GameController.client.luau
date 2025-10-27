local player = game:GetService("Players").LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local RemoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")
local MovePieceEvent = RemoteEvents:WaitForChild("MovePiece")

local playerGui = player:WaitForChild("PlayerGui")

local gameGui = playerGui:WaitForChild("GameGui")
local rollGui = gameGui:WaitForChild("Roll")
local rollButton = rollGui:WaitForChild("RollButton")
local resultLabel = rollGui:WaitForChild("ResultLabel")

local function rollDice()
    local rollResult = math.random(1, 6)
    resultLabel.Text = "You rolled a " .. rollResult .. "!"
    print("Rolled a " .. rollResult)
    MovePieceEvent:FireServer(rollResult)
end

rollButton.MouseButton1Click:Connect(rollDice)
