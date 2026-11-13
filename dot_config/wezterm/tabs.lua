return function(wezterm, config)
  config.use_fancy_tab_bar = false
  config.tab_max_width = 25
  config.hide_tab_bar_if_only_one_tab = true
	config.show_tabs_in_tab_bar = true
	config.show_new_tab_button_in_tab_bar= false
  config.window_padding = {
    top = 5,
    right = 0,
    left = 5,
    bottom = 0,
  }

  -- `format-window-title` only feeds the OS window title bar, which does not
  -- exist with window_decorations = 'RESIZE'. The visible strip is the tab bar,
  -- so mirror the zoom indicator (and tab index) here.
  wezterm.on('format-tab-title', function(tab, tabs, panes, config, hover, max_width)
    local index = ''
    if #tabs > 1 then
      index = string.format('[%d/%d] ', tab.tab_index + 1, #tabs)
    end

    local zoomed = ''
    if tab.active_pane.is_zoomed then
      zoomed = '[Z] '
    end

    return index .. zoomed .. tab.active_pane.title
  end)
end
