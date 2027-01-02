local gh = function(var)
  return 'https://github.com/' .. var
end

local M = {}

local loaded_plugs = {}
local loaded_groups = {}

M.loaded_plugs = loaded_plugs
M.loaded_groups = loaded_groups

local function packadd(names)
  if type(names) == 'string' then
    names = { names }
  end
  for _, name in ipairs(names) do
    if not loaded_plugs[name] then
      loaded_plugs[name] = true
      vim.cmd.packadd(name)
    end
  end
end

local function load_group(group, plugs, setup)
  if loaded_groups[group] then
    return
  end
  loaded_groups[group] = true
  packadd(plugs)
  if setup then
    setup()
  end
end

-- Ensure Mason-installed LSP servers & formatters are on PATH without loading mason.nvim at startup.
do
  local mason_bin = vim.fs.joinpath(vim.fn.stdpath('data'), 'mason', 'bin')
  if vim.fn.isdirectory(mason_bin) == 1 then
    local sep = vim.fn.has('win32') == 1 and ';' or ':'
    if not string.find(vim.env.PATH or '', mason_bin, 1, true) then
      vim.env.PATH = mason_bin .. sep .. (vim.env.PATH or '')
    end
  end
end

-- Only keep plugins essential for the very first frame eager.
local eager = {
  catppuccin = true,
  mini = true,
}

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
  { src = gh('lewis6991/gitsigns.nvim') },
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
}, {
  load = function(plug_data)
    local name = plug_data.spec.name
    if eager[name] then
      packadd(name)
    end
  end,
})

-- Eager setup (needed for first frame)
require('plugin.catppuccin')
require('plugin.mini')

