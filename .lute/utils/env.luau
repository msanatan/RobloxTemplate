const fs = require("@std/fs")
const process = require("@std/process")
const fail = require("./fail")

export type Env = {
	required: (name: string) -> string,
}

return function(options: { dev: boolean }): Env
	const path = if options.dev then ".env.dev" else ".env"
	const env = table.clone(process.env)

	if options.dev then
		if not fs.exists(path) then
			fail(`{path} doesn't exist. Copy .env.example to {path} and fill it in with your dev experience.`)
		end
		-- Otherwise a gap in .env.dev could be filled by a production value and publish to the real game.
		for key in process.env do
			if string.match(key, "^ROBLOX_") then
				env[key] = nil
			end
		end
	end

	if fs.exists(path) then
		for line in string.gmatch(fs.readFileToString(path), "[^\r\n]+") do
			const key, value = string.match(line, "^%s*([%w_]+)%s*=%s*(.-)%s*$")
			if key and value and value ~= "" and env[key] == nil then
				env[key] = value
			end
		end
	end

	return {
		required = function(name)
			const value = env[name]
			if value == nil or value == "" then
				fail(`{name} is not set. Add it to {path} (see .env.example).`)
			end
			return value
		end,
	}
end
