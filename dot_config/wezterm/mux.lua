local utils = require('utils')
local wezterm = require('wezterm')
local act = wezterm.action
local mux = wezterm.mux

local M = {}

local is_windows = wezterm.target_triple:find('windows') ~= nil
local LOCAL_DOMAIN = 'local'
local UNIX_DOMAIN = 'unix'
local UNIX_DEFAULT_WORKSPACE = 'unix'
local WSL_MUX_DOMAIN = 'wsl:archlinux'
local WSL_DEFAULT_WORKSPACE = 'wsl'
local MUX_SERVER = is_windows and (wezterm.executable_dir .. '/wezterm-mux-server.exe') or '/usr/bin/wezterm-mux-server'

local function find_workspace_in_domain(domain_name)
  for _, win in ipairs(mux.all_windows()) do
    local active_pane = win:active_pane()
    if active_pane and active_pane:get_domain_name() == domain_name then
      return win:get_workspace()
    end
  end
  return nil
end

local function attach_or_start_domain(window, pane, domain_name, default_workspace, target_workspace)
  local domain = mux.get_domain(domain_name)
  if not domain then
    wezterm.log_error('Domain not configured: ' .. domain_name)
    return
  end

  if domain:state() ~= 'Attached' then
    domain:attach()
  end

  if target_workspace and target_workspace ~= '' then
    window:perform_action(
      act.SwitchToWorkspace({
        name = target_workspace,
        spawn = { domain = { DomainName = domain_name } },
      }),
      pane
    )
    return
  end

  if domain:has_any_panes() then
    local existing_ws = find_workspace_in_domain(domain_name)
    if existing_ws then
      window:perform_action(act.SwitchToWorkspace({ name = existing_ws }), pane)
      return
    end
  end

  window:perform_action(
    act.SwitchToWorkspace({
      name = default_workspace,
      spawn = { domain = { DomainName = domain_name } },
    }),
    pane
  )
end

local function attach_or_start_unix(window, pane, target_workspace)
  attach_or_start_domain(window, pane, UNIX_DOMAIN, UNIX_DEFAULT_WORKSPACE, target_workspace)
end

local function detach_current_or_unix(window, pane)
  local domain_name = pane and pane:get_domain_name() or LOCAL_DOMAIN
  if domain_name ~= LOCAL_DOMAIN then
    window:perform_action(act.DetachDomain('CurrentPaneDomain'), pane)
  else
    local unix_domain = mux.get_domain(UNIX_DOMAIN)
    if unix_domain and unix_domain:state() == 'Attached' then
      unix_domain:detach()
    end
  end
end

local function show_workspace_switcher(window, pane)
  local active_ws = window:active_workspace()
  local ws_domains = {}

  for _, win in ipairs(mux.all_windows()) do
    local ws = win:get_workspace()
    local active_pane = win:active_pane()
    local dname = active_pane and active_pane:get_domain_name() or LOCAL_DOMAIN
    ws_domains[ws] = ws_domains[ws] or {}
    ws_domains[ws][dname] = true
  end

  local choices = {}
  for _, ws in ipairs(mux.get_workspace_names()) do
    local domains = {}
    if ws_domains[ws] then
      for dname, _ in pairs(ws_domains[ws]) do
        table.insert(domains, dname)
      end
      table.sort(domains)
    end
    local domain_tag = #domains > 0 and table.concat(domains, ',') or LOCAL_DOMAIN
    local is_mux_tag = domain_tag:find(UNIX_DOMAIN, 1, true) or domain_tag:find(WSL_MUX_DOMAIN, 1, true)
    local color = is_mux_tag and 'Fuchsia' or 'Blue'
    local suffix = ws == active_ws and ' (current)' or ''

    table.insert(choices, {
      id = ws,
      label = wezterm.format({
        { Foreground = { AnsiColor = color } },
        { Text = '[' .. domain_tag .. '] ' },
        { Foreground = { AnsiColor = 'White' } },
        { Text = ws },
        { Foreground = { AnsiColor = 'Grey' } },
        { Text = suffix },
      }),
    })
  end

  local wsl_domain = mux.get_domain(WSL_MUX_DOMAIN)
  if wsl_domain and wsl_domain:state() ~= 'Attached' then
    table.insert(choices, {
      id = '__attach_wsl__',
      label = wezterm.format({
        { Foreground = { AnsiColor = 'Fuchsia' } },
        { Text = '[' .. WSL_MUX_DOMAIN .. '] ' },
        { Foreground = { AnsiColor = 'Yellow' } },
        { Text = 'Start / Attach WSL mux server' },
      }),
    })
  end

  local unix_domain = mux.get_domain(UNIX_DOMAIN)
  if unix_domain and unix_domain:state() ~= 'Attached' then
    table.insert(choices, {
      id = '__attach_unix__',
      label = wezterm.format({
        { Foreground = { AnsiColor = 'Fuchsia' } },
        { Text = '[unix] ' },
        { Foreground = { AnsiColor = 'Yellow' } },
        { Text = 'Start / Attach mux server' },
      }),
    })
  end

  window:perform_action(
    act.InputSelector({
      title = 'Workspaces (local / wsl / unix)',
      fuzzy = true,
      choices = choices,
      action = wezterm.action_callback(function(win, p, id)
        if not id then
          return
        end
        if id == '__attach_wsl__' then
          attach_or_start_domain(win, p, WSL_MUX_DOMAIN, WSL_DEFAULT_WORKSPACE)
        elseif id == '__attach_unix__' then
          attach_or_start_unix(win, p)
        else
          win:perform_action(act.SwitchToWorkspace({ name = id }), p)
        end
      end),
    }),
    pane
  )
