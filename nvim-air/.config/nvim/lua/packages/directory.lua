vim.keymap.set({ "n", "v", "x" }, "<C-n>", function()
	for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
		if vim.w[win].directory_browser then
			vim.api.nvim_win_close(win, false)
			return
		end
	end
	vim.cmd("topleft 15vsplit")
	vim.w.directory_browser = true
	vim.cmd.edit(vim.fn.getcwd())
end, { silent = true, desc = "Open directory browser" })
