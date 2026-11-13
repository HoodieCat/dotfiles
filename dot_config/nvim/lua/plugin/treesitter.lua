require("nvim-treesitter").install{ "markdown", "python", "javascript", "c", "cpp", "lua"}
local function treesitter_attach(bufnr, arg)
end
vim.api.nvim_create_autocmd("FileType",{
	pattern = {"lua", "c", "cpp", "python"},
	callback = function(args)
		vim.treesitter.start(args.buf)
		vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
		vim.wo[0][0].foldmethod = 'expr'
		vim.wo[0][0].foldlevel = 99
	end
})
