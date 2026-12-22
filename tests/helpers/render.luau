-- Renders a component into a detached Folder for UI tests. react-lua's createElement and render() types
-- don't accept plain function components under the new type solver, so the casts live here and tests get a
-- typed API that works under either solver.
const ReplicatedStorage = game:GetService("ReplicatedStorage")

const React = require(ReplicatedStorage.Packages.React)
const ReactRoblox = require(ReplicatedStorage.Packages.ReactRoblox)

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
