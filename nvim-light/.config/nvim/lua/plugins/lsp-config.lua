vim.lsp.enable({ "yamlls" })
vim.lsp.enable({ "dockerls" })
vim.lsp.enable({ "docker_compose_language_service" })
vim.lsp.enable({ "jsonls" })
vim.lsp.enable({ "bashls" })

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(event)
        local opts = { buffer = event.buf }
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "<leader>vrr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "<leader>vrn", vim.lsp.buf.rename, opts)
    end,
})

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(event)
        local client = vim.lsp.get_client_by_id(event.data.client_id)
        if client ~= nil and client:supports_method("textDocument/completion") then
            vim.lsp.completion.enable(true, client.id, event.buf, { autotrigger = true })
        end
        if client and client:supports_method("textDocument/inlayHint", event.buf) then
            vim.keymap.set("n", "<leader>ih", function()
                local filter = { bufnr = event.buf }
                vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(filter), filter)
            end, { buffer = event.buf, desc = "Toggle inlay hints" })
        end
    end,
})

vim.cmd("set completeopt+=noselect")

return {
    {
        "mason-org/mason.nvim",
        opts = {},
    },
    {
        "mason-org/mason-lspconfig.nvim",
        -- Only start the servers enabled above, not everything installed via Mason.
        opts = { automatic_enable = false },
    },
    {
        "neovim/nvim-lspconfig",
    },
}
