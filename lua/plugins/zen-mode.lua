require("zen-mode").setup({
  window = {
    width = 100,
    options = {
      breakindentopt = "list:-1",
      number = false,
      relativenumber = false,
      signcolumn = "no",
      spell = false,
      list = false,
    },
  },
  plugins = {
    twilight = { enabled = false },
  },
})

vim.keymap.set("n", "<leader>z", "<Cmd>ZenMode<CR>", { desc = "toggle zen mode" })
