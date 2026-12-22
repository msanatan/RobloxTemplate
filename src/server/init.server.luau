const Players = game:GetService("Players")

const Remotes = require("@Shared/Remotes")
const State = require("@Shared/State")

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
