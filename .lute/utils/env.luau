const fs = require("@std/fs")
const process = require("@std/process")
const fail = require("./fail")

-- The process environment, with values from a local .env file filling any gaps. Variables already set
-- (e.g. CI secrets) win over the file.
const function load(): { [string]: string }
	const env = table.clone(process.env)
	if fs.exists(".env") then
		for line in string.gmatch(fs.readFileToString(".env"), "[^\r\n]+") do
			const key, value = string.match(line, "^%s*([%w_]+)%s*=%s*(.-)%s*$")
			if key and value and value ~= "" and env[key] == nil then
				env[key] = value
			end
		end
	end
	return env
end

const env = load()

const function required(name: string): string
	const value = env[name]
	if value == nil or value == "" then
		fail(`{name} is not set. Add it to .env (see .env.example) or the environment.`)
	end
	return value
end

return {
	all = env,
	required = required,
}
