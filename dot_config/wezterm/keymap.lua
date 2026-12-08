local wezterm = require('wezterm')
local M = {}
function M.apply_to_config(config)
  config.leader = { key = ';', mods = 'CTRL', timeout_milliseconds = 1000 }
  config.keys = {
    ---## shims the gap on opencode 'nextline'
    { key = 'Enter', mods = 'SHIFT', action = wezterm.action.SendKey({ key = 'j', mods = 'CTRL' }) },
    --lauch bottom horizontally
    {
      key = 'b',
      mods = 'LEADER',
      action = wezterm.action.SplitHorizontal({ domain = 'CurrentPaneDomain', args = { 'btm' } }),
    },
    { key = 'd', mods = 'LEADER', action = wezterm.action.ShowDebugOverlay },
    { key = 'p', mods = 'LEADER', action = wezterm.action.ActivateCopyMode },
    { key = 't', mods = 'LEADER', action = wezterm.action.SpawnTab('CurrentPaneDomain') },
    { key = 'f', mods = 'LEADER', action = wezterm.action.ToggleFullScreen },
    { key = 'm', mods = 'LEADER', action = wezterm.action.ShowTabNavigator },
    { key = 'n', mods = 'LEADER', action = wezterm.action.SpawnWindow },
    { key = 's', mods = 'LEADER', action = wezterm.action.SplitVertical({ domain = 'CurrentPaneDomain' }) },
    { key = 'v', mods = 'LEADER', action = wezterm.action.SplitHorizontal({ domain = 'CurrentPaneDomain' }) },
    { key = 'h', mods = 'LEADER', action = wezterm.action.ActivatePaneDirection('Left') },
    { key = 'l', mods = 'LEADER', action = wezterm.action.ActivatePaneDirection('Right') },
    { key = 'k', mods = 'LEADER', action = wezterm.action.ActivatePaneDirection('Up') },
    { key = 'j', mods = 'LEADER', action = wezterm.action.ActivatePaneDirection('Down') },
    { key = 'z', mods = 'CTRL|ALT', action = wezterm.action.TogglePaneZoomState },
    { key = 'PageUp', mods = 'SHIFT', action = wezterm.action.ScrollByPage(-0.45) },
    { key = 'PageDown', mods = 'SHIFT', action = wezterm.action.ScrollByPage(0.45) },
    { key = 'c', mods = 'CTRL|ALT', action = wezterm.action.CloseCurrentTab({ confirm = true }) },
    { key = 't', mods = 'CTRL|ALT', action = wezterm.action.SpawnTab({ DomainName = 'wsl:archlinux' }) },
    {
      key = 'r',
      mods = 'LEADER',
      action = wezterm.action.ActivateKeyTable({ name = 'resize_pane', one_shot = false }),
    },
    {
      key = 'v',
      mods = 'CTRL|ALT',
      action = wezterm.action.EmitEvent('trigger-vim-with-scrollback'),
    },
    {
      key = 'x',
      mods = 'LEADER',
      action = wezterm.action_callback(function(win, pane)
        local tab = pane:tab()
        if tab then
          local panes = tab:panes()
          if #panes == 1 then
            win:perform_action(wezterm.action.CloseCurrentTab({ confirm = true }), pane)
          else
            win:perform_action(wezterm.action.CloseCurrentPane({ confirm = true }), pane)
          end
        end
      end),
    },
  }
end
return M
