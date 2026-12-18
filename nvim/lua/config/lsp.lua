-- local capabilities = require('')

local capabilities =
    require("cmp_nvim_lsp").default_capabilities()

vim.lsp.config('clangd', {
    capabilities = capabilities,
    settings = {
    },
})
vim.lsp.config('gopls', {
    settings = {},
})
vim.lsp.config('lua_ls', {
    capabilities = capabilities,
    settings = {
        Lua = {
            diagnostics = {
                globals = { "vim" }
            }
        }
    },
})

vim.lsp.enable({
    'clangd', 'gopls', 'lua_ls'
})


vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(event)
        local opts = { buffer = event.buf }

        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
        vim.keymap.set("n", "<leader>h", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {
            desc = "Code Action",
        })
    end,
})
