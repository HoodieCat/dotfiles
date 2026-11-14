require('mason').setup{}
local servers = {
	clangd = {},
	pyright = {},
	lua_ls = {},
	stylua ={},
}

local ensure_installed = vim.tbl_keys(servers or {})
require('mason-lspconfig').setup{
	automatic_enable = false,
	ensure_installed = ensure_installed,
}

for name,server in pairs(servers) do
	server.capabilities = require("blink.cmp").get_lsp_capabilities()
	vim.lsp.config(name,server)
	vim.lsp.enable(name)
end
