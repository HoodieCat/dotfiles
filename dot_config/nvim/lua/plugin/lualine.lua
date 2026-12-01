require('lualine').setup({
  options = {
    theme = 'catppuccin-mocha',
  },
  sections = {
    lualine_a = { 'filename ' },
    lualine_b = { 'branch', 'diff', 'diagnostics' },
    lualine_y = {},
  },
  extensions = {
    'aerial',
    'fzf',
    'toggleterm',
    'oil',
  },
})
