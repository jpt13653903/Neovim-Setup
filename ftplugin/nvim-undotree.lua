vim.keymap.set('n', '<CR>', function()
    require('undotree').open()
end, { buf = 0, desc = 'Close undo tree' })

