vim.pack.add({
	{ src = "https://github.com/laytan/cloak.nvim" },
})

vim.keymap.set("n", "<leader>ct", "<cmd>CloakPreviewLine<CR>", { desc = "Toggle Cloak" })

require("cloak").setup({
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
})
