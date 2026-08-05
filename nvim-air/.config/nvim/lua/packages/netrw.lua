vim.g.netrw_liststyle = 3
vim.g.netrw_banner = 0
vim.g.netrw_winsize = 15
vim.g.netrw_browse_split = 0
vim.g.netrw_altfile = 1

vim.keymap.set({"n", "v", "x"}, "<C-n>", ":Lexplore<CR>", { silent = true })
