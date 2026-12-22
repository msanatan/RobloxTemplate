const ReplicatedStorage = game:GetService("ReplicatedStorage")
const ServerStorage = game:GetService("ServerStorage")

const JestGlobals = require(ServerStorage.DevPackages.JestGlobals)
const State = require(ReplicatedStorage.Shared.State)

const describe = JestGlobals.describe
const expect = JestGlobals.expect
const it = JestGlobals.it

describe("State.Player.Score", function()
	it("reads the default before it is set", function()
		const carrier = Instance.new("Folder")
		expect(State.Player.Score.get(carrier)).toBe(0)
	end)

	it("reads back what was set", function()
		const carrier = Instance.new("Folder")
		State.Player.Score.set(carrier, 7)
		expect(State.Player.Score.get(carrier)).toBe(7)
		expect(carrier:GetAttribute("Score")).toBe(7)
	end)
end)
