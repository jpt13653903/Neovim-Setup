require('common.CodingStyles')

require('common.GenericKeymaps')
CommentKeymap([[\/\/]])

-- The clang "implementation" link doesn't work.
-- This is a work-around
vim.keymap.set('n', 'gri', function()
    vim.lsp.buf.definition()
    vim.lsp.buf.definition()
end, { buf = 0 })

