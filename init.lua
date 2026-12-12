require('config.pack')
require('config.set')
require('config.remap')
require('config.autocmd')
require('config.filetypes')
require('config.dir_lua')

vim.lsp.enable({ 'clangd', 'matlab_ls', 'vhdl_ls' })

