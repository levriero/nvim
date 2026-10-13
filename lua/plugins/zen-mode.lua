return {
  "folke/zen-mode.nvim",
  cmd = "ZenMode",
  keys = {
    { "<leader>z", "<Cmd>ZenMode<CR>", desc = "toggle zen mode" },
  },
  opts = {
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
  },
}
