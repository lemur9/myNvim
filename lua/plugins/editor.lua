return {
  {
    "folke/which-key.nvim",
    opts = {
      spec = {
        { "<leader>f", group = "文件" },
        { "<leader>c", group = "代码" },
        { "<leader>g", group = "Git" },
        { "<leader>s", group = "搜索" },
        { "<leader>b", group = "缓冲区" },
        { "<leader>u", group = "界面" },
        { "<leader>m", group = "Markdown" },
        { "<leader><space>", desc = "查找文件" },
        { "<leader>/", desc = "全局搜索" },
        { "<leader>e", desc = "文件树" },
        { "gd", desc = "跳转到定义" },
        { "gr", desc = "查找引用" },
      },
    },
  },
  {
    "ngtuonghy/live-server-nvim",
    build = ":LiveServerInstall",
    keys = { { "<leader>lt", "<cmd>LiveServerToggle<cr>", desc = "切换 Live Server" } },
    opts = {
      custom = { "--port=5555", "--no-css-inject" },
      open = "folder",
      serverPath = vim.fn.stdpath("data") .. "/live-server/",
    },
  },
  { "neovim/nvim-lspconfig", opts = { servers = { html = {}, cssls = {}, bashls = {}, vimls = {} } } },
}
