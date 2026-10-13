return {
  "saghen/blink.cmp",
  branch = "v1",
  version = "1.*",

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
      default = { "lazydev", "lsp", "path", "buffer" },
      providers = {
        lazydev = {
          name = "LazyDev",
          module = "lazydev.integrations.blink",
          score_offset = 100,
        },
      },
    },

    fuzzy = { implementation = "lua", prebuilt_binaries = { download = false } },
  },
  opts_extend = { "sources.default" },
}
