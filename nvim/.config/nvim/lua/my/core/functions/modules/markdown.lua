local M = {}

-- Extract a link target from the current line.
function M.get_link_under_cursor()
    local line = vim.api.nvim_get_current_line()
    local col = vim.api.nvim_win_get_cursor(0)[2] + 1

    -- GitHub-style Markdown link: [label](path)
    local start_pos = 1

    while true do
        local s, e, _, target =
            line:find("%[([^%]]+)%]%(([^)]*)%)", start_pos)

        if not s then
            break
        end

        if col >= s and col <= e then
            return target
        end

        start_pos = e + 1
    end

    -- Parenthesized path with optional anchor:
    -- (~/dotfiles/readmes/example.md #some-heading)
    start_pos = 1

    while true do
        local s, e, content =
            line:find("%(([^()]*)%)", start_pos)

        if not s then
            break
        end

        if col >= s and col <= e then
            return content
        end

        start_pos = e + 1
    end

    -- Ordinary path under the cursor.
    local path = vim.fn.expand("<cfile>")

    if path ~= "" then
        return path
    end

    return nil
end

-- Separate a file path and an optional Markdown anchor.
function M.parse_link_target(target)
    -- Support: file.md #heading
    local path, anchor = target:match("^(.-)%s+#([%w%-_]+)$")

    if not path then
        -- Support: file.md#heading
        path, anchor = target:match("^(.-)#([%w%-_]+)$")
    end

    return path or target, anchor
end

-- Convert a Markdown heading into a GitHub-style anchor.
local function heading_slug(text)
    text = text:lower()
    text = text:gsub("`", "")
    text = text:gsub("%*%*", "")
    text = text:gsub("%*", "")
    text = text:gsub("_", "")
    text = text:gsub("%s+", "-")
    text = text:gsub("[^%w%-]", "")

    return text
end

-- Jump to a Markdown heading.
function M.jump_to_anchor(anchor)
    local lines = vim.api.nvim_buf_get_lines(
        0,
        0,
        -1,
        false
    )

    local target = anchor:lower()

    for i, line in ipairs(lines) do
        local heading = line:match("^%s*#+%s*(.-)%s*#*%s*$")

        if heading and heading_slug(heading) == target then
            vim.api.nvim_win_set_cursor(0, { i, 0 })
            vim.cmd("normal! zv")
            return true
        end
    end

    vim.notify(
        "Markdown heading not found: #" .. anchor,
        vim.log.levels.WARN
    )

    return false
end

return M
