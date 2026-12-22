-- Checks, tests, then builds and publishes the place: `lute run publish --target dev|prod`.
const process = require("@std/process")
const env = require("./utils/env")
const fail = require("./utils/fail")
const run = require("./utils/run")

const TARGETS = {
	dev = "ROBLOX_DEV_PLACE_ID",
	prod = "ROBLOX_PROD_PLACE_ID",
}

const args = process.args
const targetIndex = table.find(args, "--target")
const target = if targetIndex then args[targetIndex + 1] else nil
const placeVariable = if target then TARGETS[target] else nil
if placeVariable == nil then
	return fail("Usage: lute run publish --target dev|prod")
end

const apiKey = env.required("ROBLOX_API_KEY")
const placeId = env.required(placeVariable)

run({ "lute", "run", "check" })
run({ "lute", "run", "test" })

print(`Publishing to {target} (place {placeId})`)
run({
	"rojo",
	"upload",
	"default.project.json",
	"--asset-id",
	placeId,
	"--api-key",
	apiKey,
}, { secrets = { apiKey } })
