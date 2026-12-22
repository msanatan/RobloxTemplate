const fs = require("@std/fs")
const run = require("./run")

-- Rojo maps Packages/ and DevPackages/ into the place, so they have to exist before building.
return function()
	if fs.exists("Packages") and fs.exists("DevPackages") then
		return
	end
	run({ "wally", "install" })
	-- Wally's link modules only forward values, so this re-exports each package's types too
	-- (e.g. ReactRoblox.RootType).
	run({ "rojo", "sourcemap", "default.project.json", "--output", "sourcemap.json" })
	run({ "wally-package-types", "--sourcemap", "sourcemap.json", "Packages", "DevPackages" })
end
