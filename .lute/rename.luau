const fs = require("@std/fs")
const process = require("@std/process")
const fail = require("./utils/fail")
const installPackages = require("./utils/packages")

const function repository(): (string?, string?)
	const result = process.run({ "git", "remote", "get-url", "origin" })
	if not result.ok then
		return nil, nil
	end
	const url = string.gsub(string.gsub(result.stdout, "%s+$", ""), "%.git$", "")
	return string.match(url, "([^/:]+)/([^/]+)$")
end

const function slugify(text: string): string
	const words = string.gsub(text, "([%l%d])(%u)", "%1-%2")
	const dashed = string.gsub(string.lower(words), "[^%w]+", "-")
	return (string.gsub(string.gsub(dashed, "^%-+", ""), "%-+$", ""))
end

const function replaceFirst(path: string, pattern: string, replacement: string)
	const contents, count = string.gsub(fs.readFileToString(path), pattern, function()
		return replacement
	end, 1)
	if count == 0 then
		fail(`Could not find the project name in {path}`)
	end
	fs.writeStringToFile(path, contents)
end

const owner, repositoryName = repository()
const argument = table.concat(process.args, " ", 2)
const name = if argument ~= "" then argument else repositoryName
if name == nil then
	return fail("Usage: lute run rename <name>")
end

const slug = slugify(name)
if slug == "" then
	return fail("The name needs at least one letter or number from a-z and 0-9, which Wally requires")
end

const scope = if owner then slugify(owner) else string.match(fs.readFileToString("wally.toml"), 'name = "([^/]+)/')
const jsonName = string.gsub(name, '["\\]', "\\%0")

print(`Renaming the project to {name} ({scope}/{slug})`)
replaceFirst("README.md", "^# [^\r\n]*", `# {name}`)
replaceFirst("default.project.json", '"name": "[^\r\n]*",', `"name": "{jsonName}",`)
replaceFirst("wally.toml", 'name = "[^"]*"', `name = "{scope}/{slug}"`)

-- wally.lock records the project name too, and only an install updates it.
installPackages({ force = true })
