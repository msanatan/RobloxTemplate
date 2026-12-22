const process = require("@std/process")

-- Stops the script with a message and a failing exit code, without a stack trace.
return function(message: string): never
	print(message)
	return process.exit(1)
end
