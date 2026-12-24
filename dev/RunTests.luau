const ServerStorage = game:GetService("ServerStorage")

const Jest = require("@game/ServerStorage/DevPackages/Jest")

return function(): boolean
	const root = ServerStorage.Tests
	const status, result = Jest.runCLI(root, { verbose = true, ci = true }, { root }):awaitStatus()
	if status == "Rejected" then
		warn(result)
		return false
	end
	return result.results.success
end
