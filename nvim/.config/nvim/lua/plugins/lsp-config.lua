local vue_language_server_path = vim.fn.stdpath("data") .. "/mason/packages/vue-language-server"
local vue_typescript_plugin_path = vue_language_server_path .. "/node_modules/@vue/typescript-plugin"
local tsserver_filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" }
-- local tsserver_filetypes = { "typescriptreact", "vue" }
local vue_plugin = {
	name = "@vue/typescript-plugin",
	location = vue_typescript_plugin_path,
	languages = { "vue" },
	configNamespace = "typescript",
}
local astro_plugin = {
	name = "@astrojs/ts-plugin",
	location = vim.fn.stdpath("data") .. "/mason/packages/astro-language-server/node_modules/@astrojs/ts-plugin",
	enableForWorkspaceTypeScriptVersions = true,
}
local vtsls_config = {
	settings = {
		vtsls = {
			tsserver = {
				globalPlugins = {
					vue_plugin,
					astro_plugin,
				},
			},
		},
	},
	filetypes = tsserver_filetypes,
}

return {
	{
		"mason-org/mason.nvim",
		cmd = "Mason",
		opts = {
			PATH = "append",
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		},
	},
	{
		"mason-org/mason-lspconfig.nvim",
		-- Loaded right after the first screen; vim.lsp.enable() then attaches
		-- servers to the buffers that are already open.
		event = "VeryLazy",
		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
		},
		opts = {
			ensure_installed = {
				"lua_ls",
				"pyright",
				"yamlls",
				"dockerls",
				"docker_compose_language_service",
				"vtsls",
				"astro",
				"eslint",
			},
			-- Only enable servers listed in `servers` below (plus vtsls/vue_ls above),
			-- not every LSP that happens to be installed through Mason.
			automatic_enable = false,
		},
	},
	{
		"neovim/nvim-lspconfig",
		event = "VeryLazy",
		dependencies = {
			"saghen/blink.cmp",
			"mason-org/mason.nvim",
		},
		config = function()
			local servers = {
				lua_ls = {
					settings = {
						Lua = {
							workspace = {
								library = {
									vim.env.VIMRUNTIME,
									vim.fn.stdpath("data") .. "/lazy/snacks.nvim/lua",
								},
							},
						},
					},
				},

				gopls = {
					on_attach = function(client, bufnr)
						if client.name == "gopls" then
							local opts = { noremap = true, silent = true, buffer = bufnr, desc = "Run sqlc generate" }
							vim.keymap.set("n", "<leader>scg", "<cmd>!sqlc generate<CR>", opts)
						end
					end,
				},
				rust_analyzer = {},
				pyright = {},
				clangd = {},
				yamlls = {},
				dockerls = {},
				docker_compose_language_service = {},
				jdtls = {},
				jsonls = {},
				-- sourcekit = {
				-- 	capabilities = {
				-- 		workspace = {
				-- 			didChangeWatchedFiles = {
				-- 				dynamicRegistration = true,
				-- 			},
				-- 		},
				-- 	},
				-- },
				bashls = {},
				cssls = {},
				templ = {},
				astro = {},
				eslint = {},
				oxlint = {},
				html = {},
				css_variables = {},
				postgres_lsp = {},
				gh_actions_ls = {},
				-- ["ast-grep"] = {},
				-- ast_grep = {},
				ansiblels = {
					settings = {
						ansible = {
							ansible = {
								path = "ansible",
							},
							executionEnvironment = {
								enabled = false,
							},
							validation = {
								enabled = true,
								lint = {
									enabled = true,
									path = "ansible-lint",
								},
							},
						},
					},
				},
			}

			servers.vtsls = vtsls_config
			servers.vue_ls = {}

			for server, config in pairs(servers) do
				vim.lsp.config(server, config)
				vim.lsp.enable(server)
			end
			local group = vim.api.nvim_create_augroup("lsp-attach", { clear = true })
			vim.api.nvim_create_autocmd("LspAttach", {
				group = group,
				callback = function(event)
					local opts = { buffer = event.buf }
					vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
					vim.keymap.set("n", "gd", Snacks.picker.lsp_definitions, opts)
					vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
					vim.keymap.set("n", "<leader>vrr", Snacks.picker.lsp_references, opts)
					vim.keymap.set("n", "<leader>vrn", vim.lsp.buf.rename, opts)
					vim.keymap.set("n", "<leader><C-h>", vim.lsp.buf.signature_help, opts)
					vim.keymap.set("n", "<leader>fd", Snacks.picker.diagnostics, opts)

					local client = vim.lsp.get_client_by_id(event.data.client_id)
					if client and client:supports_method("textDocument/inlayHint", event.buf) then
						vim.keymap.set("n", "<leader>ih", function()
							local filter = { bufnr = event.buf }
							vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(filter), filter)
						end, { buffer = event.buf, desc = "Toggle inlay hints" })
					end
					if client and client:supports_method("textDocument/documentHighlight", event.buf) then
						local highlight_augroup = vim.api.nvim_create_augroup("lsp-highlight", { clear = false })
						vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
							buffer = event.buf,
							group = highlight_augroup,
							callback = vim.lsp.buf.document_highlight,
						})

						vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
							buffer = event.buf,
							group = highlight_augroup,
							callback = vim.lsp.buf.clear_references,
						})

						vim.api.nvim_create_autocmd("LspDetach", {
							group = vim.api.nvim_create_augroup("lsp-detach", { clear = true }),
							callback = function(event2)
								vim.lsp.buf.clear_references()
								vim.api.nvim_clear_autocmds({ group = "lsp-highlight", buffer = event2.buf })
							end,
						})
					end
				end,
			})
		end,
	},
}
