const ReplicatedStorage = game:GetService("ReplicatedStorage")

const React = require(ReplicatedStorage.Packages.React)

export type Props = {
	score: number,
	onActivated: () -> (),
}

const function ScoreLabel(props: Props)
	return React.createElement("TextButton", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 16),
		Size = UDim2.fromOffset(200, 48),
		Text = `Score: {props.score}`,
		TextScaled = true,
		[React.Event.Activated] = props.onActivated,
	})
end

return ScoreLabel
