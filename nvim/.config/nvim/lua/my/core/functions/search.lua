local M = {}

-- Get the search pattern from the visual selection or word under cursor.
local function get_search_pattern()
    local mode = vim.fn.mode()

    if mode == "v" or mode == "V" or mode == "\22" then
        vim.cmd('normal! "zy')

        local selected_text = vim.fn.getreg("z")
        local trimmed_text = selected_text:match("^%s*(.-)%s*$")

        if trimmed_text == "" or trimmed_text:find("\n") then
            return nil
        end

        return "\\V" .. vim.fn.escape(trimmed_text, [[\]])
    end

    local cursor_word = vim.fn.expand("<cword>")

    if cursor_word == "" then
        return nil
    end

    return "\\<" .. cursor_word .. "\\>"
end

-- Set the search pattern and enable highlighting.
local function set_search_pattern(pattern)
    vim.fn.setreg("/", pattern)
    vim.opt.hlsearch = true
end

-- Highlight the selected text or the word under the cursor.
function M.highlight_text()
    local pattern = get_search_pattern()

    if pattern == nil then
        return
    end

    set_search_pattern(pattern)
end

-- Open the substitute command line using the highlighted text.
function M.open_substitute()
    local pattern = get_search_pattern()

    if pattern == nil then
        return
    end

    set_search_pattern(pattern)

    -- Escape the substitute delimiter.
    local escaped_pattern = vim.fn.escape(pattern, "/")
    local command = string.format("%%s/%s/", escaped_pattern)

    local left = vim.api.nvim_replace_termcodes(
        "<Left>",
        true,
        false,
        true
    )

    -- Position the cursor in the replacement field.
    vim.api.nvim_feedkeys(
        ":" .. command .. "/gc" .. string.rep(left, 3),
        "n",
        false
    )
end

return M
