local M = {}

local path = require("my.core.functions.modules.resolve_path")
local markdown = require("my.core.functions.modules.markdown")

-- Open a file in a vertical split.
local function open_file(file_path)
    vim.cmd("vsplit")
    vim.cmd("edit " .. vim.fn.fnameescape(file_path))
end

-- Fall back to the built-in gf behavior.
local function fallback_gf()
    vim.cmd("vsplit")
    vim.cmd("normal! gf")
end

-- Open the file or Markdown link under the cursor.
function M.open_under_cursor()
    local target = markdown.get_link_under_cursor()

    if not target then
        fallback_gf()
        return
    end

    local file_path, anchor = markdown.parse_link_target(target)
    local resolved = path.resolve(file_path, path.get_git_root())

    if not resolved then
        fallback_gf()
        return
    end

    open_file(resolved)

    if anchor and vim.fn.fnamemodify(resolved, ":e") == "md" then
        markdown.jump_to_anchor(anchor)
    end
end

return M
