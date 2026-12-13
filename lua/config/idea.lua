local M = {}

-- 让补全菜单把这些键交给编辑器，候选项仍可用方向键选择。
M.blink = {
  ["<C-n>"] = false,
  ["<C-p>"] = false,
  ["<C-e>"] = false,
  ["<C-y>"] = false,
  ["<C-b>"] = false,
  ["<C-f>"] = false,
  ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
}

function M.setup()
  -- st-256color 通过 terminfo 把带修饰键的功能键编码成 F13–F60。
  -- Ctrl+Shift+字母和 Ctrl+Tab 会丢失修饰键，另设可区分的组合。
  local aliases = {
    ["<C-F4>"] = "<F28>",
    ["<M-F12>"] = "<F60>",
    ["<M-F7>"] = "<F55>",
    ["<S-F6>"] = "<F18>",
    ["<C-F12>"] = "<F36>",
    ["<C-S-n>"] = "<M-N>",
    ["<C-S-f>"] = "<M-F>",
    ["<C-S-r>"] = "<M-R>",
    ["<C-S-z>"] = "<M-Z>",
    ["<C-Tab>"] = "<M-`>",
  }
  local function bind(key, desc, action, modes)
    modes = modes or { "n", "i" }
    local opts = { silent = true, desc = desc }
    vim.keymap.set(modes, key, action, opts)
    if aliases[key] then
      vim.keymap.set(modes, aliases[key], action, opts)
    end
  end
  local lsp = vim.lsp.buf
  bind("<C-S-n>", "查找文件", function()
    Snacks.picker.files({ cwd = LazyVim.root() })
  end)
  bind("<C-n>", "查找类", function()
    Snacks.picker.lsp_workspace_symbols({ filter = { default = { "Class", "Interface", "Enum", "Struct" } } })
  end)
  bind("<C-S-f>", "全局搜索", function()
    Snacks.picker.grep({ cwd = LazyVim.root() })
  end)
  bind("<C-S-r>", "全局替换", function()
    require("grug-far").open({ prefills = { paths = LazyVim.root() } })
  end)
  bind("<C-e>", "最近文件", function()
    Snacks.picker.recent()
  end)
  bind("<M-1>", "文件树", function()
    Snacks.explorer({ cwd = LazyVim.root() })
  end)
  bind("<C-Tab>", "切换文件", function()
    Snacks.picker.buffers({ sort_lastused = true })
  end)
  bind("<C-F4>", "关闭当前文件", function()
    Snacks.bufdelete()
  end)
  local function toggle_terminal()
    if vim.bo.buftype == "terminal" and vim.b.snacks_terminal then
      vim.api.nvim_win_hide(0)
    else
      Snacks.terminal.toggle(nil, { cwd = LazyVim.root() })
    end
  end
  bind("<M-F12>", "切换终端", toggle_terminal, { "n", "i", "t" })

  bind("<C-s>", "保存", "<cmd>write<cr>", { "n", "i", "x", "s" })
  bind("<C-z>", "撤销", "<cmd>undo<cr>")
  bind("<C-S-z>", "重做", "<cmd>redo<cr>")
  -- 普通模式保留 Ctrl+D/Y/F/R 的滚动、翻页与重做。
  bind("<C-d>", "复制当前行", "<C-g>u<cmd>copy .<cr>", "i")
  bind("<C-y>", "删除当前行", "<C-g>u<cmd>delete _<cr>", "i")
  bind("<C-f>", "文件内搜索", "<Esc>/", "i")
  bind("<C-r>", "文件内替换", "<Esc>:%s///gc<Left><Left><Left><Left>", "i")
  for _, key in ipairs({ "<C-/>", "<C-_>" }) do
    vim.keymap.set("n", key, "gcc", { remap = true, desc = "切换注释" })
    vim.keymap.set("x", key, "gc", { remap = true, desc = "切换选区注释" })
    vim.keymap.set("i", key, "<C-o>gcc", { remap = true, desc = "切换注释" })
  end
  bind("<C-M-l>", "格式化代码", function()
    LazyVim.format({ force = true })
  end)
  local function move_lines(delta)
    return function()
      local cursor = vim.fn.line(".")
      local visual = vim.fn.mode():match("^[vV\22]")
      local anchor = visual and vim.fn.line("v") or cursor
      local first, last = math.min(cursor, anchor), math.max(cursor, anchor)
      if first + delta < 1 or last + delta > vim.fn.line("$") then
        return
      end
      if visual then
        vim.cmd.normal({ args = { vim.keycode("<Esc>") }, bang = true })
      end
      vim.cmd(("%d,%dmove %d"):format(first, last, delta < 0 and first - 2 or last + 1))
      if visual then
        vim.cmd("normal! gv=gv")
      end
    end
  end
  bind("<M-S-Up>", "向上移动行", move_lines(-1), { "n", "i", "x" })
  bind("<M-S-Down>", "向下移动行", move_lines(1), { "n", "i", "x" })

  bind("<C-b>", "跳转到定义", lsp.definition)
  bind("<C-M-b>", "跳转到实现", lsp.implementation)
  bind("<C-M-Left>", "返回", function()
    vim.cmd.normal({ args = { vim.keycode("<C-o>") }, bang = true })
  end)
  bind("<C-M-Right>", "前进", function()
    vim.cmd.normal({ args = { vim.keycode("<C-i>") }, bang = true })
  end)
  bind("<M-F7>", "查找引用", lsp.references)
  bind("<S-F6>", "重命名", lsp.rename)
  bind("<M-CR>", "快速修复", lsp.code_action, { "n", "i", "x" })
  bind("<C-p>", "参数提示", lsp.signature_help)
  bind("<C-q>", "查看文档", lsp.hover)
  bind("<C-space>", "主动补全", function()
    vim.cmd.startinsert()
    vim.schedule(function()
      require("blink.cmp").show()
    end)
  end, "n")
  bind("<C-F12>", "文件结构", function()
    Snacks.picker.lsp_symbols()
  end)
  bind("<F2>", "下一个错误", function()
    vim.diagnostic.jump({ count = 1, severity = vim.diagnostic.severity.ERROR })
  end)
end

return M
