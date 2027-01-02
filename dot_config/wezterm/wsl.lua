local wezterm = require('wezterm')
local M = {}

-- Expose the Arch Linux WSL distribution as a WezTerm domain.
-- `wezterm connect wsl:archlinux` (or the launcher) opens it.
function M.apply_to_config(config)
  local domains = wezterm.default_wsl_domains() or {}

  for _, domain in ipairs(domains) do
    if domain.distribution == 'archlinux' then
      domain.name = 'wsl:archlinux'
      domain.default_cwd = '/home/lijie'
      -- The global default_prog is pwsh (a Windows path); override it so
      -- panes in this domain start the WSL login shell instead.
      domain.default_prog = { '/bin/zsh', '-l' }
    end
  end

  config.wsl_domains = domains
end

return M
