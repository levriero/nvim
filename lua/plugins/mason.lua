return {
  "mason-org/mason.nvim",
  lazy = false,
  opts = {
    registry_cache = { refresh = false },
    ui = {
      icons = {
        package_installed = "✓",
        package_pending = "➜",
        package_uninstalled = "✗",
      },
    },
  },
}
