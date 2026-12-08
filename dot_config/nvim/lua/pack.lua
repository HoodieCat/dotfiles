local gh = function(var)
  return 'https://github.com/' .. var
end
vim.pack.add({
  { src = gh('tpope/vim-surround') },
  { src = gh('tpope/vim-repeat') },
  { src = gh('nvim-lua/plenary.nvim') },
  { src = gh('akinsho/toggleterm.nvim'), name = 'toggleterm' },
  { src = gh('stevearc/aerial.nvim'), name = 'aerial' },
  { src = gh('nvim-mini/mini.nvim'), name = 'mini' },
  { src = gh('catppuccin/nvim'), name = 'catppuccin' },
  { src = gh('nvim-treesitter/nvim-treesitter'), name = 'nvim-treesitter' },
  { src = gh('nvim-treesitter/nvim-treesitter-textobjects') },
  { src = gh('catgoose/nvim-colorizer.lua'), name = 'colorizer' },
  { src = gh('folke/flash.nvim'), name = 'flash' },
  { src = gh('ibhagwan/fzf-lua') },
  { src = gh('nvim-lualine/lualine.nvim') },
  { src = gh('stevearc/oil.nvim') },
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
  { src = gh('MeanderingProgrammer/render-markdown.nvim') },
  { src = gh('kawre/leetcode.nvim') },
})

vim.system({ 'git', 'symbolic-ref', '-q', 'HEAD' }, { text = true }, function(out)
  if out.code ~= 0 then
    return
  end
  vim.schedule(function()
    require('plugin.gitsigns')
  end)
end)
require('colorizer').setup({})
require('oil').setup({})
require('fidget').setup({})
require('plugin.catppuccin')
require('plugin.aerial')
require('plugin.treesitter')
require('plugin.fzf')
require('plugin.mini')
require('plugin.lualine')
require('plugin.blink')
require('plugin.lsp')
require('plugin.lazydev')
require('plugin.blink')
require('plugin.navic')
require('plugin.conform')
require('plugin.noice')
require('plugin.imselect')
require('flash').setup({})
require('notify').setup({
  stages = 'no_animation',
})
require('plugin/toggleterm')
require('plugin/markdownrender')
require('plugin/leetcode')
