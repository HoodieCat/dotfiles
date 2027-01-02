local utils = require('utils')
local wezterm = require('wezterm')
local M = {}

local is_windows = wezterm.target_triple:find('windows') ~= nil

-- Expose the Arch Linux WSL distribution as a Unix mux domain (`wsl:archlinux`)
-- bridged via `wezterm cli --prefer-mux proxy` to bypass Windows ConPTY.
-- `wezterm connect wsl:archlinux` (or Ctrl+Alt+T) opens it.
function M.apply_to_config(config)
  if not is_windows then
    return
  end

  utils.append_list(config, 'unix_domains', {
    {
      name = 'wsl:archlinux',
      connect_automatically = false,
      proxy_command = {
        'wsl.exe',
        '-d',
        'archlinux',
        '--cd',
        '/home/lijie',
        '--exec',
        '/usr/bin/wezterm',
        'cli',
        '--prefer-mux',
        'proxy',
      },
    },
  })

  local domains = wezterm.default_wsl_domains() or {}

  for _, domain in ipairs(domains) do
    if domain.distribution == 'archlinux' then
      -- Rename the legacy ConPTY WslDomain so `wsl:archlinux` resolves to the Unix mux domain above.
      domain.name = 'wsl-conpty:archlinux'
      domain.default_cwd = '/home/lijie'
      domain.default_prog = { '/bin/zsh', '-l' }
    end
  end

  config.wsl_domains = domains
end

return M
