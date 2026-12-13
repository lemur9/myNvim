return {
  {
    "iamcco/markdown-preview.nvim",
    ft = { "markdown" },
    build = "cd app && yarn install",
    keys = {
      { "<leader>mk", "<cmd>MarkdownPreviewToggle<cr>", desc = "Markdown 预览" },
    },
    init = function()
      vim.g.mkdp_auto_start = 1
      vim.g.mkdp_auto_close = 1
      vim.g.mkdp_echo_preview_url = 1
      vim.g.mkdp_markdown_css = vim.fn.stdpath("config") .. "/lua/plugins/config/css/markdown.css"
      vim.g.mkdp_highlight_css = vim.fn.stdpath("config") .. "/lua/plugins/config/css/highlight.css"
      vim.g.mkdp_browser = "microsoft-edge-beta"
      vim.g.mkdp_theme = "light"
    end,
  },
  {
    "dhruvasagar/vim-table-mode",
    ft = "markdown",
  },
  {
    "ferrine/md-img-paste.vim",
    ft = "markdown",
  },
}
