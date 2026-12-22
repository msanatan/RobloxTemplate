const Players = game:GetService("Players")
const ReplicatedStorage = game:GetService("ReplicatedStorage")

const React = require(ReplicatedStorage.Packages.React)
const ReactRoblox = require(ReplicatedStorage.Packages.ReactRoblox)
const Remotes = require(ReplicatedStorage.Shared.Remotes)
const App = require(script.ui.App)

const playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

const root = ReactRoblox.createRoot(Instance.new("Folder"))
root:render(ReactRoblox.createPortal(React.createElement(App), playerGui))

Remotes.Announce.event():Connect(function(message)
	print(message)
end)
