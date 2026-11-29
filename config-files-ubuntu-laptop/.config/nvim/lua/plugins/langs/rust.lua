return {
	-- Rust LSP and development support
	{
		"mrcjkb/rustaceanvim",
		version = "^4",
		ft = { "rust" },
		config = function()
			vim.g.rustaceanvim = {
				server = {
					settings = {
						["rust-analyzer"] = {
							checkOnSave = {
								command = "clippy",
							},
							imports = {
								granularity = {
									group = "module",
								},
								prefix = "self",
							},
							cargo = {
								buildScripts = {
									enable = true,
								},
							},
							procMacro = {
								enable = true,
							},
						},
					},
				},
			}
		end,
	},

	-- Crate management
	{
		"saecki/crates.nvim",
		tag = "stable",
		ft = { "rust", "toml" },
		config = function()
			require("crates").setup({
				completion = {
					cmp = { enabled = true },
				},
			})
		end,
	},
}
