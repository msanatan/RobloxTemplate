-- Entry point rocale-cli runs in Open Cloud (see .lute/test.luau). An error fails the task, which fails
-- the command.
const ServerStorage = game:GetService("ServerStorage")

const runTests = require(ServerStorage:WaitForChild("RunTests"))

if not runTests() then
	error("Tests failed")
end
