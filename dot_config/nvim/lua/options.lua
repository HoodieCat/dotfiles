vim.loader.enable()
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.o.number = true
vim.o.relativenumber = true
vim.o.numberwidth = 2
vim.o.wrap = false
vim.o.breakindent = true
vim.o.undofile = true
vim.o.undolevels = 10000
vim.o.mouse = 'a'
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = 'yes'
vim.o.showmode = false
vim.o.updatetime = 200
vim.o.timeoutlen = 500
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.cursorline = true
vim.o.scrolloff = 10
vim.o.list = true
vim.o.wildignorecase = true
vim.o.shiftwidth = 2
vim.o.tabstop = 2
vim.o.softtabstop = 2
vim.o.expandtab = true
vim.o.termguicolors = true
vim.o.title = true
vim.o.titlestring = '%t -nvim'
vim.opt.iskeyword:append('-')
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
vim.opt.clipboard:append('unnamedplus')
vim.opt.fillchars = { eob = ' ' }
vim.opt.shortmess:append('I')
vim.o.inccommand = 'split'
vim.o.confirm = true
vim.o.winborder = 'rounded'
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
if vim.fn.has('win32') == 1 then
  local pwsh_options = {
    shell = 'pwsh',
    shellcmdflag = '-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command [Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.Encoding]::UTF8;',
    shellredir = '-RedirectStandardOutput %s -NoNewWindow -Wait',
    shellpipe = '2>&1 | Out-File -Encoding UTF8 %s; exit $LastExitCode',
    shellquote = '',
    shellxquote = '',
  }
  for opt, value in pairs(pwsh_options) do
    vim.o[opt] = value
  end
end
