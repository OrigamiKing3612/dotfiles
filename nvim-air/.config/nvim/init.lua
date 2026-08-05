require("config")
require("packages")
require("keymaps")

vim.api.nvim_create_autocmd("TextYankPost", {
	group = vim.api.nvim_create_augroup("HighlightYank", {}),
	pattern = "*",
	callback = function()
		vim.highlight.on_yank({
			higroup = "IncSearch",
			timeout = 40,
		})
	end,
})

vim.api.nvim_create_autocmd("ColorScheme", {
	group = OrigamiGroup,
	pattern = "*",
	callback = function()
		vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "NeoTreeStatusLine", { bg = "NONE", fg = "NONE" })
		vim.api.nvim_set_hl(0, "NeoTreeStatusLineNC", { bg = "NONE", fg = "NONE" })
	end,
})

vim.cmd("colorscheme catppuccin-nvim")
