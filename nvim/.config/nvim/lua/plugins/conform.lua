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
			go = { "goimports" },
			scss = { lsp_format = "prefer" },
			css = { lsp_format = "prefer" },
			templ = { "templ", "injected" },

			javascript = { "vite_plus", "oxfmt", stop_after_first = true },
			javascriptreact = { "vite_plus", "oxfmt", stop_after_first = true },
			typescript = { "vite_plus", "oxfmt", stop_after_first = true },
			typescriptreact = { "vite_plus", "oxfmt", stop_after_first = true },
			json = { "vite_plus", "oxfmt", stop_after_first = true },
			astro = { lsp_format = "prefer" },
			vue = { "vite_plus", "oxfmt", stop_after_first = true },
			["yaml.ansible"] = { "yamlfmt" },
		},

		formatters = {
			vite_plus = {
				command = "vp",
				args = { "fmt", "--stdin-filepath", "$FILENAME" },
				stdin = true,

				cwd = function(self, ctx)
					return require("conform.util").root_file({
						"vite.config.ts",
						"vite.config.js",
						"vite.config.mts",
					})(self, ctx)
				end,

				condition = function(ctx)
					return vim.fs.find({
						"vite.config.ts",
						"vite.config.js",
						"vite.config.mts",
					}, {
						path = ctx.filename,
						upward = true,
					})[1] ~= nil
				end,
			},
		},
	},

	init = function()
		vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
	end,
}
