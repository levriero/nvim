return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    vim.treesitter.language.register("terraform", { "opentofu", "opentofu-vars" })
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("my.treesitter", { clear = true }),
      callback = function(args)
        local size = vim.api.nvim_buf_get_offset(args.buf, vim.api.nvim_buf_line_count(args.buf))
        if size > 100 * 1024 then
          return
        end
        pcall(vim.treesitter.start, args.buf)
      end,
    })
  end,
}
