local builtin    = require('telescope.builtin')
local pickers    = require('telescope.pickers')
local finders    = require('telescope.finders')
local make_entry = require('telescope.make_entry')
local conf       = require('telescope.config').values
--------------------------------------------------------------------------------

-- https://www.youtube.com/watch?v=xdXE1tOT-qg
local live_multigrep = function(opts)
    opts = opts or {}
    opts.cwd = opts.cwd or vim.uv.cwd()

    local finder = finders.new_async_job {
        command_generator = function(prompt)
            if not prompt or prompt == '' then
                return nil
            end

            local pieces = vim.split(prompt, '  ')
            local args = { 'rg' }

            if pieces[1] then
                table.insert(args, '-e')
                table.insert(args, pieces[1])
            end

            if pieces[2] then
                table.insert(args, '-g')
                table.insert(args, pieces[2])
            end

            vim.list_extend(args, {
                "--color=never", "--no-heading", "--with-filename",
                "--line-number", "--column", "--smart-case"
            })
            return args
        end,

        entry_maker = make_entry.gen_from_vimgrep(opts),
        cwd = opts.cwd,
    }

    pickers.new(opts, {
        debounce     = 100,
        prompt_title = "Multi Grep",
        finder       = finder,
        previewer    = conf.grep_previewer(opts),
        sorter       = require('telescope.sorters').empty(),
    }):find()
end
--------------------------------------------------------------------------------

local goto_file = function(opts)
    local filename = vim.fn.expand('<cword>')

    opts = opts or {}
    opts.cwd = opts.cwd or vim.uv.cwd()

    local find_command = { 'rg',
        '--files', '--color=never', '--no-heading', '--with-filename',
        '--line-number', '--column', '--smart-case',
        '-g', '*' .. filename .. '*'
    }

    pickers.new(opts, {
        debounce     = 100,
        prompt_title = 'Goto File (' .. filename .. ')',
        finder       = finders.new_oneshot_job(find_command, opts),
        previewer    = conf.file_previewer(opts),
        sorter       = conf.file_sorter(opts),
    }):find()
end
--------------------------------------------------------------------------------

vim.keymap.set('n', '<leader>ff', function() builtin.find_files ({ cwd = vim.fn.getcwd(-1, -1) }) end, {})
vim.keymap.set('n', '<leader>fg', function() builtin.git_files  ({ cwd = vim.fn.getcwd(-1, -1) }) end, {})
vim.keymap.set('n', '<leader>fo', function() builtin.oldfiles   ({ cwd = vim.fn.getcwd(-1, -1) }) end, {})
vim.keymap.set('n', '<leader>fm', function() builtin.marks      ({ cwd = vim.fn.getcwd(-1, -1) }) end, {})
vim.keymap.set('n', '<leader>fb', function() builtin.buffers    ({ cwd = vim.fn.getcwd(-1, -1) }) end, {})
vim.keymap.set('n', '<leader>fh', function() builtin.help_tags  ({ cwd = vim.fn.getcwd(-1, -1) }) end, {})
vim.keymap.set('n', '<leader>gf', function() goto_file          ({ cwd = vim.fn.getcwd(-1, -1) }) end, {})

vim.keymap.set('n', '<leader>fs', function() builtin.lsp_document_symbols ({ cwd = vim.fn.getcwd(-1, -1) }) end, {})
vim.keymap.set('n', '<leader>fd', function() builtin.lsp_definitions      ({ cwd = vim.fn.getcwd(-1, -1) }) end, {})
vim.keymap.set('n', '<leader>fi', function() builtin.lsp_implementations  ({ cwd = vim.fn.getcwd(-1, -1) }) end, {})
vim.keymap.set('n', '<leader>fr', function() builtin.lsp_references       ({ cwd = vim.fn.getcwd(-1, -1) }) end, {})

vim.keymap.set('n', '<leader>*',  function() builtin.grep_string ({ cwd = vim.fn.getcwd(-1, -1) }) end, {})
vim.keymap.set('n', '<leader>/',  function() live_multigrep      ({ cwd = vim.fn.getcwd(-1, -1) }) end, {})
--------------------------------------------------------------------------------

