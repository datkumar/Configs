return {
	{
		"neovim/nvim-lspconfig",
		opts = {
			servers = {
				-- Java
				jdtls = {},

				-- Kotlin
				kotlin_language_server = {
					settings = {
						kotlin = {
							compiler = {
								jvm = { target = "21" },
							},
							externalSources = {
								useKotlinBinaries = true,
							},
						},
					},

					root_dir = function(fname)
						local util = require("lspconfig.util")

						local root = util.root_pattern(
							"settings.gradle",
							"build.gradle",
							"settings.gradle.kts",
							"build.gradle.kts",
							"pom.xml",
							".git"
						)(fname)

						return root or util.path.dirname(fname)
					end,
				},
			},
		},
	},
}