-- On-demand loaders (exposed for keymaps.lua, autocmds.lua, plugin/*.lua)
function M.ensure_mason()
  load_group('mason', { 'mason.nvim', 'mason-lspconfig.nvim' }, function()
    require('mason').setup({})
    require('mason-lspconfig').setup({
      automatic_enable = false,
      ensure_installed = { 'clangd', 'pyright', 'lua_ls' },
    })
  end)
end

function M.ensure_flash()
  load_group('flash', { 'flash' }, function()
    require('flash').setup({})
  end)
end

function M.ensure_conform()
  load_group('conform', { 'conform.nvim' }, function()
    require('plugin.conform')
  end)
end

function M.ensure_toggleterm()
  load_group('toggleterm', { 'toggleterm' }, function()
    require('plugin.toggleterm')
  end)
end

function M.ensure_oil()
  load_group('oil', { 'oil.nvim' }, function()
    require('oil').setup({})
  end)
end

function M.ensure_fzf()
  load_group('fzf', { 'fzf-lua' }, function()
    require('plugin.fzf').setup()
  end)
end

function M.ensure_leetcode()
  load_group('leetcode', { 'plenary.nvim', 'nui.nvim', 'leetcode.nvim' }, function()
    M.ensure_fzf()
    require('plugin.leetcode')
  end)
end

function M.ensure_markdown(buf)
  load_group('render-markdown', { 'render-markdown.nvim' }, function()
    require('plugin.markdownrender').setup()
  end)
  require('plugin.markdownrender').attach(buf)
end

function M.ensure_aerial()
  load_group('aerial', { 'aerial' }, function()
    require('plugin.aerial')
  end)
end

function M.ensure_blink()
  load_group('blink', { 'friendly-snippets', 'blink.cmp' }, function()
    require('plugin.blink')
  end)
end

function M.ensure_ui()
  load_group('ui', { 'nvim-navic', 'lualine.nvim', 'nui.nvim', 'nvim-notify', 'noice.nvim' }, function()
    require('plugin.navic')
    require('plugin.lualine')
    require('notify').setup({ stages = 'no_animation' })
    require('plugin.noice')
  end)
end

function M.ensure_imselect()
  load_group('imselect', { 'im-select.nvim' }, function()
    require('plugin.imselect')
  end)
end

function M.ensure_editing()
  load_group('editing', { 'vim-surround', 'vim-repeat', 'colorizer', 'gitsigns.nvim' }, function()
    require('colorizer').setup({})
    require('plugin.gitsigns')
  end)
end

-- Register lightweight fzf-lua keymaps without loading fzf-lua itself.
require('plugin.fzf').keymaps()

local lazy_group = vim.api.nvim_create_augroup('pack-lazy-load', { clear = true })

-- Load treesitter + LSP before first real buffer finishes reading so highlighting & LSP attach immediately.
vim.api.nvim_create_autocmd({ 'BufReadPre', 'BufNewFile' }, {
  group = lazy_group,
  once = true,
  callback = function()
    load_group('treesitter', { 'nvim-treesitter', 'nvim-treesitter-textobjects' }, function()
      require('plugin.treesitter')
    end)
    load_group('lsp', { 'nvim-lspconfig' }, function()
      require('plugin.lsp')
    end)
  end,
})

-- Defer visual chrome, git signs, and im-select until after first frame paints.
vim.api.nvim_create_autocmd('UIEnter', {
  group = lazy_group,
  once = true,
  callback = function()
    vim.schedule(function()
      M.ensure_ui()
      M.ensure_imselect()
      M.ensure_editing()
    end)
  end,
})

-- Also load git/colorizer/surround when opening a file in headless or non-UI contexts.
vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufNewFile' }, {
  group = lazy_group,
  once = true,
  callback = function()
    vim.schedule(function()
      M.ensure_editing()
      M.ensure_aerial()
    end)
  end,
})

-- Load blink.cmp (and its ~2 MB Rust fuzzy DLL) only when entering insert or command-line mode.
vim.api.nvim_create_autocmd({ 'InsertEnter', 'CmdlineEnter' }, {
  group = lazy_group,
  once = true,
  callback = M.ensure_blink,
})

-- Language-specific plugins
vim.api.nvim_create_autocmd('FileType', {
  group = lazy_group,
  pattern = 'lua',
  once = true,
  callback = function()
    load_group('lazydev', { 'lazydev.nvim', 'wezterm-types' }, function()
      require('plugin.lazydev')
    end)
  end,
})

vim.api.nvim_create_autocmd('FileType', {
  group = lazy_group,
  pattern = 'markdown',
  callback = function(args)
    if vim.bo[args.buf].buftype ~= '' then
      return
    end
    M.ensure_markdown(args.buf)
  end,
})

-- User command proxies for lazy-loaded plugins
local function lazy_cmd(cmd, loader)
  vim.api.nvim_create_user_command(cmd, function(opts)
    pcall(vim.api.nvim_del_user_command, cmd)
    loader()
    local line = cmd
    if opts.bang then
      line = line .. '!'
    end
    if opts.args ~= '' then
      line = line .. ' ' .. opts.args
    end
    vim.cmd(line)
  end, { nargs = '*', bang = true })
end

for _, cmd in ipairs({ 'Mason', 'MasonInstall', 'MasonUpdate', 'MasonUninstall', 'MasonLog' }) do
  lazy_cmd(cmd, M.ensure_mason)
end
lazy_cmd('Oil', M.ensure_oil)
lazy_cmd('ToggleTerm', M.ensure_toggleterm)
lazy_cmd('FzfLua', M.ensure_fzf)
lazy_cmd('Leet', M.ensure_leetcode)
lazy_cmd('ConformInfo', M.ensure_conform)
lazy_cmd('AerialToggle', M.ensure_aerial)
lazy_cmd('RenderMarkdown', function()
  M.ensure_markdown(vim.api.nvim_get_current_buf())
end)

-- Load leetcode.nvim eagerly ONLY when launched as `nvim leetcode.nvim`, so its own VimEnter autocmd runs.
if vim.fn.argc(-1) == 1 and vim.fn.argv(0, -1) == 'leetcode.nvim' then
  M.ensure_leetcode()
end

-- Handle `nvim <directory>` (oil.nvim)
vim.api.nvim_create_autocmd('VimEnter', {
  group = lazy_group,
  once = true,
  callback = function()
    local arg = vim.fn.argv(0)
    if type(arg) == 'string' and arg ~= '' and vim.fn.isdirectory(arg) == 1 then
      M.ensure_oil()
      vim.cmd('Oil ' .. vim.fn.fnameescape(arg))
    end
  end,
})
return M
