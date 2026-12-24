const React = require("@game/ReplicatedStorage/Packages/React")
const State = require("@game/ReplicatedStorage/Shared/State")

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
