vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "highlight when yanking text",
  group = vim.api.nvim_create_augroup("my.highlight-yank", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  desc = "configure text file settings",
  pattern = { "markdown", "text" },
  group = vim.api.nvim_create_augroup("my.text-files", { clear = true }),
  callback = function()
    vim.opt_local.spelllang = "en_gb"
    vim.opt_local.spell = true
    vim.opt_local.wrap = true
  end,
})
