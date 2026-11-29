return {
	-- Go DAP adapter
	{
		"leoluz/nvim-dap-go",
		ft = "go",
		dependencies = "mfussenegger/nvim-dap",
		config = function()
			require("dap-go").setup()
		end,
	},

	-- Go development tools
	{
		"ray-x/go.nvim",
		dependencies = {
			"ray-x/guihua.lua",
			"neovim/nvim-lspconfig",
			"nvim-treesitter/nvim-treesitter",
		},
		config = function()
			require("go").setup({
				goimport = "gopls",
				gofmt = "gofumpt",

				lsp_cfg = true,
				lsp_gofumpt = true,
				lsp_on_attach = true,

				tag_transform = "camelcase",
				dap_debug = true,
				luasnip = true,
			})
		end,
		event = { "CmdlineEnter" },
		ft = { "go", "gomod" },
		build = ':lua require("go.install").update_all_sync()',
	},
}
