-- Runs before each test file. React reads these flags from its own ReactGlobals module when it loads, so
-- setting them on _G from the runner doesn't reach it. act(), which the UI tests rely on, needs the mock
-- scheduler.
const ReplicatedStorage = game:GetService("ReplicatedStorage")

const ReactGlobals = require(ReplicatedStorage.Packages.ReactGlobals)

ReactGlobals.__DEV__ = true
ReactGlobals.__ROACT_17_MOCK_SCHEDULER__ = true

return nil
