return {
	"windwp/nvim-ts-autotag",
	event = "VeryLazy",
	opts = {
		opts = {
			enable_close = true,
			enable_rename = true,
			enable_close_on_slash = true,
		},
		filetypes = {
			"html",
			"javascript",
			"typescript",
			"javascriptreact",
			"typescriptreact",
			"vue",
			"astro",
			"xml",
			"svg",
		},
	},
}
