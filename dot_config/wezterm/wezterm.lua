local wezterm = require('wezterm')
local config = wezterm.config_builder()

require('appearance').apply_to_config(config)
config.enable_kitty_keyboard = true
if string.find(wezterm.target_triple, 'windows') then
  config.default_prog = { 'pwsh', '-Nologo' }
else
  config.default_prog = { '/bin/zsh', '-l' }
end

--keybindings
local act = wezterm.action
require('keymap').apply_to_config(config)

config.key_tables = {
  resize_pane = {
    { key = 'h', action = act.AdjustPaneSize({ 'Left', 1 }) },
    { key = 'l', action = act.AdjustPaneSize({ 'Right', 1 }) },
    { key = 'k', action = act.AdjustPaneSize({ 'Up', 1 }) },
    { key = 'j', action = act.AdjustPaneSize({ 'Down', 1 }) },
    { key = 'Escape', action = 'PopKeyTable' },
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
