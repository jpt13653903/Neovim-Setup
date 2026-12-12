local group = vim.api.nvim_create_augroup('config_autocmd', { clear = true })

-- Update buffer when file changed on disk
vim.api.nvim_create_autocmd('FocusGained', {
    group = group,
    command = 'silent! checktime',
})

-- Remove trailing white-space on save,
-- without moving the cursor or clobbering the last search pattern
vim.api.nvim_create_autocmd('BufWritePre', {
    group = group,
    callback = function()
        local view = vim.fn.winsaveview()
        vim.cmd([[keeppatterns silent! %s/\s\+$//e]])
        vim.fn.winrestview(view)
    end,
})

-- Disable folding in telescope results
vim.api.nvim_create_autocmd('FileType', {
    group = group,
    pattern = 'TelescopeResults',
    callback = function()
        vim.opt_local.foldenable = false
    end,
})

