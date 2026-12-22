const Players = game:GetService("Players")
const ReplicatedStorage = game:GetService("ReplicatedStorage")

const Remotes = require(ReplicatedStorage.Shared.Remotes)
const State = require(ReplicatedStorage.Shared.State)

const function onPlayerAdded(player: Player)
	State.Player.Score.set(player, 0)
	Remotes.Announce.fire(player, `Welcome, {player.DisplayName}!`)
end

Players.PlayerAdded:Connect(onPlayerAdded)
for _, player in Players:GetPlayers() do
	onPlayerAdded(player)
end

Remotes.RequestPoint.connect(function(player, amount)
	State.Player.Score.set(player, State.Player.Score.get(player) + amount)
end)
