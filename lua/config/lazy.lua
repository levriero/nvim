local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath .. "/lua/lazy/init.lua") then
  vim.notify("Plugins unavailable; see Neovim setup in the dotfiles README.md", vim.log.levels.WARN)
  return false
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = { { import = "plugins" } },
  local_spec = false,
  install = { missing = false },
  checker = { enabled = false },
  pkg = { enabled = false },
  rocks = { enabled = false },
})
return true
