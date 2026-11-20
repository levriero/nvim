local opt = vim.opt

vim.g.mapleader = " "

opt.inccommand = "split"
opt.smartcase = true
opt.ignorecase = true
opt.number = true
opt.relativenumber = true
opt.splitbelow = true
opt.splitright = true
opt.signcolumn = "yes"
opt.mouse = "a"
opt.undofile = true
opt.list = true
opt.listchars = { tab = "» ", nbsp = "␣" }
opt.cursorline = true
opt.scrolloff = 10
opt.shiftround = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = -1
opt.expandtab = true
opt.linebreak = true
opt.breakindent = true
opt.wrap = false

vim.o.winborder = "rounded"

-- The terminals deny OSC 52 reads, so the built-in paste would block for up to 10 seconds.
local osc52 = require("vim.ui.clipboard.osc52")
local function paste()
  return { {}, "v" }
end
vim.g.clipboard = {
  name = "OSC 52",
  copy = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
  paste = { ["+"] = paste, ["*"] = paste },
}
