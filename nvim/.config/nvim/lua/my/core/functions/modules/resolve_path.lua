local M = {}

-- Get the root directory of the current Git repository.
function M.get_git_root()
    local current_dir = vim.fn.expand("%:p:h")

    local result = vim.fn.systemlist({
        "git",
        "-C",
        current_dir,
        "rev-parse",
        "--show-toplevel",
    })

    if vim.v.shell_error ~= 0 or not result[1] then
        return nil
    end

    return vim.fn.fnamemodify(result[1], ":p")
end

-- Check whether a path points to an existing file or directory.
local function path_exists(path)
    return vim.fn.filereadable(path) == 1
        or vim.fn.isdirectory(path) == 1
end

-- Resolve a path relative to the current file or Git root.
function M.resolve(path, git_root)
    path = path:gsub("^%s+", ""):gsub("%s+$", "")
    path = path:gsub("^<", ""):gsub(">$", "")
    path = path:gsub("%%20", " ")

    if path == "" then
        return nil
    end

    -- Expand home-relative paths such as ~/dotfiles/...
    path = vim.fn.expand(path)

    -- Absolute path.
    if path:match("^/") then
        if path_exists(path) then
            return vim.fn.fnamemodify(path, ":p")
        end

        return nil
    end

    -- Relative to the current file.
    local current_dir = vim.fn.expand("%:p:h")
    local current_path = vim.fn.fnamemodify(
        current_dir .. "/" .. path,
        ":p"
    )

    if path_exists(current_path) then
        return current_path
    end

    -- Relative to the Git repository root.
    if git_root then
        local root_path = vim.fn.fnamemodify(
            git_root .. "/" .. path,
            ":p"
        )

        if path_exists(root_path) then
            return root_path
        end
    end

    return nil
end

return M
