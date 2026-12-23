const process = require("@std/process")

return function(message: string): never
	print(message)
	return process.exit(1)
end
