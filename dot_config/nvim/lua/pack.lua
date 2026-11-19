local gh = function(var)
  return 'https://github.com/' .. var
end
vim.pack.add({
  { src = gh('tpope/vim-surround') },
  { src = gh('tpope/vim-repeat') },
  { src = gh('akinsho/toggleterm.nvim'), name = 'toggleterm' },
  { src = gh('stevearc/aerial.nvim'), name = 'aerial' },
  { src = gh('nvim-mini/mini.nvim'), name = 'mini' },
  { src = gh('catppuccin/nvim'), name = 'catppuccin' },
  { src = gh('MeanderingProgrammer/render-markdown.nvim'), name = 'md-preview' },
  { src = gh('nvim-treesitter/nvim-treesitter'), name = 'nvim-treesitter' },
  { src = gh('catgoose/nvim-colorizer.lua'), name = 'colorizer' },
  { src = gh('folke/flash.nvim'), name = 'flash' },
  { src = gh('ibhagwan/fzf-lua') },
  { src = gh('nvim-lualine/lualine.nvim') },
  { src = gh('stevearc/oil.nvim') },
  { src = gh('lewis6991/gitsigns.nvim') },
  { src = gh('j-hui/fidget.nvim') },
  { src = gh('neovim/nvim-lspconfig') },
  { src = gh('mason-org/mason.nvim') },
  { src = gh('mason-org/mason-lspconfig.nvim') },
  { src = gh('folke/lazydev.nvim') },
  { src = gh('DrKJeff16/wezterm-types') },
  { src = gh('rafamadriz/friendly-snippets') },
  { src = gh('saghen/blink.cmp'), version = vim.version.range('1.*') },
  { src = gh('smiteshP/nvim-navic') },
  { src = gh('stevearc/conform.nvim') },
  { src = gh('MunifTanjim/nui.nvim') },
  { src = gh('folke/noice.nvim') },
  { src = gh('rcarriga/nvim-notify') },
  { src = gh('keaising/im-select.nvim') },
})

require('colorizer').setup({})
require('oil').setup({
  default_file_explorer = true,
})
require('fidget').setup({})
require('plugin.catppuccin')
require('plugin.aerial')
require('plugin.treesitter')
require('plugin.fzf')
require('plugin.mini')
require('plugin.lualine')
require('plugin.gitsigns')
require('plugin.blink')
require('plugin.lsp')
require('plugin.lazydev')
require('plugin.blink')
require('plugin.navic')
require('plugin.conform')
require('plugin.noice')
require('im_select').setup({})
require('flash').setup({})
require('notify').setup({
  stages = 'no_animation',
  merge_duplicates = true,
})
require('plugin/toggleterm')
