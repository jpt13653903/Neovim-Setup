require('nvim-treesitter.query_predicates')

return { indentexpr = function()
  return require('nvim-treesitter.indent').get_indent(vim.v.lnum)
end }

