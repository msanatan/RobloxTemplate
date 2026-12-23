-- Checks, tests, then builds and publishes the place:
-- `lute run publish --target dev|prod [--restart [--bleed-off <minutes>]]`.
const net = require("@std/net")
const process = require("@std/process")
const env = require("./utils/env")
const fail = require("./utils/fail")
const run = require("./utils/run")

const USAGE = "Usage: lute run publish --target dev|prod [--restart [--bleed-off <minutes 1-60>]]"

const TARGETS = {
	dev = { place = "ROBLOX_DEV_PLACE_ID", universe = "ROBLOX_DEV_UNIVERSE_ID" },
	prod = { place = "ROBLOX_PROD_PLACE_ID", universe = "ROBLOX_PROD_UNIVERSE_ID" },
}

const args = process.args

const function option(name: string): string?
	const index = table.find(args, name)
	return if index then args[index + 1] else nil
end

const target = option("--target")
const variables = if target then TARGETS[target] else nil
if variables == nil then
	return fail(USAGE)
end

const restart = table.find(args, "--restart") ~= nil
const bleedOffArg = option("--bleed-off")
const bleedOff = if bleedOffArg then tonumber(bleedOffArg) else nil
if bleedOffArg and (not restart or bleedOff == nil or bleedOff < 1 or bleedOff > 60 or bleedOff // 1 ~= bleedOff) then
	return fail(USAGE)
end

const apiKey = env.required("ROBLOX_API_KEY")
const placeId = env.required(variables.place)
-- Read before publishing so a missing variable doesn't stop the script after the upload.
const universeId = if restart then env.required(variables.universe) else nil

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

if universeId then
	-- Running servers keep the version they started with, so restart the outdated ones. closeAllVersions
	-- stays false so servers that already run the new version are left alone.
	const body = if bleedOff
		then `\{"placeIds":[{placeId}],"bleedOffServers":true,"bleedOffDurationMinutes":{bleedOff}}`
		else `\{"placeIds":[{placeId}]}`
	print(if bleedOff then `Restarting outdated servers after {bleedOff} min` else "Restarting outdated servers now")
	const response = net.request(`https://apis.roblox.com/cloud/v2/universes/{universeId}:restartServers`, {
		method = "POST",
		headers = { ["x-api-key"] = apiKey, ["content-type"] = "application/json" },
		body = body,
	})
	if not response.ok then
		fail(`Published, but restarting servers failed ({response.status}): {response.body}`)
	end
end
