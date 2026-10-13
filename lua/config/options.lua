local opt = vim.opt

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

opt.autowrite = false
opt.inccommand = "split"
opt.smartcase = true
opt.ignorecase = true
opt.number = true
opt.relativenumber = true
opt.splitbelow = true
opt.splitright = true
opt.signcolumn = "yes"
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.undofile = true
opt.list = true
opt.listchars = { tab = "» ", nbsp = "␣" }
opt.cursorline = true
opt.scrolloff = 10
opt.shiftround = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.expandtab = true
opt.linebreak = true
opt.breakindent = true
opt.wrap = false
opt.cmdheight = 1

vim.o.winborder = "rounded"

-- Remote clipboard providers target the host; OSC 52 targets the local terminal.
-- Use the unnamed register for paste because OSC 52 read-back is unreliable.
if os.getenv("SSH_TTY") or os.getenv("SSH_CONNECTION") then
  local osc52 = require("vim.ui.clipboard.osc52")
  -- Mosh accepts only the standard clipboard target, including for the * register.
  local copy = osc52.copy("+")
  local function paste()
    -- Clipboard providers accept a single type character, without block width.
    return { vim.fn.getreg('"', 1, true), vim.fn.getregtype('"'):sub(1, 1) }
  end
  vim.g.clipboard = {
    name = "OSC 52",
    copy = { ["+"] = copy, ["*"] = copy },
    paste = { ["+"] = paste, ["*"] = paste },
  }
end
