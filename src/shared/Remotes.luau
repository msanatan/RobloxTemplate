-- Every RemoteEvent, with its payload declared once so the firing side and the handling side are
-- checked against the same types. Lasting state belongs in State instead, where late joiners can read it.
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const RunService = game:GetService("RunService")

export type ToClient<T...> = {
	fire: (player: Player, T...) -> (),
	fireAll: (T...) -> (),
	-- Client only.
	event: () -> RBXScriptSignal<T...>,
}

export type ToServer<T...> = {
	-- Client only.
	fire: (T...) -> (),
	-- Server only. Payloads that fail validation are dropped.
	connect: (handler: (player: Player, T...) -> ()) -> RBXScriptConnection,
}

const NAMES = { "Announce", "RequestPoint" }

const function folder(): Folder
	if RunService:IsServer() then
		const existing = ReplicatedStorage:FindFirstChild("Remotes")
		if existing then
			return existing :: Folder
		end
		const created = Instance.new("Folder")
		created.Name = "Remotes"
		for _, name in NAMES do
			const remote = Instance.new("RemoteEvent")
			remote.Name = name
			remote.Parent = created
		end
		created.Parent = ReplicatedStorage
		return created
	end
	return ReplicatedStorage:WaitForChild("Remotes") :: Folder
end

const function remote(name: string): RemoteEvent
	return folder():WaitForChild(name) :: RemoteEvent
end

const function toClient<T...>(name: string): ToClient<T...>
	assert(table.find(NAMES, name), "Remote missing from NAMES")
	return {
		fire = function(player, ...)
			remote(name):FireClient(player, ...)
		end,
		fireAll = function(...)
			remote(name):FireAllClients(...)
		end,
		event = function()
			return (remote(name).OnClientEvent :: unknown) :: RBXScriptSignal<T...>
		end,
	}
end

-- Clients can send anything, so `validate` checks the raw arguments before the handler sees them.
const function toServer<T...>(name: string, validate: (...unknown) -> boolean): ToServer<T...>
	assert(table.find(NAMES, name), "Remote missing from NAMES")
	return {
		fire = function(...)
			remote(name):FireServer(...)
		end,
		connect = function(handler)
			return remote(name).OnServerEvent:Connect(function(player: Player, ...: unknown)
				if validate(...) then
					const typed = (handler :: unknown) :: (Player, ...unknown) -> ()
					typed(player, ...)
				end
			end)
		end,
	}
end

const Remotes = {
	Announce = toClient("Announce") :: ToClient<string>,
	RequestPoint = toServer("RequestPoint", function(amount)
		return typeof(amount) == "number" and amount >= 1 and amount <= 10 and amount // 1 == amount
	end) :: ToServer<number>,
}

return Remotes
