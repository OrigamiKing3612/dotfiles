require("set")
require("lazy_init")
require("remap")

local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

local OrigamiGroup = augroup("Origami", {})
local YankGroup = augroup("HighlightYank", {})

function R(name)
	require("plenary.reload").reload_module(name)
end

autocmd("TextYankPost", {
	group = YankGroup,
	pattern = "*",
	callback = function()
		vim.highlight.on_yank({
			higroup = "IncSearch",
			timeout = 40,
		})
	end,
})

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

local function autoformat_enabled(buf)
	return not (vim.g.disable_autoformat or vim.b[buf].disable_autoformat)
end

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
		require("conform").format({
			lsp_format = "fallback",
			bufnr = args.buf,
		})
	end,
})

local function treesitter_try_attach(buf, language)
	if not vim.treesitter.language.add(language) then
		return
	end

	vim.treesitter.start(buf, language)

	-- vim.wo.foldlevel = 99
	-- vim.wo.foldmethod = "expr"
	-- vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"

	if vim.treesitter.query.get(language, "indents") ~= nil then
		vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	end
end

local available_parsers = require("nvim-treesitter").get_available()
autocmd("FileType", {
	group = OrigamiGroup,
	desc = "Enable Treesitter (installs missing parsers)",
	callback = function(args)
		local buf = args.buf
		local language = vim.treesitter.language.get_lang(args.match)
		if not language then
			return
		end

		local installed_parsers = require("nvim-treesitter").get_installed("parsers")
		if vim.tbl_contains(installed_parsers, language) then
			treesitter_try_attach(buf, language)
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

vim.cmd("colorscheme catppuccin")
