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
	{ src = gh"stevearc/oil.nvim"},
	{ src = gh"lewis6991/gitsigns.nvim"}
}

require("plugin.catppuccin")
require('plugin.aerial')
require("colorizer").setup()
require('plugin.treesitter')
require('plugin.fzf')
require('plugin.mini')
require('plugin.lualine')
require('oil').setup()
require('plugin.gitsigns')
