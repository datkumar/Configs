return {
	{
		"mason-org/mason.nvim",
		build = ":MasonUpdate",
		opts = {
			automatic_installation = true,
			ensure_installed = {
				-- JavaScript / TypeScript / Web-dev
				"typescript-language-server",
				"json-lsp",
				"yaml-language-server",
				"taplo",
				"prettier",
				"prettierd",
				"eslint-lsp",
				"eslint_d",
				"tailwindcss-language-server",
				"astro-language-server",
				"prisma-language-server",

				-- C / C++
				"clangd",
				"clang-format",
				"cpptools",
				"cmake-language-server",

				-- Kotlin
				"kotlin-language-server",
				"ktlint",

				-- Go
				"gopls",
				"goimports",
				"gofumpt",
				"gomodifytags",
				"impl",
				"delve",

				-- Dart / Flutter
				"dart-debug-adapter",

				-- Rust
				"rust-analyzer",
			},
		},
	},
}
