-- Static blink.cmp capabilities so blink.cmp (and its Rust fuzzy DLL) can stay lazy until InsertEnter.
local blink_capabilities = {
  textDocument = {
    completion = {
      completionItem = {
        commitCharactersSupport = false,
        deprecatedSupport = true,
        documentationFormat = { 'markdown', 'plaintext' },
        insertReplaceSupport = true,
        insertTextModeSupport = { valueSet = { 1 } },
        labelDetailsSupport = true,
        preselectSupport = false,
        resolveSupport = {
          properties = { 'documentation', 'detail', 'additionalTextEdits', 'command', 'data' },
        },
        snippetSupport = true,
        tagSupport = { valueSet = { 1 } },
      },
      completionList = {
        itemDefaults = { 'commitCharacters', 'editRange', 'insertTextFormat', 'insertTextMode', 'data' },
      },
      contextSupport = true,
      insertTextMode = 1,
    },
  },
}

local servers = {
  clangd = {},
  pyright = {},
  lua_ls = {},
}

for name, server in pairs(servers) do
  server.capabilities = blink_capabilities
  vim.lsp.config(name, server)
  vim.lsp.enable(name)
end