end

local function prompt_new_workspace(domain_name)
  return wezterm.action_callback(function(window, pane)
    local target_domain = domain_name or (pane and pane:get_domain_name()) or LOCAL_DOMAIN
    local color = target_domain == UNIX_DOMAIN and 'Fuchsia' or 'Blue'
    window:perform_action(
      act.PromptInputLine({
        description = wezterm.format({
          { Attribute = { Intensity = 'Bold' } },
          { Foreground = { AnsiColor = color } },
          { Text = string.format('New workspace [%s]: ', target_domain) },
        }),
        action = wezterm.action_callback(function(win, p, line)
          if not line or line == '' then
            return
          end
          if target_domain == UNIX_DOMAIN then
            attach_or_start_unix(win, p, line)
          elseif target_domain == WSL_MUX_DOMAIN then
            attach_or_start_domain(win, p, WSL_MUX_DOMAIN, WSL_DEFAULT_WORKSPACE, line)
          else
            win:perform_action(
              act.SwitchToWorkspace({
                name = line,
                spawn = { domain = { DomainName = target_domain } },
              }),
              p
            )
          end
        end),
      }),
      pane
    )
  end)
end

local function prompt_rename_workspace(window, pane)
  window:perform_action(
    act.PromptInputLine({
      description = wezterm.format({
        { Attribute = { Intensity = 'Bold' } },
        { Foreground = { AnsiColor = 'Fuchsia' } },
        { Text = 'Rename workspace to: ' },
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
  -- On Windows, start directly in the in-process `local` domain (no mux server)
  -- and disable WezTerm's Unix SSH_AUTH_SOCK proxy so native Windows ssh-agent works.
  if is_windows then
    config.default_domain = LOCAL_DOMAIN
    config.mux_enable_ssh_agent = false
  end

  -- Keep the persistent `unix` mux domain available, but never auto-connect on startup.
  -- Use `append_list` so domains registered earlier (e.g. `wsl:archlinux` in wsl.lua) are preserved.
  utils.append_list(config, 'unix_domains', {
    {
      name = UNIX_DOMAIN,
      connect_automatically = false,
      serve_command = { MUX_SERVER, '--daemonize' },
    },
  })

  -- Show current domain and workspace on the right of the tab bar.
  wezterm.on('update-right-status', function(window, pane)
    local domain_name = pane and pane:get_domain_name() or LOCAL_DOMAIN
    local is_mux = domain_name == UNIX_DOMAIN or domain_name == WSL_MUX_DOMAIN
    local domain_color = is_mux and 'Fuchsia' or 'Blue'
    window:set_right_status(wezterm.format({
      { Foreground = { AnsiColor = domain_color } },
      { Text = ' [' .. domain_name .. '] ' },
      { Foreground = { AnsiColor = 'White' } },
      { Text = window:active_workspace() .. ' ' },
    }))
  end)

  utils.append_list(config, 'keys', {
    -- Workspace switcher across both `local` and `unix` domains
    { key = 'w', mods = 'LEADER', action = wezterm.action_callback(show_workspace_switcher) },
    -- Create workspace in current domain / explicitly in local / explicitly in unix
    { key = 'W', mods = 'LEADER|SHIFT', action = prompt_new_workspace(nil) },
    { key = 'L', mods = 'LEADER|SHIFT', action = prompt_new_workspace(LOCAL_DOMAIN) },
    { key = 'U', mods = 'LEADER|SHIFT', action = prompt_new_workspace(UNIX_DOMAIN) },
    { key = 'R', mods = 'LEADER|SHIFT', action = wezterm.action_callback(prompt_rename_workspace) },
    { key = ',', mods = 'LEADER', action = act.SwitchWorkspaceRelative(-1) },
    { key = '.', mods = 'LEADER', action = act.SwitchWorkspaceRelative(1) },

    -- Start/Attach or Detach the `unix` mux server at runtime
    {
      key = 'A',
      mods = 'LEADER|SHIFT',
      action = wezterm.action_callback(function(win, pane)
        attach_or_start_unix(win, pane)
      end),
    },
    { key = 'D', mods = 'LEADER|SHIFT', action = wezterm.action_callback(detach_current_or_unix) },

    -- Pane conveniences
    { key = 'z', mods = 'LEADER', action = act.TogglePaneZoomState },
    { key = 'x', mods = 'LEADER|SHIFT', action = act.CloseCurrentPane({ confirm = false }) },
  })
end

return M
