-- Connects the UI to the live game. Components below it take plain props, so tests can render them
-- without a running game.
const Players = game:GetService("Players")
const ReplicatedStorage = game:GetService("ReplicatedStorage")

const React = require(ReplicatedStorage.Packages.React)
const Remotes = require(ReplicatedStorage.Shared.Remotes)
const State = require(ReplicatedStorage.Shared.State)
const ScoreLabel = require(script.Parent.ScoreLabel)
const useAttribute = require(script.Parent.hooks.useAttribute)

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
