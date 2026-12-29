local M = {}
local wezterm = require('wezterm')

function M.apply_to_config(config)
  config.font = wezterm.font({
    family = 'Agave Nerd Font',
    weight = 'Bold',
  })
  config.audible_bell = 'Disabled'
  config.colors = { split = '#f5c2e7' }
  config.font_size = 18
  config.window_decorations = 'RESIZE'
  config.color_scheme = 'Tokyo Night Moon'
  config.default_cursor_style = 'BlinkingBlock'
  config.adjust_window_size_when_changing_font_size = false
  config.hide_tab_bar_if_only_one_tab = true
end

return M
