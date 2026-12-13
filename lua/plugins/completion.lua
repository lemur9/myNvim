return {
  {
    "L3MON4D3/LuaSnip",
    config = function(_, opts)
      require("luasnip").setup(opts)
      require("luasnip.loaders.from_lua").lazy_load({ paths = { vim.fn.stdpath("config") .. "/lua/snippets" } })
    end,
  },
  {
    "saghen/blink.cmp",
    opts = {
      completion = { list = { selection = { preselect = true, auto_insert = false } } },
      keymap = vim.tbl_extend("force", require("config.idea").blink, {
        ["<Tab>"] = { "select_and_accept", "snippet_forward", "fallback" },
        ["<CR>"] = { "accept", "fallback" },
      }),
    },
  },
}
