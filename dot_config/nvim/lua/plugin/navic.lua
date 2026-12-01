local ok, navic = pcall(require, 'nvim-navic')
if ok then
  navic.setup({
    highlight = true,
    lsp = {
      auto_attach = true,
      preference = {
        'lua_ls',
        'stylua',
      },
    },
  })
end
