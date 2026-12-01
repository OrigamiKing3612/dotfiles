require("set")
require("lazy_init")
require("remap")

local autocmd = vim.api.nvim_create_autocmd

local OrigamiGroup = vim.api.nvim_create_augroup("Origami", {})

autocmd("TextYankPost", {
	group = vim.api.nvim_create_augroup("highlight_yank", { clear = true }),
	pattern = "*",
	callback = function()
		vim.highlight.on_yank({
			timeout = 40,
		})
	end,
})

-- :FormatToggle turns format-on-save off/on for the current buffer,
-- :FormatToggle! does it globally. Also skips trailing-whitespace stripping.
local function autoformat_enabled(buf)
	return not (vim.g.disable_autoformat or vim.b[buf].disable_autoformat)
end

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

autocmd({ "BufWritePre" }, {
	group = OrigamiGroup,
	pattern = "*",
	callback = function(args)
		if autoformat_enabled(args.buf) then
			vim.cmd([[keeppatterns %s/\s\+$//e]])
		end
	end,
})

autocmd("BufWritePre", {
	group = OrigamiGroup,
	pattern = "*",
	callback = function(args)
		if not autoformat_enabled(args.buf) then
			return
		end
		-- Projects with an ESLint config get `eslint --fix` through the ESLint LSP
		-- (it only attaches when an eslint.config.* is found) instead of conform.
		local eslint = vim.lsp.get_clients({ bufnr = args.buf, name = "eslint" })[1]
		if eslint then
			eslint:request_sync("workspace/executeCommand", {
				command = "eslint.applyAllFixes",
				arguments = {
					{
						uri = vim.uri_from_bufnr(args.buf),
						version = vim.lsp.util.buf_versions[args.buf],
					},
				},
			}, 5000, args.buf)
			return
		end
		require("conform").format({
			lsp_format = "fallback",
			bufnr = args.buf,
		})
	end,
})

local function treesitter_try_attach(buf, language)
	if not vim.api.nvim_buf_is_valid(buf) or not vim.treesitter.language.add(language) then
		return
	end

	vim.treesitter.start(buf, language)

	-- Enable treesitter based folds
	-- For more info on folds see `:help folds`
	-- vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
	-- vim.wo.foldmethod = 'expr'

	-- Only check that an indents query exists; parsing it here would cost ~7ms
	-- per language (TS/JS) for nothing. It gets parsed on first indent instead.
	local has_indent_query = #vim.treesitter.query.get_files(language, "indents") > 0

	if has_indent_query then
		vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	end
end

local available_parsers = require("nvim-treesitter").get_available()
vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		local buf, filetype = args.buf, args.match

		local language = vim.treesitter.language.get_lang(filetype)
		if not language then
			return
		end

		local installed_parsers = require("nvim-treesitter").get_installed("parsers")

		if vim.tbl_contains(installed_parsers, language) then
			if vim.v.vim_did_enter == 0 then
				-- Files opened at startup: draw the screen first, then attach.
				-- Building the highlight queries takes ~80ms for TS/JS and would
				-- otherwise delay the first screen.
				vim.schedule(function()
					treesitter_try_attach(buf, language)
				end)
			else
				treesitter_try_attach(buf, language)
			end
		elseif vim.tbl_contains(available_parsers, language) then
			require("nvim-treesitter").install(language):await(function()
				treesitter_try_attach(buf, language)
			end)
		else
			treesitter_try_attach(buf, language)
		end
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

-- for my ansible files. I keep them in ~/infrastructure, so I want them to be recognized as ansible files.
vim.filetype.add({
	pattern = {
		[".*/infrastructure/.*%.ya?ml"] = "yaml.ansible",
	},
})
