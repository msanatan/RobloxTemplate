const Players = game:GetService("Players")

const React = require("@game/ReplicatedStorage/Packages/React")
const ReactRoblox = require("@game/ReplicatedStorage/Packages/ReactRoblox")
const Remotes = require("@game/ReplicatedStorage/Shared/Remotes")
const App = require("@self/ui/App")

const playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

const root = ReactRoblox.createRoot(Instance.new("Folder"))
root:render(ReactRoblox.createPortal(React.createElement(App), playerGui))

Remotes.Announce.event():Connect(function(message)
	print(message)
end)
