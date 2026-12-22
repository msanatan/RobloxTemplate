const ReplicatedStorage = game:GetService("ReplicatedStorage")

const React = require(ReplicatedStorage.Packages.React)

-- The connection follows the signal, while the callback always sees the latest props and state.
const function useSignal<T...>(signal: RBXScriptSignal<T...>, callback: (T...) -> ())
	const latest = React.useRef(callback)
	latest.current = callback
	React.useEffect(function()
		const connection = signal:Connect(function(...: T...)
			latest.current(...)
		end)
		return function()
			connection:Disconnect()
		end
	end, { signal })
end

return useSignal
