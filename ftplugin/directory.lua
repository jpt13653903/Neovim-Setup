local function listing_dir()
    return vim.api.nvim_buf_get_name(0)
end

local function reload()
    vim.cmd.normal(vim.keycode('<Plug>(nvim-dir-reload)'))
end

-- Create a directory (nested paths like a/b/c are allowed), then open it
vim.keymap.set('n', 'd', function()
    vim.ui.input({ prompt = 'New directory: ' }, function(name)
        if not name or name == '' then return end
        local path = vim.fs.joinpath(listing_dir(), name)
        if vim.fn.isdirectory(path) == 1 then
            vim.notify('Already exists, opening: ' .. path, vim.log.levels.WARN)
        elseif vim.fn.mkdir(path, 'p') == 0 then
            vim.notify('Could not create: ' .. path, vim.log.levels.ERROR)
            return
        end
        reload()
        vim.cmd.edit(vim.fn.fnameescape(path))
    end)
end, { buf = 0, desc = 'Create directory and open it' })

-- Create a file (and any missing parent folders), then open it
vim.keymap.set('n', 'f', function()
    vim.ui.input({ prompt = 'New file: ' }, function(name)
        if not name or name == '' then return end
        local path = vim.fs.joinpath(listing_dir(), name)
        if vim.uv.fs_stat(path) then
            vim.notify('Already exists, opening: ' .. path, vim.log.levels.WARN)
        else
            vim.fn.mkdir(vim.fs.dirname(path), 'p')
            if vim.fn.writefile({}, path) ~= 0 then
                vim.notify('Could not create: ' .. path, vim.log.levels.ERROR)
                return
            end
        end
        reload()
        vim.cmd.edit(vim.fn.fnameescape(path))
    end)
end, { buf = 0, desc = 'Create file and open it' })

-- Make the directory shown in this listing the global working directory
vim.keymap.set('n', 'cd', function()
    local dir = listing_dir()
    vim.cmd({ cmd = 'cd', args = { dir }, magic = { file = false } })
    vim.notify('cwd: ' .. vim.fn.getcwd(-1, -1))
end, { buf = 0, desc = 'Set cwd to this directory' })

-- Delete the file or folder under the cursor (folders recursively), after confirmation
vim.keymap.set('n', 'D', function()
    local line = vim.api.nvim_get_current_line()
    local is_dir = line:sub(-1) == '/'
    local name = (is_dir and line:sub(1, -2) or line):gsub('%z', '\n')
    if name == '' then return end
    local path = vim.fs.joinpath(listing_dir(), name)

    local what = is_dir and 'folder "' .. name .. '/" and everything in it' or 'file "' .. name .. '"'
    vim.ui.input({ prompt = 'Delete ' .. what .. '? Type "yes" to confirm: ' }, function(answer)
        if answer ~= 'yes' then
            vim.notify('Not deleted', vim.log.levels.INFO)
            return
        end
        local ok, err = pcall(vim.fs.rm, path, { recursive = is_dir })
        if not ok then
            vim.notify('Could not delete: ' .. path .. '\n' .. tostring(err), vim.log.levels.ERROR)
        end
        reload()
    end)
end, { buf = 0, desc = 'Delete entry under cursor' })

