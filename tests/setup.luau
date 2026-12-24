--[[
	__DEV__ and __ROACT_17_MOCK_SCHEDULER__ are React's own settings, not Roblox FFlags. React reads them
	from the ReactGlobals package, so assigning globals like _G.__DEV__ has no effect. act() only works with
	the mock scheduler on, and __DEV__ turns on React's development checks and warnings.
]]

const ReactGlobals = require("@game/ReplicatedStorage/Packages/ReactGlobals")

ReactGlobals.__DEV__ = true
ReactGlobals.__ROACT_17_MOCK_SCHEDULER__ = true

return nil
