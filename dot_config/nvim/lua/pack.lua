local gh = function(var)  return "https://github.com/" .. var end
vim.pack.add {
	{ src = gh"akinsho/toggleterm.nvim",  name = "toggleterm"},
	{ src = gh"stevearc/aerial.nvim", name = "aerial"},
	{ src = gh"nvim-mini/mini.nvim", name = "mini"},
	{ src = gh"catppuccin/nvim", name = "catppuccin" },
	{ src = gh"MeanderingProgrammer/render-markdown.nvim", name = "md-preview" },
	{ src = gh"nvim-treesitter/nvim-treesitter", name = "nvim-treesitter" },
	{ src = gh"catgoose/nvim-colorizer.lua", name = "colorizer" },
	{ src = gh"folke/flash.nvim", name = "flash" },
	{ src = gh"ibhagwan/fzf-lua"},
	{ src = gh"nvim-lualine/lualine.nvim"},
	{ src = gh"stevearc/oil.nvim"}
}

if pcall(require,"catppuccin") then
	require("catppuccin").setup({
		integrations = {
			aerial = true,
		}
	})
	vim.cmd.colorscheme"catppuccin-mocha"
end

if pcall(require,"aerial") then 
	require("aerial").setup({
		layout = {
			default_direction = "prefer_left",
		},
		on_attach = function(bufnr)
			vim.keymap.set('n', '<leader>a', "<cmd>AerialToggle<CR>")
			vim.keymap.set('n', '<M-p>', "<cmd>AerialPrev<CR>")
			vim.keymap.set('n', '<M-n>', "<cmd>AerialNext<CR>")
		end})
end

if pcall(require,"colorizer") then
	require("colorizer").setup()
end

-- tree-sitter specific config
if pcall(require,"nvim-treesitter") then
	require("nvim-treesitter").install{ "markdown", "python", "javascript", "c", "cpp", "lua"}
	require("ts")
end

if pcall(require,"flash") then
	vim.keymap.set({"n","x","o"}, "s", function() require("flash").jump() end, { desc = "Flash" } )
	vim.keymap.set({"n","x","o"}, "S", function() require("flash").treesitter() end, { desc = "Flash Treesitter" })
	vim.keymap.set("o", "r", function() require("flash").remote() end, { desc = "flash remote" })
	vim.keymap.set("c","<C-z>", function() require("flash").toggle() end, { desc = "Toggle flash search" })
end

if pcall(require,"fzf-lua") then
	require("fzf")
end

if pcall(require,"render-markdown") then
	vim.api.nvim_create_autocmd("FileType",
	{
		pattern = { "markdown"},
		callback = function(args)
			print('md loaded')
			require("render-markdown").setup{}
			vim.keymap.set("n","<leader>mt", require("render-markdown").toggle, { buffer = args.buf, desc = "markdown preview toggle"})
		end
	})
end

-- mini.nvim
require('mini')

if pcall(require,"lualine") then
	require('lualine').setup{
		options ={
			theme = 'catppuccin-mocha',
		},
		sections = {
			lualine_c = {},
			lualine_y = {}
		},
	
		extensions = {
			"aerial",
			"fzf",
			"toggleterm"
		}
}
end
-- require('oil')
