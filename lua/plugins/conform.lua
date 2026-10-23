return {
  "stevearc/conform.nvim",
  event = "BufWritePre",
  cmd = "ConformInfo",
  keys = {
    {
      "<leader>cf",
      function()
        require("conform").format({ async = true })
      end,
      desc = "format buffer",
    },
  },
  opts = {
    formatters_by_ft = {
      python = { "ruff_format" },
      sh = { "shfmt" },
      javascript = { "oxfmt" },
      javascriptreact = { "oxfmt" },
      typescript = { "oxfmt" },
      typescriptreact = { "oxfmt" },
      json = { "oxfmt" },
      jsonc = { "oxfmt" },
    },
    default_format_opts = { lsp_format = "fallback" },
    notify_no_formatters = false,
    format_on_save = { timeout_ms = 500 },
  },
}
