const fs = require("@std/fs")
const process = require("@std/process")
const fail = require("./utils/fail")
const offerStudioPlugin = require("./utils/studioPlugin")
const run = require("./utils/run")

const RENAMED_FILES = { "README.md", "default.project.json", "wally.toml", "wally.lock" }

const function gitStatus(): string
	const result = process.run({ "git", "status", "--porcelain" })
	if not result.ok then
		return fail(`Could not read the git status:\n{result.stderr}`)
	end
	return result.stdout
end

const uncommitted = gitStatus()
if uncommitted ~= "" then
	fail(
		`Setup commits and pushes the new project name, so it needs a clean working tree. Commit or stash these changes, then run it again:\n{uncommitted}`
	)
end

const rename = { "lute", "run", "rename" }
table.move(process.args, 2, #process.args, #rename + 1, rename)
run(rename, {
	failureHint = "The rename didn't finish. Fix the error above, undo any partial changes with `git restore .`, then run setup again.",
})

if not fs.exists(".env") then
	fs.writeStringToFile(".env", fs.readFileToString(".env.example"))
	print("Created .env. Fill it in before running the tests or publishing.")
end

offerStudioPlugin()

if gitStatus() ~= "" then
	const commit = { "git", "commit", "-m", "Set up project", "--" }
	table.move(RENAMED_FILES, 1, #RENAMED_FILES, #commit + 1, commit)
	run(commit, {
		failureHint = "The project is set up, but the new name isn't committed. Fix the error above, then commit and push it yourself.",
	})
	run({ "git", "push", "-u", "origin", "HEAD" }, {
		failureHint = "The project is set up and the new name is committed locally, but not pushed. Fix the error above, then run `git push -u origin HEAD`.",
	})
end

print("Setup finished")
