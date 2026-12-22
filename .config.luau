return {
	luau = {
		aliases = {
			Packages = "./Packages",
			Shared = "./src/shared",
			Client = "./src/client",
			Server = "./src/server",
			DevPackages = "./DevPackages",
			Tests = "./tests",
		},
		languagemode = "strict",
	},
	lute = {
		lint = {
			ignores = { "Packages/**", "DevPackages/**" },
			ruleconfigs = {
				no_any = { off = false },
				prefer_const = { off = false },
			},
		},
	},
}
