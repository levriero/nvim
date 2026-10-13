return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    on_attach = function(bufnr)
      local gs = require("gitsigns")
      local map = function(mode, lhs, rhs, desc)
        vim.keymap.set(mode, lhs, rhs, { buf = bufnr, desc = desc })
      end

      map("n", "]h", function()
        if vim.wo.diff then
          vim.cmd.normal({ "]c", bang = true })
        else
          gs.nav_hunk("next")
        end
      end, "next git hunk")

      map("n", "[h", function()
        if vim.wo.diff then
          vim.cmd.normal({ "[c", bang = true })
        else
          gs.nav_hunk("prev")
        end
      end, "previous git hunk")

      local function hunk_range()
        local mode = vim.fn.mode()
        if mode == "v" or mode == "V" or mode == "\22" then
          return { vim.fn.line("."), vim.fn.line("v") }
        end
      end

      map({ "n", "v" }, "<leader>hs", function()
        gs.stage_hunk(hunk_range())
      end, "stage hunk")
      map({ "n", "v" }, "<leader>hr", function()
        gs.reset_hunk(hunk_range())
      end, "reset hunk")
      map("n", "<leader>hS", gs.stage_buffer, "stage buffer")
      map("n", "<leader>hR", gs.reset_buffer, "reset buffer")

      map("n", "<leader>hp", gs.preview_hunk_inline, "preview hunk")
      map("n", "<leader>hb", function()
        gs.blame_line({ full = true })
      end, "blame line")
      map("n", "<leader>ht", gs.toggle_current_line_blame, "toggle blame line")

      map({ "o", "x" }, "ih", gs.select_hunk, "git hunk")
    end,
  },
}
