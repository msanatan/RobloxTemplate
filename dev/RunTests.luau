-- Runs the Jest suite. Called from Studio (command bar or the Studio MCP) and from dev/cloud-tests.luau
-- in Open Cloud. In Studio, Jest needs the FFlagEnableLoadModule flag so each test file gets fresh module
-- state.
const ServerStorage = game:GetService("ServerStorage")

const Jest = require(ServerStorage.DevPackages.Jest)

return function(): boolean
	const root = ServerStorage.Tests
	const status, result = Jest.runCLI(root, { verbose = true, ci = true }, { root }):awaitStatus()
	if status == "Rejected" then
		warn(result)
		return false
	end
	return result.results.success
end
