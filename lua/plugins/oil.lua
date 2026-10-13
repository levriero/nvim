return {
  "stevearc/oil.nvim",
  lazy = false,
  keys = {
    { "<leader>e", "<CMD>Oil<CR>", desc = "open parent directory" },
  },
  opts = {
    default_file_explorer = false,
    view_options = {
      show_hidden = true,
    },
    delete_to_trash = true,
  },
}
