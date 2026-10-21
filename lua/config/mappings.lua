vim.keymap.set("n", "<leader>-", "<CMD>split<CR>", { desc = "split below" })
vim.keymap.set("n", "<leader>\\", "<CMD>vsplit<CR>", { desc = "split right" })
vim.keymap.set("n", "<leader>yp", function()
  local path = vim.api.nvim_buf_get_name(0)
  if path == "" then
    vim.notify("This buffer has no filename.", vim.log.levels.WARN)
    return
  end
  local root = vim.fs.root(path, ".git")
  if root then
    path = vim.fs.relpath(root, path) or path
  end
  vim.fn.setreg("+", path .. ":" .. vim.fn.line("."))
end, { silent = true, desc = "yank file:line to clipboard" })
