vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.o.number = true
vim.o.relativenumber = true
-- vim.o.autocomplete = true

vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

vim.o.smartindent = true

vim.o.wrap = false
vim.o.linebreak = true

vim.o.swapfile = false
vim.o.backup = false
vim.o.undodir = vim.fn.stdpath("data") .. "/undodir"
vim.o.undofile = true
vim.o.autoread = true
-- vim.o.cmdheight = 0
vim.o.laststatus = 3

vim.o.spellfile = vim.fn.stdpath("data") .. "/spell/en.utf-8.add"
vim.o.spelllang = "en_us"
vim.o.spell = false

vim.o.hlsearch = false
vim.o.incsearch = true

vim.o.scrolloff = 8
vim.o.signcolumn = "yes"
vim.opt.isfname:append("@-@")

vim.o.updatetime = 250
vim.o.timeoutlen = 250

vim.o.inccommand = "split"

vim.o.colorcolumn = ""
vim.o.termguicolors = true

vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.cursorline = false

vim.g.snipmate_snippets_path = vim.fn.stdpath("config") .. "/snippets/snipmate"
vim.g.vscode_snippets_path = vim.fn.stdpath("config") .. "/snippets/vscode"
vim.g.lua_snippets_path = vim.fn.stdpath("config") .. "/snippets/lua"

vim.o.pumborder = "rounded"
vim.o.winborder = "rounded"
vim.o.pumblend = 20
vim.o.winblend = 20
vim.o.synmaxcol = 500

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_nvim_dir_plugin = true

vim.o.modeline = false

vim.g.editorconfig = true

local osc52 = require("vim.ui.clipboard.osc52")
vim.g.clipboard = {
	name = "OSC 52",
	copy = {
		["+"] = osc52.copy("+"),
		["*"] = osc52.copy("*"),
	},
	paste = {
		["+"] = osc52.paste("+"),
		["*"] = osc52.paste("*"),
	},
}

vim.diagnostic.config({
	update_in_insert = false,
	virtual_text = true,
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = " ",
			[vim.diagnostic.severity.WARN] = " ",
			[vim.diagnostic.severity.INFO] = " ",
			[vim.diagnostic.severity.HINT] = "󰌵 ",
		},
		linehl = {
			[vim.diagnostic.severity.ERROR] = "Error",
			[vim.diagnostic.severity.WARN] = "Warn",
			[vim.diagnostic.severity.INFO] = "Info",
			[vim.diagnostic.severity.HINT] = "Hint",
		},
	},
})
