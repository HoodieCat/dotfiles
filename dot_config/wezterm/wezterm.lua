local wezterm = require('wezterm')
local config = wezterm.config_builder()
--appearance
config.font = wezterm.font({
  family = 'Agave Nerd Font',
  weight = 'Bold',
})
config.audible_bell = 'Disabled'
config.colors = {
  split = '#f5c2e7',
}
config.font_size = 18
-- config.window_decorations = 'RESIZE'
config.window_decorations = 'RESIZE'
config.color_scheme = 'Catppuccin Mocha'
config.default_cursor_style = 'BlinkingBlock'
config.adjust_window_size_when_changing_font_size = false
config.hide_tab_bar_if_only_one_tab = true

-- shell launch
if string.find(wezterm.target_triple, 'windows') then
  config.default_prog = { 'pwsh', '-Nologo' }
end

--keybindings
local act = wezterm.action
config.leader = { key = ';', mods = 'CTRL', timeout_milliseconds = 1000 }
config.keys = {
  --config for input opencode nextline
  { key = 'Enter', mods = 'SHIFT', action = act.SendKey({ key = 'j', mods = 'CTRL' }) },
  { key = 'b', mods = 'LEADER', action = act.SplitHorizontal({ args = { 'btm' } }) },
  { key = 'd', mods = 'LEADER', action = act.ShowDebugOverlay },
  { key = 'p', mods = 'LEADER', action = act.ActivateCopyMode },
  { key = 't', mods = 'LEADER', action = act.SpawnTab('CurrentPaneDomain') },
  { key = 'f', mods = 'LEADER', action = act.ToggleFullScreen },
  { key = 'm', mods = 'LEADER', action = act.ShowTabNavigator },
  { key = 'n', mods = 'LEADER', action = act.SpawnWindow },
  { key = 's', mods = 'LEADER', action = act.SplitVertical({ domain = 'CurrentPaneDomain' }) },
  { key = 'v', mods = 'LEADER', action = act.SplitHorizontal({ domain = 'CurrentPaneDomain' }) },
  { key = 'h', mods = 'LEADER', action = act.ActivatePaneDirection('Left') },
  { key = 'l', mods = 'LEADER', action = act.ActivatePaneDirection('Right') },
  { key = 'k', mods = 'LEADER', action = act.ActivatePaneDirection('Up') },
  { key = 'j', mods = 'LEADER', action = act.ActivatePaneDirection('Down') },
  { key = 'z', mods = 'CTRL|ALT', action = act.TogglePaneZoomState },
  { key = 'r', mods = 'CTRL|ALT', action = act.RotatePanes('Clockwise') },
  -- { key = 'w', mods = 'CTRL|ALT', action = act.CloseCurrentTab({ confirm = true }) },
  { key = 't', mods = 'CTRL|ALT', action = act.SpawnTab({ DomainName = 'wsl:archlinux' }) },
  {
    key = 'r',
    mods = 'LEADER',
    action = act.ActivateKeyTable({ name = 'resize_pane', one_shot = false }),
  },
  {
    key = 'v',
    mods = 'CTRL|ALT',
    action = act.EmitEvent('trigger-vim-with-scrollback'),
  },
  {
    key = 'x',
    mods = 'LEADER',
    action = wezterm.action_callback(function(win, pane)
      local tab = pane:tab()
      if tab then
        local panes = tab:panes()
        if #panes == 1 then
          win:perform_action(act.CloseCurrentTab({ confirm = true }), pane)
        else
          win:perform_action(act.CloseCurrentPane({ confirm = true }), pane)
        end
      end
    end),
  },
}

config.key_tables = {
  resize_pane = {
    { key = 'h', action = act.AdjustPaneSize({ 'Left', 1 }) },
    { key = 'l', action = act.AdjustPaneSize({ 'Right', 1 }) },
    { key = 'k', action = act.AdjustPaneSize({ 'Up', 1 }) },
    { key = 'j', action = act.AdjustPaneSize({ 'Down', 1 }) },
    { key = 'Escape', action = 'PopKeyTable' },
    { key = 'q', action = 'PopKeyTable' },
  },
}

require('tabs')(wezterm, config)
require('window')(wezterm, config)
require('wsl').apply_to_config(config)
require('mux').apply_to_config(config)
-- require('action')(wezterm, config)
local io = require('io')
local os = require('os')

wezterm.on('trigger-vim-with-scrollback', function(window, pane)
  wezterm.log_info('trigger-vim-with-scrollback fired!')
  local text = pane:get_lines_as_text(pane:get_dimensions().scrollback_rows)
  local name = os.tmpname()
  local f = io.open(name, 'w+')
  if f then
    f:write(text)
    f:flush()
    f:close()
  end

  -- Open a new window running vim and tell it to open the file
  window:perform_action(
    act.SpawnCommandInNewWindow({
      args = { 'nvim', name },
    }),
    pane
  )
  wezterm.sleep_ms(1000)
  os.remove(name)
end)
return config
