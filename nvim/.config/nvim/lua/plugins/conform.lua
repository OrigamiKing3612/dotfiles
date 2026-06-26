return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			rust = { "rustfmt", lsp_format = "fallback" },
			swift = { "swiftformat" },
			bash = { "shfmt" },
			yaml = { "yamlfmt" },
			go = { "goimports", "gopls" },
			scss = { "cssls" },
			css = { "cssls" },
			templ = {
				"templ",
				"injected",
			},

			javascript = { "oxfmt" },
			javascriptreact = { "oxfmt" },
			typescript = { "oxfmt" },
			typescriptreact = { "oxfmt" },
			json = { "oxfmt" },
			vue = { "oxfmt" },
		},
		formatters = {
			lsp = {
				inherit = true,
			},
		},
	},
	init = function()
		vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
	end,
}
