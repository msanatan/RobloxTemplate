const fs = require("@std/fs")
const io = require("@std/io")
const process = require("@std/process")
const run = require("./run")

const PLUGIN = "RojoManagedPlugin.rbxm"

const function pluginPath(): string?
	const localAppData = process.env.LOCALAPPDATA
	if localAppData then
		return `{localAppData}/Roblox/Plugins/{PLUGIN}`
	end
	const home = process.env.HOME
	return if home then `{home}/Documents/Roblox/Plugins/{PLUGIN}` else nil
end

return function()
	const version = string.match(fs.readFileToString("rokit.toml"), 'rojo = "[^@]+@([^"]+)"')
	const path = pluginPath()
	const installed = path ~= nil and fs.exists(path)
	if version and path and installed and string.find(fs.readFileToString(path), version, 1, true) then
		print(`Rojo's Studio plugin {version} is already installed`)
		return
	end

	print(
		if installed
			then `Rojo's Studio plugin doesn't match this repo's Rojo ({version}).`
			else "Rojo's Studio plugin wasn't found."
	)
	print("Roblox Studio must be installed. If it's open, restart it afterwards.")
	-- Reading input errors when there's no terminal, such as when an agent runs the setup.
	const answered, answer =
		pcall(io.input, `Install the {version} plugin? It's shared by every project on this machine. [y/N] `)
	if answered and string.match(string.lower(answer), "^%s*y") then
		run({ "rojo", "plugin", "install" })
	else
		print("Skipped. Run `rojo plugin install` to install it later.")
	end
end
