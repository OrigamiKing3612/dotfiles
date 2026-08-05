require("set")
require("lazy_init")
require("remap")

local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

local OrigamiGroup = augroup("Origami", {})
local YankGroup = augroup("HighlightYank", {})

autocmd("TextYankPost", {
	group = YankGroup,
	pattern = "*",
	callback = function()
		vim.highlight.on_yank({
			timeout = 40,
		})
	end,
})

autocmd({ "BufWritePre" }, {
	group = OrigamiGroup,
	pattern = "*",
	command = [[%s/\s\+$//e]],
})

autocmd("BufWritePre", {
	group = OrigamiGroup,
	pattern = "*",
	callback = function(args)
		require("conform").format({
			lsp_fallback = true,
			bufnr = args.buf,
		})
	end,
})

autocmd({ "BufRead", "FileType" }, {
	group = OrigamiGroup,
	desc = "Enable Treesitter",
	callback = function(event)
		local bufnr = event.buf
		local filetype = vim.api.nvim_get_option_value("filetype", { buf = bufnr })

		if filetype == "" then
			return
		end

		-- Get parser name based on filetype
		local parser_name = vim.treesitter.language.get_lang(filetype)
		if not parser_name then
			vim.notify(vim.inspect("No treesitter parser found for filetype: " .. filetype), vim.log.levels.WARN)
			return
		end

		-- Try to get existing parser
		local parser_configs = require("nvim-treesitter.parsers")
		if not parser_configs[parser_name] then
			return -- Parser not available, skip silently
		end

		vim.treesitter.start(bufnr, parser_name)
		vim.bo[bufnr].syntax = "ON"

		-- vim.wo.foldlevel = 99
		-- vim.wo.foldmethod = "expr"
		-- vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
		-- vim.wo.foldtext = "v:lua.vim.treesitter.foldtext()"

		vim.bo[bufnr].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	end,
})

autocmd("ColorScheme", {
	group = OrigamiGroup,
	pattern = "*",
	callback = function()
		vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "NeoTreeStatusLine", { bg = "NONE", fg = "NONE" })
		vim.api.nvim_set_hl(0, "NeoTreeStatusLineNC", { bg = "NONE", fg = "NONE" })
	end,
})

vim.cmd("colorscheme catppuccin-nvim")

-- require("vim._core.ui2").enable({
-- 	enable = true, -- Whether to enable or disable the UI.
-- 	msg = { -- Options related to the message module.
-- 		---@type string|table<string, 'cmd'|'msg'|'pager'> Default message target
-- 		---or table mapping |ui-messages| kinds, triggers and IDs to a target.
-- 		---Table keys are are matched as a Lua pattern to the message ID. 'default'
-- 		---mapping applies to any omitted kind: { default = 'cmd', progress = 'msg' }.
-- 		targets = "cmd",
-- 		cmd = { -- Options related to messages in the cmdline window.
-- 			-- Maximum height (rows if >=1, or % of 'lines' if <1) of messages expanded
-- 			-- beyond 'cmdheight'; 0.999 for full height.
-- 			height = 0.5,
-- 		},
-- 		dialog = { -- Options related to dialog window.
-- 			height = 0.5, -- Maximum height.
-- 		},
-- 		msg = { -- Options related to msg window.
-- 			height = 0.5, -- Maximum height.
-- 			timeout = 4000, -- Time a message is visible in the message window.
-- 		},
-- 		pager = { -- Options related to message window.
-- 			height = 0.999, -- Maximum height.
-- 		},
-- 	},
-- })
