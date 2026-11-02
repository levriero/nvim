return {
  "nvim-mini/mini.nvim",
  lazy = false,
  config = function()
    require("mini.surround").setup({
      mappings = {
        add = "ys",
        delete = "ds",
        replace = "cs",
        find = "",
        find_left = "",
        highlight = "",
        update_n_lines = "",
        suffix_last = "",
        suffix_next = "",
      },
    })
    -- A Visual ys mapping delays the built-in y command.
    vim.keymap.del("x", "ys")
    vim.keymap.set("x", "<leader>sa", function()
      require("mini.surround").add("visual")
    end, { desc = "surround selection" })

    vim.o.showmode = false
    require("mini.statusline").setup()

    require("mini.icons").setup()

    local indentscope = require("mini.indentscope")
    indentscope.setup({
      draw = { animation = indentscope.gen_animation.none() },
      symbol = "│",
    })

    require("mini.trailspace").setup()
    vim.keymap.set("n", "<leader>cw", function()
      local trailspace = require("mini.trailspace")
      trailspace.trim()
      trailspace.trim_last_lines()
    end, { desc = "trim trailing whitespace" })

    local clue = require("mini.clue")
    clue.setup({
      triggers = {
        { mode = { "n", "x" }, keys = "<Leader>" },
      },
      clues = {
        { mode = "n", keys = "<Leader>f", desc = "Find" },
        { mode = "n", keys = "<Leader>l", desc = "LSP" },
        { mode = "n", keys = "<Leader>c", desc = "Code" },
        { mode = { "n", "x" }, keys = "<Leader>h", desc = "Git Hunk" },
      },
      window = { delay = 300, config = { width = "auto" } },
    })
  end,
}
