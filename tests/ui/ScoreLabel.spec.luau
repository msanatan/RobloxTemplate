const ServerStorage = game:GetService("ServerStorage")
const StarterPlayer = game:GetService("StarterPlayer")

const JestGlobals = require(ServerStorage.DevPackages.JestGlobals)
const ScoreLabel = require(StarterPlayer.StarterPlayerScripts.Client.ui.ScoreLabel)
const render = require(script.Parent.Parent.helpers.render)

const beforeEach = JestGlobals.beforeEach
const afterEach = JestGlobals.afterEach
const describe = JestGlobals.describe
const expect = JestGlobals.expect
const it = JestGlobals.it

describe("ScoreLabel", function()
	local rendered: render.Rendered<ScoreLabel.Props>

	const function onActivated() end

	beforeEach(function()
		rendered = render(ScoreLabel, { score = 5, onActivated = onActivated })
	end)

	afterEach(function()
		rendered.unmount()
	end)

	const function text(): string
		const button = rendered.container:FindFirstChildWhichIsA("TextButton", true)
		assert(button, "Expected ScoreLabel to render a TextButton")
		return button.Text
	end

	it("shows the score it is given", function()
		expect(text()).toBe("Score: 5")
	end)

	it("updates when the score changes", function()
		expect(text()).toBe("Score: 5")
		rendered.rerender({ score = 2, onActivated = onActivated })
		expect(text()).toBe("Score: 2")
	end)
end)
