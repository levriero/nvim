if vim.fn.has("nvim-0.12") == 0 then
  vim.notify("Plugin setup requires Neovim 0.12 or later", vim.log.levels.ERROR)
  return false
end

local ok, err = pcall(vim.pack.add, {
  "https://github.com/smart-splits-nvim/backend-tmux",
  { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
  "https://github.com/rafamadriz/friendly-snippets",
  "https://github.com/ibhagwan/fzf-lua",
  "https://github.com/lewis6991/gitsigns.nvim",
  "https://github.com/webhooked/kanso.nvim",
  "https://github.com/nvim-mini/mini.nvim",
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/stevearc/oil.nvim",
  { src = "https://github.com/smart-splits-nvim/smart-splits.nvim", version = vim.version.range("^3.0.0") },
  "https://github.com/folke/zen-mode.nvim",
}, { confirm = false })
if not ok then
  vim.notify(err, vim.log.levels.ERROR)
  return false
end

vim.cmd.colorscheme("kanso-zen")
require("plugins.mini")
require("plugins.blink")
require("plugins.gitsigns")
require("plugins.oil")
require("plugins.smart-splits")
require("plugins.zen-mode")

vim.api.nvim_create_autocmd("VimEnter", {
  once = true,
  callback = function()
    require("plugins.fzf-lua")
  end,
})

return true
