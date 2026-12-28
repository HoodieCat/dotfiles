local function opts(set)
  return vim.tbl_deep_extend('force', { noremap = true, silent = true }, set or {})
end

vim.diagnostic.config({
  severity_sort = true,
  float = { border = 'rounded', source = 'if_many' },
  underline = { severity = { min = vim.diagnostic.severity.WARN } },
  virtual_text = false,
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
vim.keymap.set('n', '<leader>dp', function()
  vim.diagnostic.jump({ count = -1 })
end, opts({ desc = 'diagnostic previous' }))
vim.keymap.set('n', '<leader>dn', function()
  vim.diagnostic.jump({ count = 1 })
end, opts({ desc = 'diagnostic next' }))
vim.keymap.set('n', '<leader>dq', vim.diagnostic.setloclist, opts({ desc = 'diagnositc locally' }))
vim.keymap.set('n', '<leader>dt', function()
  vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, opts({ desc = 'diagnostic toggle' }))
vim.keymap.set('n', '<leader>dv', function()
  local current = vim.diagnostic.config().virtual_text
  vim.diagnostic.config({ virtual_text = not current })
end, opts({ desc = 'diagnostic virtual text toggle' }))

vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', opts())
vim.keymap.set('n', '<ESC>', '<cmd>nohls<CR>', opts())
vim.keymap.set('n', 'j', 'gj', opts())
vim.keymap.set('n', 'k', 'gk', opts())
vim.keymap.set({ 'n', 'i', 'v' }, '<C-s>', '<Cmd>write<CR>', opts())
vim.keymap.set('n', '<leader>bd', '<cmd>bdelete<CR>', opts())
vim.keymap.set('n', '<leader>rr', ':restart<CR>', opts({ desc = 'restart nvim' }))
vim.keymap.set({ 'n', 'x', 'o' }, 'H', '^', opts())
vim.keymap.set({ 'n', 'x', 'o' }, 'L', '$', opts())

--resize
vim.keymap.set('n', '<C-k>', '<C-w><C-+>', opts())
vim.keymap.set('n', '<C-j>', function()
  if vim.fn.winnr('$') ~= 1 and vim.fn.winheight(0) < (vim.o.lines - 3) then
    vim.cmd('resize' .. '-' .. vim.v.count1)
  end
end, opts())

vim.keymap.set('n', '<c-l>', '<C-w><C->>', { desc = 'Increase width' })
vim.keymap.set('n', '<c-h>', '<c-w><c-<>', { desc = 'Decrease width' })

--Tab
vim.keymap.set('n', '[t', ':tabprevious<CR>', { desc = '[T]ab previous' })
vim.keymap.set('n', ']t', ':tabnext<CR>', { desc = '[T]ab next' })
vim.keymap.set('n', '<leader>tn', ':tabnew<CR>', { desc = '[T]ab New' })
vim.keymap.set('n', '<leader>tc', ':tabclose<CR>', { desc = '[T]ab [C]lose' })

--utilities
vim.keymap.set('n', '<leader>m', function()
  require('pack').ensure_mason()
  vim.cmd('Mason')
end, opts({ desc = 'Open Mason' }))

-- <leader>yp copy directory / <leader>yf copy file path
vim.keymap.set('n', '<leader>yp', function()
  local file_name = vim.fn.expand('%:p:h')
  if file_name then
    vim.fn.setreg('+', file_name)
  end
end, opts({ desc = 'Copy file directory' }))

vim.keymap.set('n', '<leader>yf', function()
  local file_name = vim.fn.expand('%:p')
  if file_name then
    vim.fn.setreg('+', file_name)
  end
end, opts({ desc = 'Copy file path' }))

-- fold
vim.keymap.set('n', '<leader>ft', 'za', { desc = '[F]old [T]oggle ' })
vim.keymap.set('n', '<leader>fc', 'zC', { desc = '[F]old [C]lose recursively' })
vim.keymap.set('n', '<leader>fo', 'zO', { desc = '[F]old [O]pen resursively' })
vim.keymap.set('n', '<leader>fa', 'zR', { desc = '[F]old open all recursively' })
vim.keymap.set('n', '<leader>fr', 'zM', { desc = '[F]old All recursively' })

--flash.nvim
vim.keymap.set({ 'n', 'x', 'o' }, 's', function()
  require('pack').ensure_flash()
  require('flash').jump()
end, { desc = 'Flash' })
vim.keymap.set({ 'n', 'x', 'o' }, 'S', function()
  require('pack').ensure_flash()
  require('flash').treesitter()
end, { desc = 'Flash Treesitter' })
vim.keymap.set('o', 'r', function()
  require('pack').ensure_flash()
  require('flash').remote()
end, { desc = 'flash remote' })
vim.keymap.set('c', '<C-z>', function()
  require('pack').ensure_flash()
  require('flash').toggle()
end, { desc = 'Toggle flash search' })

--conform
vim.keymap.set({ 'n', 'v' }, '<leader>cf', function()
  require('pack').ensure_conform()
  require('conform').format({ async = true, lsp_format = 'fallback' })
end, { desc = 'style conform' })
vim.keymap.set('n', '<leader>ci', function()
  require('pack').ensure_conform()
  vim.cmd('ConformInfo')
end, { desc = 'conform error information' })

--lsp-related
vim.keymap.set({ 'n', 'v', 'i', 's' }, '<C-u>', function()
  if not (package.loaded['noice'] and require('noice.lsp').scroll(-5)) then
    return '<C-u>'
  end
end, { expr = true, silent = true, desc = 'lsp hover/signature scroll up' })
vim.keymap.set({ 'n', 'v', 'i', 's' }, '<C-d>', function()
  if not (package.loaded['noice'] and require('noice.lsp').scroll(5)) then
    return '<C-d>'
  end
end, { expr = true, silent = true, desc = 'lsp hover/signature scroll down' })
vim.keymap.set({ 'n', 'v', 'i' }, '<C-b>', function()
  vim.lsp.buf.signature_help({ border = 'rounded' })
end, { desc = 'signature help' })
vim.keymap.set({ 'n', 't' }, '<C-\\>', function()
  require('pack').ensure_toggleterm()
  vim.cmd(vim.v.count1 .. 'ToggleTerm')
end, { desc = 'toggle term' })

--oil
vim.keymap.set('n', '<leader>e', function()
  require('pack').ensure_oil()
  vim.cmd('topleft vsplit')
  vim.cmd('Oil')
end, { desc = 'Oil split open' })
vim.keymap.set('n', '_', function()
  require('pack').ensure_oil()
  vim.cmd('Oil')
end, { desc = 'Oil buffer' })

--leetcode
vim.keymap.set('n', '<leader>lr', function()
  require('pack').ensure_leetcode()
  vim.cmd('Leet run')
end, { desc = 'LeetCode: Run testcases' })
vim.keymap.set('n', '<leader>ls', function()
  require('pack').ensure_leetcode()
  vim.cmd('Leet submit')
end, { desc = 'LeetCode: Submit solution' })
vim.keymap.set('n', '<leader>lc', function()
  require('pack').ensure_leetcode()
  vim.cmd('Leet console')
end, { desc = 'LeetCode: Toggle console' })
vim.keymap.set('n', '<leader>ld', function()
  require('pack').ensure_leetcode()
  vim.cmd('Leet desc')
end, { desc = 'LeetCode: Toggle description' })
vim.keymap.set('n', '<leader>ll', function()
  require('pack').ensure_leetcode()
  vim.cmd('Leet list')
end, { desc = 'LeetCode: Problem list' })
