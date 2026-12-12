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

vim.keymap.set('n', 'grD', function()
    vim.lsp.buf.declaration()
end)
