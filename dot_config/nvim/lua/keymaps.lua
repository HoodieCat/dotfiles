local function opts(set)
  return vim.tbl_deep_extend('force', { noremap = true, silent = true }, set or {})
end

local map = vim.keymap.set

vim.diagnostic.config({
  severity_sort = true,
  float = { border = 'rounded', source = 'if_many' },
  underline = { severity = { min = vim.diagnostic.severity.WARN } },
  virtual_text = true,
  jump = {
    on_jump = function(_, bufnr)
      vim.diagnostic.open_float({
        bufnr = bufnr,
        scope = 'cursor',
        focus = false,
      })
    end,
  },
})
map('n', '<leader>dp', function()
  vim.diagnostic.jump({ count = -1 })
end, opts({ desc = 'diagnostic previous' }))
map('n', '<leader>dn', function()
  vim.diagnostic.jump({ count = 1 })
end, opts({ desc = 'diagnostic next' }))
map('n', '<leader>dq', vim.diagnostic.setloclist, opts({ desc = 'diagnositc locally' }))
map('n', '<leader>dt', function()
  vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, opts({ desc = 'diagnostic toggle' }))

map('t', '<Esc><Esc>', '<C-\\><C-n>', opts())
map('n', '<ESC>', '<cmd>nohls<CR>', opts())
map('n', 'j', 'gj', opts())
map('n', 'k', 'gk', opts())
map({ 'n', 'i', 'v' }, '<C-s>', '<Cmd>write<CR>', opts())
map('n', '<leader>bd', '<cmd>bdelete<CR>', opts())
map('n', '<leader>rr', ':restart<CR>', opts({ desc = 'restart nvim' }))
map('n', 'H', '^', opts())
map('n', 'L', '$', opts())

--resize
map('n', '<C-k>', '<C-w><C-+>', opts())
map('n', '<C-j>', function()
  if vim.fn.winnr('$') ~= 1 and vim.fn.winheight(0) < (vim.o.lines - 3) then
    vim.cmd('resize' .. '-' .. vim.v.count1)
  end
end, opts())

map('n', '<c-l>', '<C-w><C->>', { desc = 'Increase width' })
map('n', '<c-h>', '<c-w><c-<>', { desc = 'Decrease width' })

--Tab
map('n', '[t', ':tabprevious<CR>', { desc = '[T]ab previous' })
map('n', ']t', ':tabNext<CR>', { desc = '[T]ab previous' })
map('n', '<leader>tn', ':tabnew<CR>', { desc = '[T]ab New' })
map('n', '<leader>tc', ':tabclose<CR>', { desc = '[T]ab [t]oggle' })

--utilities
map('n', '<leader>m', function()
  if pcall(require, 'mason') then
    vim.cmd('Mason')
  end
end, opts())

-- cp copy path / cf  copy file
map('n', 'cp', function()
  local file_name = vim.fn.expand('%:p:h')
  if file_name then
    vim.fn.setreg('+', file_name)
  end
end, opts())

map('n', 'cf', function()
  local file_name = vim.fn.expand('%:p')
  if file_name then
    vim.fn.setreg('+', file_name)
  end
end, opts())

-- fold
map('n', '<leader>ft', 'za', { desc = '[F]old [T]oggle ' })
map('n', '<leader>fc', 'zC', { desc = '[F]old [C]lose recursively' })
map('n', '<leader>fo', 'zO', { desc = '[F]old [O]pen resursively' })
map('n', '<leader>fa', 'zR', { desc = '[F]old open all recursively' })
map('n', '<leader>fr', 'zM', { desc = '[F]old All recursively' })

--flah.nvim
map({ 'n', 'x', 'o' }, 's', function()
  require('flash').jump()
end, { desc = 'Flash' })
map({ 'n', 'x', 'o' }, 'S', function()
  require('flash').treesitter()
end, { desc = 'Flash Treesitter' })
map('o', 'r', function()
  require('flash').remote()
end, { desc = 'flash remote' })
map('c', '<C-z>', function()
  require('flash').toggle()
end, { desc = 'Toggle flash search' })

--conform
map({ 'n', 'v' }, '<leader>f', function()
  require('conform').format()({ async = true })
end, { desc = 'style conform' })
map('n', '<leader>ci', '<cmd>ComformInfo<CR>', { desc = 'conform error information' })

--lsp-related
map('n', '<C-u>', function()
  if not require('noice.lsp').scroll(-5) then
    return '<C-u>'
  end
end, { expr = true, silent = true, desc = 'lsp hover scroll up' })
map('n', '<C-d>', function()
  if not require('noice.lsp').scroll(5) then
    return '<C-d>'
  end
end, { expr = true, silent = true, desc = 'lsp hover scroll down' })
map({ 'i', 'n' }, '<C-b>', function()
  vim.lsp.buf.signature_help({ border = 'rounded' })
end, { desc = 'signature help' })
map({ 'n', 't' }, '<C-\\>', function()
  vim.cmd(vim.v.count1 .. 'ToggleTerm')
end, { desc = 'toggle term' })

--oil
map('n', '<leader>e', function()
  vim.cmd('topleft vsplit')
  vim.cmd('Oil')
end, { desc = 'Oil split open' })
map('n', '_', '<cmd>Oil<CR>', { desc = 'Oil buffer' })

--leetcode
vim.keymap.set('n', '<leader>lr', '<cmd>Leet run<cr>', { desc = 'LeetCode: Run testcases' })
vim.keymap.set('n', '<leader>ls', '<cmd>Leet submit<cr>', { desc = 'LeetCode: Submit solution' })
vim.keymap.set('n', '<leader>lc', '<cmd>Leet console<cr>', { desc = 'LeetCode: Toggle console' })
vim.keymap.set('n', '<leader>ld', '<cmd>Leet desc<cr>', { desc = 'LeetCode: Toggle description' })
vim.keymap.set('n', '<leader>ll', '<cmd>Leet list<cr>', { desc = 'LeetCode: Problem list' })
