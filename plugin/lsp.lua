require("mason").setup()

vim.diagnostic.config({
    virtual_text = false,
    virtual_lines = false,
    signs = true,
    underline = true,
    update_in_insert = false,
    severity_sort = true,
})

vim.lsp.semantic_tokens.enable(false)

vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('lsp_attach', { clear = true }),
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if not client or not client:supports_method('textDocument/completion') then
            return
        end
        vim.lsp.completion.enable(true, client.id, args.buf, {
            autotrigger = false,
            convert = function(item)
                return { abbr = item.label:gsub('%b()', '') }
            end,
        })
    end,
})

vim.keymap.set('n', 'gl', function()
    vim.diagnostic.open_float(0, { scope = 'cursor' })
end)

vim.keymap.set('n', '<leader>l', function()
    vim.diagnostic.config({
        virtual_text = {
            severity = { min = vim.diagnostic.severity.WARN },
        },
    })
end)

vim.keymap.set('n', '<leader>L', function()
    vim.diagnostic.config({
        virtual_text = false,
    })
end)

vim.keymap.set('i', '<C-o>', function()
    if #vim.lsp.get_clients({ bufnr = 0, method = 'textDocument/completion' }) > 0 then
        vim.lsp.completion.get()
    else
        vim.api.nvim_feedkeys(vim.keycode('<C-x><C-o>'), 'n', false)
    end
end, { desc = 'Complete (LSP or omnifunc)' })

vim.keymap.set({ 'n', 'i' }, '<C-k>', function()
    vim.lsp.buf.signature_help()
end)

vim.keymap.set('n', 'gri', function()
    vim.lsp.buf.implementation({ on_list = require('common.LspJump') })
end)

vim.keymap.set('n', 'grD', function()
    vim.lsp.buf.declaration()
end)

