return {
	"laytan/cloak.nvim",
	ft = "env,wrangler.toml,dev.vars",
	keys = {
		{
			"<leader>ct",
			function()
				vim.cmd("CloakPreviewLine")
			end,
			desc = "Toggle Cloak",
		},
	},
	opts = {
		enabled = true,
		cloak_character = "*",
		highlight_group = "Comment",
		patterns = {
			{
				file_pattern = {
					".env*",
					"wrangler.toml",
					".dev.vars",
				},
				cloak_pattern = "=.+",
			},
		},
	},
}
