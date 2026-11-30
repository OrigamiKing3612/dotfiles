return {
	"L3MON4D3/LuaSnip",
	version = "v2.*",
	event = "InsertEnter",
	dependencies = {
		-- "saadparwaiz1/cmp_luasnip",
		"rafamadriz/friendly-snippets",
	},
	build = "make install_jsregexp",
	--- @module 'luasnip'
	--- @class luasnip.config
	opts = {
		history = true,
		-- updateevents = "TextChanged,TextChangedI",
	},
	config = function(_, opts)
		require("luasnip").config.set_config(opts)

		-- vscode format
		require("luasnip.loaders.from_vscode").lazy_load()
		require("luasnip.loaders.from_vscode").lazy_load({ paths = vim.g.vscode_snippets_path or "" })

		-- snipmate format
		require("luasnip.loaders.from_snipmate").lazy_load()
		require("luasnip.loaders.from_snipmate").lazy_load({ paths = vim.g.snipmate_snippets_path or "" })

		-- lua format
		require("luasnip.loaders.from_lua").lazy_load()
		require("luasnip.loaders.from_lua").lazy_load({ paths = vim.g.lua_snippets_path or "" })

		vim.api.nvim_create_autocmd("InsertLeave", {
			group = vim.api.nvim_create_augroup("origami.snippets", { clear = true }),
			callback = function()
				if
					require("luasnip").session.current_nodes[vim.api.nvim_get_current_buf()]
					and not require("luasnip").session.jump_active
				then
					require("luasnip").unlink_current()
				end
			end,
		})
	end,
}
