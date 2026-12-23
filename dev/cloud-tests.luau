const ServerStorage = game:GetService("ServerStorage")

const runTests = require(ServerStorage:WaitForChild("RunTests"))

if not runTests() then
	error("Tests failed")
end
