const ReplicatedStorage = game:GetService("ReplicatedStorage")

const React = require(ReplicatedStorage.Packages.React)

-- The instance's current children, kept up to date as they come and go.
const function useChildren(instance: Instance): { Instance }
	const children, setChildren = React.useState(instance:GetChildren())
	React.useEffect(function()
		const function refresh()
			setChildren(instance:GetChildren())
		end
		refresh()
		const added = instance.ChildAdded:Connect(refresh)
		const removed = instance.ChildRemoved:Connect(refresh)
		return function()
			added:Disconnect()
			removed:Disconnect()
		end
	end, { instance })
	return children
end

return useChildren
