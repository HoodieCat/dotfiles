local utils = require('utils')
local wezterm = require('wezterm')
local act = wezterm.action
local mux = wezterm.mux

local M = {}

-- One persistent Windows mux server == one tmux server.
-- It lives next to wezterm.exe and listens on WezTerm's default socket
-- (%USERPROFILE%\.local\share\wezterm\sock).
local DOMAIN = 'unix'
local MUX_SERVER = wezterm.executable_dir .. '/wezterm-mux-server.exe'

local function prompt_new_workspace(window, pane)
  window:perform_action(
    act.PromptInputLine({
      description = wezterm.format({
        { Attribute = { Intensity = 'Bold' } },
        { Foreground = { AnsiColor = 'Fuchsia' } },
        { Text = 'New session name: ' },
      }),
      action = wezterm.action_callback(function(win, p, line)
        if line and line ~= '' then
          win:perform_action(act.SwitchToWorkspace({ name = line }), p)
        end
      end),
    }),
    pane
  )
end

local function prompt_rename_workspace(window, pane)
  window:perform_action(
    act.PromptInputLine({
      description = wezterm.format({
        { Attribute = { Intensity = 'Bold' } },
        { Foreground = { AnsiColor = 'Fuchsia' } },
        { Text = 'Rename session to: ' },
      }),
      action = wezterm.action_callback(function(_, _, line)
        if line and line ~= '' then
          mux.rename_workspace(mux.get_active_workspace(), line)
        end
      end),
    }),
    pane
  )
end

function M.apply_to_config(config)
  config.unix_domains = {
    {
      name = DOMAIN,
      -- Started on demand the first time a GUI attaches.
      serve_command = { MUX_SERVER, '--daemonize' },
    },
  }

  -- Like `tmux attach`: every new GUI attaches to the persistent server
  -- instead of creating a throw-away local domain.
  config.default_gui_startup_args = { 'connect', DOMAIN }

  -- tmux-style "status line": workspace name on the right of the tab bar.
  wezterm.on('update-right-status', function(window, pane)
    window:set_right_status(wezterm.format({
      { Foreground = { AnsiColor = 'Fuchsia' } },
      { Text = ' ' .. window:active_workspace() .. ' ' },
    }))
  end)

  utils.append_list(config, 'keys', {
    {
      key = 'w',
      mods = 'LEADER',
      action = act.ShowLauncherArgs({ flags = 'FUZZY|WORKSPACES|DOMAINS', title = 'Sessions' }),
    },
    { key = 'W', mods = 'LEADER|SHIFT', action = wezterm.action_callback(prompt_new_workspace) },
    { key = 'R', mods = 'LEADER|SHIFT', action = wezterm.action_callback(prompt_rename_workspace) },
    { key = ',', mods = 'LEADER', action = act.SwitchWorkspaceRelative(-1) },
    { key = '.', mods = 'LEADER', action = act.SwitchWorkspaceRelative(1) },

    -- Detach / reattach (panes stay alive on the server) -------------------
    { key = 'D', mods = 'LEADER|SHIFT', action = act.DetachDomain('CurrentPaneDomain') },
    { key = 'A', mods = 'LEADER|SHIFT', action = act.AttachDomain(DOMAIN) },

    -- Pane conveniences ---------------------------------------------------
    { key = 'z', mods = 'LEADER', action = act.TogglePaneZoomState },
    { key = 'x', mods = 'LEADER|SHIFT', action = act.CloseCurrentPane({ confirm = false }) },
  })
end

return M
