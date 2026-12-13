require('common.CodingStyles')

-- The clang "implementation" link doesn't work.
-- This is a work-around
vim.keymap.set('n', 'gri', function()
    vim.lsp.buf.definition({ on_list = require('common.LspJump') })
end, { buf = 0 })

