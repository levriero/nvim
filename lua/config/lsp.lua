local capabilities = vim.lsp.protocol.make_client_capabilities()
local ok, blink = pcall(require, "blink.cmp")
if ok then
  capabilities = blink.get_lsp_capabilities(capabilities)
end
vim.lsp.config("*", { capabilities = capabilities })

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("my.lsp", { clear = true }),
  callback = function(args)
    local bufnr = args.buf
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client.name == "ruff" then
      client.server_capabilities.hoverProvider = false
    end

    -- Formatting is explicit through Conform; keep gq's built-in text wrapping.
    vim.bo[bufnr].formatexpr = ""
    local map = function(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buf = bufnr, desc = desc })
    end
    local navigation = function(lhs, method, action, desc)
      map(lhs, function()
        if #vim.lsp.get_clients({ bufnr = bufnr, method = method }) > 0 then
          action()
        else
          vim.cmd.normal({ lhs, bang = true })
        end
      end, desc)
    end
    navigation("gd", "textDocument/definition", vim.lsp.buf.definition, "go to definition")
    navigation("gD", "textDocument/declaration", vim.lsp.buf.declaration, "go to declaration")
    map("<leader>wa", vim.lsp.buf.add_workspace_folder, "add workspace folder")
    map("<leader>wr", vim.lsp.buf.remove_workspace_folder, "remove workspace folder")
    map("<leader>wl", function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, "list workspace folders")
  end,
})

for _, name in ipairs({ "lua_ls", "bashls", "terraformls", "tofu_ls", "basedpyright", "ruff" }) do
  local config = vim.lsp.config[name]
  if config and type(config.cmd) == "table" and vim.fn.executable(config.cmd[1]) == 1 then
    vim.lsp.enable(name)
  end
end

if vim.fn.executable("node") == 1 then
  local root_dir = vim.lsp.config.ts_ls.root_dir
  vim.lsp.config("ts_ls", {
    root_dir = function(bufnr, on_dir)
      root_dir(bufnr, function(root)
        local server = vim.fs.joinpath(root, "node_modules/.bin/typescript-language-server")
        if vim.fn.executable(server) == 1 or vim.fn.executable("typescript-language-server") == 1 then
          on_dir(root)
        end
      end)
    end,
  })
  vim.lsp.enable("ts_ls")
end

local bundle = vim.fn.exepath("bundle")
local system_bundle = vim.fn.has("macunix") == 1 and bundle == "/usr/bin/bundle"
if bundle ~= "" and not system_bundle then
  vim.lsp.enable("ruby_lsp")
end
