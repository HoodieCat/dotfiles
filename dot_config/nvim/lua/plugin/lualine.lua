require("aerial").setup({
	layout = {
		default_direction = "prefer_left",
	},
	on_attach = function(bufnr)
		vim.keymap.set('n', '<leader>a', "<cmd>AerialToggle<CR>")
		vim.keymap.set('n', '<M-p>', "<cmd>AerialPrev<CR>")
		vim.keymap.set('n', '<M-n>', "<cmd>AerialNext<CR>")
end})

