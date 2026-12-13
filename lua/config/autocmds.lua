-- 用缓冲区高亮标记待办，避免切换文件后日期颜色残留。
local ns = vim.api.nvim_create_namespace("lemur_tasks")
local function highlight(buf)
  local today = os.date("%Y-%m-%d")
  local soon = { [os.date("%Y-%m-%d", os.time() + 86400)] = true, [os.date("%Y-%m-%d", os.time() + 172800)] = true }
  vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
  for i, line in ipairs(vim.api.nvim_buf_get_lines(buf, 0, -1, false)) do
    local state = line:match("^%s*%- %[(.)%]")
    if state == "x" or state == "X" or state == " " then
      vim.api.nvim_buf_set_extmark(buf, ns, i - 1, 0, {
        end_col = #line,
        hl_group = state == " " and "LemurTodo" or "LemurDone",
        priority = 110,
      })
    end
    for start, date in line:gmatch("()D:(%d%d%d%d%-%d%d%-%d%d)") do
      if date == today or soon[date] then
        vim.api.nvim_buf_set_extmark(buf, ns, i - 1, start - 1, {
          end_col = start + 11,
          hl_group = date == today and "DiagnosticError" or "DiagnosticWarn",
          priority = 120,
        })
      end
    end
  end
end

local function colors()
  vim.api.nvim_set_hl(0, "LemurDone", { fg = "#9ece6a", strikethrough = true })
  vim.api.nvim_set_hl(0, "LemurTodo", { fg = "#c0caf5" })
end
colors()
vim.api.nvim_create_autocmd("ColorScheme", { callback = colors })

local function toggle(save)
  local line = vim.api.nvim_get_current_line()
  local changed, count = line:gsub("^(%s*%- %[)([ xX])%]", function(prefix, state)
    return prefix .. (state == " " and "x]" or " ]")
  end)
  if count == 0 then
    return false
  end
  vim.api.nvim_set_current_line(changed)
  if save then
    vim.cmd.update()
  end
  return true
end

vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function(ev)
    if vim.b[ev.buf].lemur_tasks then
      return
    end
    vim.b[ev.buf].lemur_tasks = true
    vim.keymap.set("n", "<CR>", function()
      if not toggle(false) then
        vim.cmd.normal({ args = { "+" }, bang = true })
      end
    end, { buffer = ev.buf, desc = "切换待办状态" })
    vim.keymap.set("n", "<2-LeftMouse>", function()
      if not toggle(true) then
        vim.api.nvim_feedkeys(vim.keycode("<2-LeftMouse>"), "n", false)
      end
    end, { buffer = ev.buf, desc = "切换待办并保存" })
    highlight(ev.buf)
    vim.api.nvim_create_autocmd({ "BufEnter", "TextChanged", "InsertLeave" }, {
      buffer = ev.buf,
      callback = function()
        highlight(ev.buf)
      end,
    })
  end,
})
