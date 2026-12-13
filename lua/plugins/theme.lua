local path = vim.fn.stdpath("data") .. "/colorscheme"
local names = { "onedark", "tokyonight", "kanagawa", "nightfox", "rose-pine", "catppuccin" }
local current = vim.fn.filereadable(path) == 1 and vim.fn.readfile(path)[1] or ""
local function choose()
  vim.ui.select(names, { prompt = "选择主题" }, function(name)
    if name then
      vim.cmd.colorscheme(name)
      vim.fn.writefile({ name }, path)
    end
  end)
end
vim.api.nvim_create_user_command("LemurColorscheme", choose, {})
return {
  { "navarasu/onedark.nvim", lazy = true },
  { "EdenEast/nightfox.nvim", lazy = true },
  { "rebelot/kanagawa.nvim", lazy = true },
  { "rose-pine/neovim", name = "neovim", lazy = true },
  { "folke/tokyonight.nvim", opts = { style = "moon" } },
  { "catppuccin/nvim", name = "catppuccin", opts = { flavour = "mocha" } },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = vim.tbl_contains(names, current) and current or "tokyonight" },
  },
}
