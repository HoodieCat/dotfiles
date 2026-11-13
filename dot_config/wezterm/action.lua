local function hello(win, pane)
	wezterm.log_info("Hello Wezterm!")
	Wezterm.log_info("Current Pane: " .. pane:pane_id())
end

return{
	keys = {
		{
			key = 'h',
			mods = 'LEADER',
			action = wezterm.action_callback(hello),
		}
	}
}
