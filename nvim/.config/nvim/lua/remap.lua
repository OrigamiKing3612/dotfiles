vim.keymap.set("", "<C-z>", "<nop>", { noremap = true, silent = true })

vim.keymap.set({ "n", "x" }, "j", "gj")
vim.keymap.set({ "n", "x" }, "k", "gk")

vim.keymap.set("n", "<leader>L", "<cmd>Lazy<CR>")

-- move lines up and down
vim.keymap.set("x", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("x", "K", ":m '<-2<CR>gv=gv")

-- remove the \n at the end of line
vim.keymap.set("n", "J", "mzJ`z")

-- move half page up and down
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

-- move when searching
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- in Visual Line mode, copy and paste a line
vim.keymap.set("x", "<leader>p", [["_dP]])
vim.keymap.set("x", "p", "P") -- visual P replaces without yanking

vim.keymap.set({ "n", "x" }, "<leader>y", '"+y')
vim.keymap.set("n", "<leader>Y", '"+Y')

vim.keymap.set("n", "<leader>p", "<nop>")

-- Renames the word that is under the cursor
vim.keymap.set("n", "<leader>s", ":%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>")
vim.keymap.set("n", "<leader>S", ":%s/\\<<C-r><C-w>\\>//gI<Left><Left><Left>")

-- spelling
vim.keymap.set("n", "z=", function()
	Snacks.picker.spelling({
		layout = "telescope",
	})
end)
vim.keymap.set("n", "zg", "zg") -- add word to dictionary
vim.keymap.set("n", "zw", "zw") -- remove word from dictionary
vim.keymap.set("n", "]s", "]s") -- move to next spelling errors
vim.keymap.set("n", "[s", "[s") -- move to previous spelling errors

-- silicon
vim.keymap.set("x", "<leader>sc", "<cmd>'<,'>Silicon<CR>")

vim.api.nvim_create_user_command("W", "w", {})
vim.api.nvim_create_user_command("Wq", "wq", {})
vim.api.nvim_create_user_command("Wa", "wa", {})

-- lsp
vim.keymap.set("n", "<leader><CR>", vim.diagnostic.open_float, { desc = "Show diagnostic message" })

vim.keymap.set("n", "H", "<cmd>bprev<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "L", "<cmd>bnext<CR>", { desc = "Next buffer" })

vim.keymap.set("n", "<leader>w", "<cmd>:w<CR>")
vim.keymap.set("n", "<leader>qq", "<cmd>:q<CR>")
vim.keymap.set("n", "<leader>qaa", "<cmd>:qa<CR>")

vim.keymap.set("n", "<C-Q>", function()
	local mc_ns = vim.api.nvim_create_namespace("nvim.multicursor")
	vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end, { desc = "Clear all multicursors" })
