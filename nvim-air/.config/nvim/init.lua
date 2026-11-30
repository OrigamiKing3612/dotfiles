require("config")
require("packages")
require("keymaps")

local OrigamiGroup = vim.api.nvim_create_augroup("Origami", {})

-- :FormatToggle turns format-on-save off/on for the current buffer,
-- :FormatToggle! does it globally.
vim.api.nvim_create_user_command("FormatToggle", function(cmd)
	local scope, state
	if cmd.bang then
		vim.g.disable_autoformat = not vim.g.disable_autoformat
		scope, state = "globally", vim.g.disable_autoformat
	else
		vim.b.disable_autoformat = not vim.b.disable_autoformat
		scope, state = "for this buffer", vim.b.disable_autoformat
	end
	vim.notify(("Format on save %s %s"):format(state and "disabled" or "enabled", scope))
end, { bang = true, desc = "Toggle format on save (! for global)" })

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
