const net = require("@std/net")
const process = require("@std/process")
const fail = require("./utils/fail")
const loadEnv = require("./utils/env")
const run = require("./utils/run")

const USAGE = "Usage: lute run publish [--dev] [--restart [--bleed-off <minutes 1-60>]]"

const args = process.args
local dev, restart = false, false
local bleedOff: number? = nil

-- Unknown arguments fail, since ignoring a mistyped --dev would publish to the real game.
local index = 2
while index <= #args do
	const arg = args[index]
	if arg == "--dev" then
		dev = true
	elseif arg == "--restart" then
		restart = true
	elseif arg == "--bleed-off" then
		index += 1
		const minutes = tonumber(args[index] or "")
		if minutes == nil or minutes < 1 or minutes > 60 or minutes // 1 ~= minutes then
			return fail(USAGE)
		end
		bleedOff = minutes
	else
		return fail(USAGE)
	end
	index += 1
end
if bleedOff and not restart then
	return fail(USAGE)
end

const env = loadEnv({ dev = dev })
const apiKey = env.required("ROBLOX_API_KEY")
const universeId = env.required("ROBLOX_UNIVERSE_ID")
const placeId = env.required("ROBLOX_PLACE_ID")

run({ "lute", "run", "check" })

print(`Publishing to {if dev then "dev" else "production"} (place {placeId})`)
run({
	"rojo",
	"upload",
	"release.project.json",
	"--asset-id",
	placeId,
	"--api-key",
	apiKey,
}, { secrets = { apiKey } })

if restart then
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
