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
    {
      "<leader>cF",
      function()
        vim.b.format_on_save = not vim.b.format_on_save
        vim.notify("Format on save: " .. (vim.b.format_on_save and "on" or "off"))
      end,
      desc = "toggle format on save for this buffer",
    },
  },
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      python = { "ruff_format" },
      sh = { "shfmt" },
      go = { "gofmt" },
    },
    default_format_opts = { lsp_format = "fallback" },
    format_on_save = function(bufnr)
      if vim.b[bufnr].format_on_save then
        return { timeout_ms = 500 }
      end
    end,
  },
}
