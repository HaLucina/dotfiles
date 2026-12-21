local source = {}

local lib_dir = vim.fn.expand("~/.local/lib/zsh")

-- Check whether the cursor follows a use command.
function source:is_available()
  if vim.bo.filetype ~= "zsh" then
    return false
  end

  local line = vim.api.nvim_get_current_line()
  local col = vim.api.nvim_win_get_cursor(0)[2]
  local before_cursor = line:sub(1, col)

  return before_cursor:match("^%s*use%s+[%w_:]*$") ~= nil
end

-- Return the text range to be replaced.
function source:get_trigger_characters()
  return { ":", "_" }
end

function source:get_keyword_pattern()
  return [[\k*]]
end

-- Provide completion candidates.
function source:complete(params, callback)
  local items = {
    {
      label = "zsh",
      insertText = "zsh",
      kind = 1,
      detail = "Load all Zsh libraries",
    },
  }

  local files = vim.fn.globpath(lib_dir, "*.zsh", false, true)

  for _, file in ipairs(files) do
    local module = vim.fn.fnamemodify(file, ":t:r")

    table.insert(items, {
      label = "zsh::" .. module,
      insertText = "zsh::" .. module,
      kind = 1,
      detail = "Load " .. module .. " library",
    })
  end

  local input = params.context.cursor_before_line:match("use%s+([%w_:]*)$") or ""

  -- Filter candidates by the text already entered.
  local filtered = {}

  for _, item in ipairs(items) do
    if item.label:sub(1, #input) == input then
      table.insert(filtered, item)
    end
  end

  callback({
    items = filtered,
    isIncomplete = false,
  })
end

return source
