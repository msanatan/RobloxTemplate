const fs = require("@std/fs")
const net = require("@std/net")
const ensurePackages = require("./utils/packages")
const fail = require("./utils/fail")
const run = require("./utils/run")

const DEFINITIONS = "globalTypes.d.luau"

const function fetchDefinitions()
	const version = string.match(fs.readFileToString("rokit.toml"), 'luau%-lsp = "[^@]+@([^"]+)"')
	assert(version, "Could not find the luau-lsp version in rokit.toml")
	const stamp = `build/{DEFINITIONS}.version`
	if fs.exists(DEFINITIONS) and fs.exists(stamp) and fs.readFileToString(stamp) == version then
		return
	end
	const url = `https://raw.githubusercontent.com/JohnnyMorganz/luau-lsp/{version}/scripts/{DEFINITIONS}`
	print(`> fetch {url}`)
	const response = net.request(url)
	if not response.ok then
		fail(`Fetching Roblox type definitions failed with HTTP {response.status}`)
	end
	fs.writeStringToFile(DEFINITIONS, response.body)
	fs.writeStringToFile(stamp, version)
end

const function analyze(project: string, sourcemap: string, paths: { string })
	run({ "rojo", "sourcemap", project, "--output", sourcemap })
	const command = {
		"luau-lsp",
		"analyze",
		"--defs",
		DEFINITIONS,
		"--sourcemap",
		sourcemap,
		"--ignore",
		"**/Packages/**",
		"--ignore",
		"**/DevPackages/**",
	}
	table.move(paths, 1, #paths, #command + 1, command)
	run(command)
end

if not fs.exists("build") then
	fs.createDirectory("build")
end
ensurePackages()

run({ "stylua", "--check", "src", "tests", "dev", ".lute" })
run({ "lute", "lint", "src", "tests", "dev", ".lute" })
run({ "lute", "check", ".lute" })

fetchDefinitions()
analyze("default.project.json", "sourcemap.json", { "tests", "dev/RunTests.luau" })
-- Checking src against the release project catches game code that requires test-only modules.
analyze("release.project.json", "build/release-sourcemap.json", { "src" })

run({ "rojo", "build", "default.project.json", "--output", "build/place.rbxl" })
run({ "rojo", "build", "release.project.json", "--output", "build/release.rbxl" })
