local path = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(path) then
  local output = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    "https://github.com/folke/lazy.nvim.git",
    path,
  })
  if vim.v.shell_error ~= 0 then
    error(output)
  end
end
vim.opt.rtp:prepend(path)
require("lazy").setup({
  spec = {
    { "LazyVim/LazyVim", branch = "main", version = "16.0.3", import = "lazyvim.plugins" },
    { import = "plugins" },
  },
  defaults = { lazy = false, version = false },
  checker = { enabled = false },
})
