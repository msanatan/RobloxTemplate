const fs = require("@std/fs")
const net = require("@std/net")
const ensurePackages = require("./utils/packages")
const fail = require("./utils/fail")
const run = require("./utils/run")

--[[
	luau-lsp type checks these paths against the Rojo sourcemap. dev/cloud-tests.luau is left out because
	it isn't in default.project.json: rocale-cli runs it on its own after uploading the place. Without a place in the
	sourcemap, luau-lsp can't resolve its require of ServerStorage.RunTests and reports an error.
]]
const ANALYZED = { "src", "tests", "dev/RunTests.luau" }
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

if not fs.exists("build") then
	fs.createDirectory("build")
end
ensurePackages()

run({ "stylua", "--check", "src", "tests", "dev", ".lute" })
run({ "lute", "lint", "src", "tests", "dev", ".lute" })
run({ "lute", "check", ".lute" })

fetchDefinitions()
run({ "rojo", "sourcemap", "default.project.json", "--output", "sourcemap.json" })
const analyze = {
	"luau-lsp",
	"analyze",
	"--defs",
	DEFINITIONS,
	"--sourcemap",
	"sourcemap.json",
	"--ignore",
	"**/Packages/**",
	"--ignore",
	"**/DevPackages/**",
}
table.move(ANALYZED, 1, #ANALYZED, #analyze + 1, analyze)
run(analyze)

run({ "rojo", "build", "default.project.json", "--output", "build/place.rbxl" })
