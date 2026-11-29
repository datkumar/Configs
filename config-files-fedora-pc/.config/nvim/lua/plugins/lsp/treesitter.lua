return {
	{
		"nvim-treesitter/nvim-treesitter",
		opts = {
			highlight = { enable = true },
			indent = { enable = true },
			ensure_installed = {
				"lua", "luadoc", "luap",
				"vim", "vimdoc",
				"markdown", "markdown_inline", "latex",
				"bash", "c", "cpp",
				"printf", "diff", "query", "regex", "comment",
				"html", "css", "scss", "astro",
				"javascript", "typescript", "jsx", "tsx",
				"json", "jsonc", "yaml", "toml", "xml",
				"vue", "svelte",
				"prisma", "sql",
				"python",
				"kotlin", "java",
				"go", "gomod", "gosum", "gowork", "gotmpl",
				"rust",
			},
		},
	},
}
