return {
	{
		"dart-lang/dart-vim-plugin",
		ft = "dart",
	},

	{
		"akinsho/flutter-tools.nvim",
		lazy = false,
		dependencies = {
			"nvim-lua/plenary.nvim",
			"stevearc/dressing.nvim",
		},
		config = function()
			require("flutter-tools").setup({
				flutter_path = "/home/kumar/FlutterSdk/flutter/bin/flutter",

				debugger = {
					enabled = true,
					run_via_dap = true,
				},

				widget_guides = {
					enabled = true,
				},

				dev_tools = {
					autostart = true,
					auto_open_browser = false,
				},

				lsp = {
					color = {
						enabled = true,
						background = false,
						virtual_text = true,
					},
					settings = {
						showTodos = true,
						completeFunctionCalls = true,
						enableSnippets = true,
					},
				},
			})
		end,
	},
}
