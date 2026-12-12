function CommentKeymap(CommentChars)
    vim.keymap.set({'n', 'v'}, '<leader>c', [[:s/^\(\s*\)/\1]] .. CommentChars .. [[ /g<cr><esc>:nohlsearch<cr>]], { buf = 0 })
    vim.keymap.set({'n', 'v'}, '<leader>C', [[:s/^\(\s*\)]] .. CommentChars .. [[\s*/\1/g<cr><esc>:nohlsearch<cr>]], { buf = 0 })
end
