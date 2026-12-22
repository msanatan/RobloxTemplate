const ReplicatedStorage = game:GetService("ReplicatedStorage")

const React = require(ReplicatedStorage.Packages.React)
const State = require(ReplicatedStorage.Shared.State)

-- The current value of a replicated attribute, typed by its State definition.
const function useAttribute<T>(instance: Instance, attribute: State.Attribute<T>): T
	const value, setValue = React.useState(attribute.get(instance))
	React.useEffect(function()
		setValue(attribute.get(instance))
		const connection = instance:GetAttributeChangedSignal(attribute.name):Connect(function()
			setValue(attribute.get(instance))
		end)
		return function()
			connection:Disconnect()
		end
	end, { instance, attribute } :: { unknown })
	return value
end

return useAttribute
