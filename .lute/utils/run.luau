const process = require("@std/process")
const fail = require("./fail")

export type Options = {
	env: { [string]: string }?,
	-- Values to mask in the echoed command, such as an API key passed as a flag.
	secrets: { string }?,
}

const function display(cmd: { string }, secrets: { string }): string
	local shown = table.concat(cmd, " ")
	for _, secret in secrets do
		if secret ~= "" then
			local start, finish = string.find(shown, secret, 1, true)
			while start and finish do
				shown = string.sub(shown, 1, start - 1) .. "***" .. string.sub(shown, finish + 1)
				start, finish = string.find(shown, secret, start + 3, true)
			end
		end
	end
	return shown
end

-- Runs a command with its output streamed to the terminal, erroring if it fails.
return function(cmd: { string }, options: Options?)
	const env = options and options.env
	const secrets = options and options.secrets or {}
	print(`> {display(cmd, secrets)}`)
	const result = process.run(cmd, { stdio = "inherit", env = env })
	if not result.ok then
		fail(`{cmd[1]} failed with exit code {result.exitcode}`)
	end
end
