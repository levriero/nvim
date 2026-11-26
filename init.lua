require("config.options")
require("config.mappings")
require("config.filetypes")
require("config.diagnostics")
require("config.autocommands")

if require("config.plugins") then
  require("config.lsp")
end
