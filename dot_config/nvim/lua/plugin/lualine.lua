local navic = {
  'navic',
  color_correction = 'dynamic',
  navic_opts = {
    depth_limit = 4,
    depth_limit_indicator = '…',
    click = true,
  },
}

require('lualine').setup({
  options = {
    theme = 'catppuccin-mocha',
    disabled_filetypes = {
      winbar = {
        'oil',
        'toggleterm',
        'fzf',
        'help',
        'man',
        'qf',
        'noice',
        'notify',
        'mason',
        'alpha',
      },
    },
  },
  sections = {
    lualine_a = { 'mode' },
    lualine_b = { 'branch', 'diff', 'diagnostics' },
    lualine_y = {},
  },
  winbar = {
    lualine_a = {},
    lualine_b = {},
    lualine_c = { navic },
    lualine_x = { 'lsp_status' },
    lualine_y = {},
    lualine_z = {},
  },
  inactive_winbar = {
    lualine_a = {
      {
        'filename',
        path = 1,
      },
    },
    lualine_b = {},
    lualine_c = {},
    lualine_x = {},
    lualine_y = {},
    lualine_z = {},
  },
  extensions = {
    'aerial',
    'fzf',
    'toggleterm',
    'oil',
  },
})
