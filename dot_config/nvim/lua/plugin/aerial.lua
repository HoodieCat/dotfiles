require("aerial").setup({
	layout = {
		default_direction = "prefer_left",
	},
	on_attach = function(bufnr)
		vim.keymap.set('n', '<leader>a', '<cmd>AerialToggle<CR>', { buffer = bufnr, desc = 'Aerial toggle' })
		vim.keymap.set('n', '<M-p>', '<cmd>AerialPrev<CR>', { buffer = bufnr, desc = 'Aerial prev' })
		vim.keymap.set('n', '<M-n>', '<cmd>AerialNext<CR>', { buffer = bufnr, desc = 'Aerial next' })
	end,
})
