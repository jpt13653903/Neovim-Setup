require("tree-sitter-manager").setup({
    ensure_installed = {
        'alcha',
        'arduino',
        'bash',
        'bibtex',
        'c',
        'c_sharp',
        'comment',
        'cpp',
        'css',
        'csv',
        'cuda',
        'devicetree',
        'diff',
        'ebnf',
        'git_config',
        'git_rebase',
        'gitattributes',
        'gitcommit',
        'gitignore',
        'glsl',
        'hlsl',
        'html',
        'htmldjango',
        'http',
        'hungarian',
        'ini',
        'javascript',
        'jinja',
        'json',
        'json5',
        'julia',
        'latex',
        'lua',
        'luadoc',
        'make',
        'markdown',
        'matlab',
        'mermaid',
        'mif',
        'objdump',
        'pascal',
        'passwd',
        'python',
        'ssh_config',
        'systemverilog',
        'tcl',
        'toml',
        'vhdl',
        'vim',
        'vimdoc',
        'xml',
        'yaml',
    },
    languages = {
        alcha = {
            install_info = {
                url              = "https://github.com/jpt13653903/tree-sitter-alcha.git",
                files            = { 'src/parser.c', 'src/scanner.c' },
                revision         = 'master',
                queries          = 'queries',
                use_repo_queries = true,
            },
        },
        hungarian = {
            install_info = {
                url              = "https://github.com/jpt13653903/tree-sitter-hungarian.git",
                files            = { 'src/parser.c', 'src/scanner.c' },
                revision         = 'master',
                queries          = 'queries/hungarian',
                use_repo_queries = true,
            },
        },
        mif = {
            install_info = {
                url              = 'https://github.com/jpt13653903/tree-sitter-mif',
                revision         = 'master',
                queries          = 'queries',
                use_repo_queries = true,
            },
        },
        systemverilog = {
            install_info = {
                url      = 'https://github.com/gmlarumbe/tree-sitter-systemverilog',
                revision = 'master',
            },
        },
        vhdl = {
            install_info = {
                url              = 'https://github.com/jpt13653903/tree-sitter-vhdl',
                revision         = 'develop',
                queries          = 'queries/Neovim',
                use_repo_queries = true,
            },
        },
    },
    -- border = nil, -- border style for the window (e.g. "rounded", "single"), if nil, use the default border style defined by 'vim.o.winborder'. See :h 'winborder' for more info.
    -- auto_install = false, -- if enabled, install missing parsers when editing a new file
    -- highlight = true, -- treesitter highlighting is enabled by default
    -- parser_dir = vim.fn.stdpath("data") .. "/site/parser",
    -- query_dir = vim.fn.stdpath("data") .. "/site/queries",
})

local tcl = vim.api.nvim_get_runtime_file('parser/tcl.*', false)[1]
for _, lang in ipairs({ 'qsf', 'sdc' }) do
    vim.treesitter.language.add(lang, { path = tcl, symbol_name = 'tcl' })
end

vim.treesitter.query.add_directive('jinja-host-lang!', function(_, _, source, _, metadata)
    if type(source) ~= 'number' then return end
    local inner = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(source), ':r')
    local ft    = vim.filetype.match({ filename = inner })
    local lang  = ft and vim.treesitter.language.get_lang(ft)
    if lang then metadata['injection.language'] = lang end
end, { force = true })

vim.api.nvim_create_autocmd('FileType', {
    callback = function(args)
        local lang = vim.treesitter.language.get_lang(args.match)
        if not lang or #vim.treesitter.query.get_files(lang, 'indents') == 0 then return end
        if not pcall(vim.treesitter.language.add, lang) then return end
        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end,
})

