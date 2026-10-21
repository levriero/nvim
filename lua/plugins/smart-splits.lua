-- Eager loading sets tmux @pane-is-vim during startup for pane detection.
return {
  "smart-splits-nvim/smart-splits.nvim",
  version = "^3.0.0",
  lazy = false,
  dependencies = { "smart-splits-nvim/backend-tmux" },
  config = function()
    local ss = require("smart-splits")
    ss.setup({ mux = { backend = "smart-splits-backend-tmux" } })

    vim.keymap.set("n", "<C-h>", ss.move_cursor_left, { desc = "move left" })
    vim.keymap.set("n", "<C-j>", ss.move_cursor_down, { desc = "move down" })
    vim.keymap.set("n", "<C-k>", ss.move_cursor_up, { desc = "move up" })
    vim.keymap.set("n", "<C-l>", ss.move_cursor_right, { desc = "move right" })
    vim.keymap.set("n", "<C-\\>", "<Cmd>wincmd p<CR>", { desc = "move to previous" })

    vim.keymap.set("n", "<A-h>", ss.resize_left, { desc = "resize left" })
    vim.keymap.set("n", "<A-j>", ss.resize_down, { desc = "resize down" })
    vim.keymap.set("n", "<A-k>", ss.resize_up, { desc = "resize up" })
    vim.keymap.set("n", "<A-l>", ss.resize_right, { desc = "resize right" })
  end,
}
