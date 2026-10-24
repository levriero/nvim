return {
  "saghen/blink.cmp",
  branch = "v1",
  version = "1.*",
  dependencies = { "rafamadriz/friendly-snippets" },

  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    keymap = {
      ["<C-k>"] = false,
    },

    completion = {
      list = { selection = { preselect = false, auto_insert = false } },
    },
    cmdline = { enabled = false },

    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    },

    fuzzy = { implementation = "lua" },
  },
}
