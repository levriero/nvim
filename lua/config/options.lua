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
-- Paste from the local clipboard explicitly through the terminal.
if os.getenv("SSH_TTY") or os.getenv("SSH_CONNECTION") then
  local osc52 = require("vim.ui.clipboard.osc52")
  -- Mosh accepts only the standard clipboard target, including for the * register.
  local copy = osc52.copy("+")
  local function paste()
    vim.notify("Remote clipboard reads are disabled; paste using your terminal.", vim.log.levels.WARN)
    return { {}, "v" }
  end
  vim.g.clipboard = {
    name = "OSC 52",
    copy = { ["+"] = copy, ["*"] = copy },
    paste = { ["+"] = paste, ["*"] = paste },
  }
end
