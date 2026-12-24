--[[
	react-luau's createElement and render() types reject function components under the new type solver,
	so the casts are contained here.
]]

const React = require("@game/ReplicatedStorage/Packages/React")
const ReactRoblox = require("@game/ReplicatedStorage/Packages/ReactRoblox")

const createElement = (React.createElement :: unknown) :: (component: unknown, props: unknown) -> React.Node

export type Rendered<P> = {
	container: Folder,
	rerender: (props: P) -> (),
	unmount: () -> (),
}

return function<P>(component: (P) -> unknown, props: P): Rendered<P>
	const container = Instance.new("Folder")
	const root = ReactRoblox.createRoot(container)

	const function rerender(nextProps: P)
		ReactRoblox.act(function()
			root:render(createElement(component, nextProps))
		end)
	end

	rerender(props)

	return {
		container = container,
		rerender = rerender,
		unmount = function()
			ReactRoblox.act(function()
				root:unmount()
			end)
			container:Destroy()
		end,
	}
end
