local integration_navic = function()
  if require('nvim-navic').is_available() then
    return require('nvim-navic').get_location()
  end
end

require('lualine').setup({
  options = {
    theme = 'catppuccin-mocha',
  },
  sections = {
    lualine_c = {
      {
        integration_navic,
        cond = function()
          return require('nvim-navic').is_available()
        end,
      },
    },
    lualine_x = {},
  },
  extensions = {
    'aerial',
    'fzf',
    'toggleterm',
    'oil',
  },
})
