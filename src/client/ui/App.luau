-- Connects the UI to the live game. Components below it take plain props, so tests can render them
-- without a running game.
const Players = game:GetService("Players")

const React = require("@Packages/React")
const Remotes = require("@Shared/Remotes")
const State = require("@Shared/State")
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
