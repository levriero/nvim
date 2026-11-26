require("blink.cmp").setup({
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
})
