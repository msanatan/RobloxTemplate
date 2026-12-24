const Players = game:GetService("Players")

const React = require("@game/ReplicatedStorage/Packages/React")
const Remotes = require("@game/ReplicatedStorage/Shared/Remotes")
const State = require("@game/ReplicatedStorage/Shared/State")
const ScoreLabel = require("./ScoreLabel")
const useAttribute = require("./hooks/useAttribute")

const function App()
	const score = useAttribute(Players.LocalPlayer, State.Player.Score)
	return React.createElement("ScreenGui", { ResetOnSpawn = false }, {
		Score = React.createElement(ScoreLabel, {
			score = score,
			onActivated = function()
				Remotes.RequestPoint.fire(1)
			end,
		}),
	})
end

return App
