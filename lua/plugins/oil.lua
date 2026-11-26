require("oil").setup({
  default_file_explorer = false,
  view_options = {
    show_hidden = true,
  },
  delete_to_trash = true,
})

vim.keymap.set("n", "<leader>e", "<Cmd>Oil<CR>", { desc = "open parent directory" })
