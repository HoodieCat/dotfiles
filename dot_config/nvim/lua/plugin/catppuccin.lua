require('catppuccin').setup({
  flavour = 'mocha',
  integrations = {
    aerial = true,
    navic = {
      enabled = true,
      custom_bg = 'NONE',
    },
    blink_cmp = {
      style = 'bordered',
    },
    mason = true,
  },
})
vim.cmd.colorscheme('catppuccin-mocha')
vim.api.nvim_set_hl(0, 'WinSeparator', { fg = '#585b70', update = true })
