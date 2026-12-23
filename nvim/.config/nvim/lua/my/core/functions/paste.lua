local M = {}

-- Paste from the system clipboard and normalize line endings.
local function paste_force_lf(key)
    local mode = vim.fn.mode()
    local paste_key = (key == "p") and '"+p' or '"+P'

    if mode == "v" or mode == "V" or mode == "\22" then
        vim.cmd('normal! "_d"+P')
    else
        vim.cmd("normal! " .. paste_key)
    end

    vim.cmd("silent! %s/\\r//g")
end

-- Paste after the cursor.
function M.after()
    paste_force_lf("p")
end

-- Paste before the cursor.
function M.before()
    paste_force_lf("P")
end

return M
