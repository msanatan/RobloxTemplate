-- Replicated state, defined once for server and client. Each value lives as an attribute so late joiners
-- can read it straight away. Read and write through these definitions rather than attribute names, so a
-- typo or type mismatch is a type error.
export type Attribute<T> = {
	name: string,
	get: (instance: Instance) -> T,
	set: (instance: Instance, value: T) -> (),
}

-- The default fixes the type, so cast it when the attribute allows more values than the default
-- implies, e.g. `attribute("Phase", "Waiting" :: Phase)`.
const function attribute<T>(name: string, default: T): Attribute<T>
	return {
		name = name,
		get = function(instance)
			const value = instance:GetAttribute(name)
			return if value == nil then default else (value :: unknown) :: T
		end,
		set = function(instance, value)
			instance:SetAttribute(name, value)
		end,
	}
end

const State = {}

-- Carried by each Player.
State.Player = {
	Score = attribute("Score", 0),
}

return State
