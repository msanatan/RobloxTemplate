-- Runs the Jest suite in Open Cloud: rocale-cli builds the place, uploads it to the test place without
-- publishing, and runs dev/cloud-tests.luau there.
const env = require("./utils/env")
const ensurePackages = require("./utils/packages")
const run = require("./utils/run")

env.required("ROBLOX_API_KEY")
const universeId = env.required("ROBLOX_TEST_UNIVERSE_ID")
const placeId = env.required("ROBLOX_TEST_PLACE_ID")

ensurePackages()

run({
	"rocale-cli",
	"run",
	"--universeId",
	universeId,
	"--placeId",
	placeId,
	"--load.project",
	"default.project.json",
	"--script",
	"dev/cloud-tests.luau",
	"--output",
	"build/test.rbxl",
}, { env = env.all })
