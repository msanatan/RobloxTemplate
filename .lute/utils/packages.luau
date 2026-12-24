const fs = require("@std/fs")
const run = require("./run")

return function(options: { force: boolean }?)
	const force = options ~= nil and options.force
	if not force and fs.exists("Packages") and fs.exists("DevPackages") then
		return
	end
	run({ "wally", "install" })
	--[[
		Packages/ReactRoblox.lua and the other top-level files are Wally link modules that only
		`return require(...)` the real package. Exported types don't pass through a plain require, so
		types like ReactRoblox.RootType would be unknown. wally-package-types adds `export type` lines to
		each link module, using the sourcemap to find the package it points to.
	]]
	run({ "rojo", "sourcemap", "default.project.json", "--output", "sourcemap.json" })
	run({ "wally-package-types", "--sourcemap", "sourcemap.json", "Packages", "DevPackages" })
end
