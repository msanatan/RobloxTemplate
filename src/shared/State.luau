export type Attribute<T> = {
	name: string,
	get: (instance: Instance) -> T,
	set: (instance: Instance, value: T) -> (),
}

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

State.Player = {
	Score = attribute("Score", 0),
}

return State
