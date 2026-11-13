require("catppuccin").setup({
	integrations = {
		aerial = true,
		gitsigns = true,
		cmp = true,
		mini = {
			enabled = true,
			indentscope_color = "",
		}
	}
})
vim.cmd.colorscheme"catppuccin-mocha"
