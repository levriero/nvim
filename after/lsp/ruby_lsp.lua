return {
  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, "Gemfile")
    if root then
      on_dir(root)
    end
  end,
  cmd = function(dispatchers, config)
    -- Bundler discovers the project's Gemfile from the process working directory.
    return vim.lsp.rpc.start({ "bundle", "exec", "ruby-lsp" }, dispatchers, { cwd = config.root_dir })
  end,
}
