vim.keymap.set('n', '<leader>e', function()
    vim.cmd.edit(vim.fn.fnameescape(vim.fn.expand('%:p:h')))
end)

vim.api.nvim_create_user_command('Ve', function(opts)
    local dir = opts.args ~= '' and opts.args or vim.fn.expand('%:p:h')
    vim.cmd.vsplit(vim.fn.fnameescape(dir))
end, { nargs = '?', complete = 'dir' })

