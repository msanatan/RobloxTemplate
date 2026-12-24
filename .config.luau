return {
	luau = {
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
