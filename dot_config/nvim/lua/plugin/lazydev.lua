vim.api.nvim_create_autocmd('FileType',{
	pattern = "lua",
	callback = function()
		require('lazydev').setup{
			library = {
				{ path = "${3rd}/luv/library", words = {"vim%.uv"}},
				{ path = "wezterm-types", mods = { "wezterm"}},
			},
		}
	end
})
