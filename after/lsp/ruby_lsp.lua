return {
  cmd = function(dispatchers, config)
    -- Bundler discovers the project's Gemfile from the process working directory.
    return vim.lsp.rpc.start({ "bundle", "exec", "ruby-lsp" }, dispatchers, { cwd = config.root_dir })
  end,
}
