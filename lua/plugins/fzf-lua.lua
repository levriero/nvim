return {
  "ibhagwan/fzf-lua",
  event = "VimEnter",
  dependencies = { "nvim-mini/mini.nvim" },
  config = function()
    local fzf = require("fzf-lua")

    local excluded_dirs = { ".git", "node_modules", ".cache", ".venv", ".mypy_cache" }

    local fd_opts = { "--type f", "--type l" }
    for _, dir in ipairs(excluded_dirs) do
      table.insert(fd_opts, "--exclude " .. dir)
    end

    local rg_opts = {
      "--column",
      "--line-number",
      "--no-heading",
      "--color=always",
      "--smart-case",
      "--max-columns=4096",
    }
    for _, dir in ipairs(excluded_dirs) do
      table.insert(rg_opts, "--glob=!" .. dir)
    end

    fzf.setup({
      "telescope",
      fzf_colors = true,
      files = { fd_opts = table.concat(fd_opts, " "), follow = false },
      grep = { rg_opts = table.concat(rg_opts, " "), hidden = true, follow = false },
    })

    fzf.register_ui_select()

    vim.keymap.set("n", "<leader>fh", fzf.helptags, { desc = "help" })
    vim.keymap.set("n", "<leader>fk", fzf.keymaps, { desc = "keymaps" })
    vim.keymap.set("n", "<leader>ff", fzf.files, { desc = "find files" })
    vim.keymap.set("n", "<leader>fF", function()
      fzf.files({ no_ignore = true })
    end, { desc = "find files including ignored files" })
    vim.keymap.set("n", "<leader>fG", function()
      fzf.live_grep({ no_ignore = true })
    end, { desc = "grep including ignored files" })
    vim.keymap.set("n", "<leader>fp", fzf.builtin, { desc = "pickers" })
    vim.keymap.set("n", "<leader>fc", fzf.grep_cword, { desc = "grep word under cursor" })
    vim.keymap.set("n", "<leader>fg", fzf.live_grep, { desc = "live grep" })
    vim.keymap.set("n", "<leader>fr", fzf.registers, { desc = "registers" })
    vim.keymap.set("n", "<leader>fo", fzf.oldfiles, { desc = "recent files" })
    vim.keymap.set("n", "<leader>fb", fzf.buffers, { desc = "buffers" })
    vim.keymap.set("n", "<leader>f/", fzf.blines, { desc = "search in buffer" })
    vim.keymap.set("n", "<leader>fn", function()
      fzf.files({ cwd = vim.fn.stdpath("config") })
    end, { desc = "find config files" })
    vim.keymap.set("n", "<leader>f<CR>", fzf.resume, { desc = "resume search" })
    vim.keymap.set("n", "<leader>f;", fzf.command_history, { desc = "command history" })
    vim.keymap.set("n", "<leader>f'", fzf.marks, { desc = "marks" })

    vim.keymap.set("n", "<leader>ld", fzf.diagnostics_workspace, { desc = "diagnostics" })
  end,
}
