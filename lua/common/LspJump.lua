-- on_list handler for vim.lsp.buf.* location requests:
-- Instead of showing a list, jump to the first item in that list
return function(result)
    if #result.items == 0 then
        vim.notify('No locations found', vim.log.levels.INFO)

    else
        local item = result.items[1]
        vim.cmd("normal! m'") -- add current position to the jump list
        local buf = item.bufnr or vim.fn.bufadd(item.filename)
        vim.bo[buf].buflisted = true
        vim.api.nvim_win_set_buf(0, buf)
        vim.api.nvim_win_set_cursor(0, { item.lnum, math.max(item.col - 1, 0) })
        vim.cmd('normal! zv')
    end
end
