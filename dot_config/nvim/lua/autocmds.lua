local aucmd = vim.api.nvim_create_autocmd

--highlight yanked
aucmd('TextYankPost', {
  group = vim.api.nvim_create_augroup('highlightYanked', { clear = true }),
  callback = function()
    vim.hl.on_yank({ timeout = 300 })
  end,
})

aucmd('BufReadPost', {
  desc = 'Set cursor to wherer it left last time',
  pattern = '*',
  callback = function()
    local last_leave = vim.api.nvim_buf_get_mark(0, '"')
    if last_leave[1] ~= 0 and last_leave[1] <= vim.api.nvim_buf_line_count(0) then
      vim.api.nvim_win_set_cursor(0, { last_leave[1], last_leave[2] })
      -- vim.cmd('normal!' .. position ..'G')
    end
  end,
})

aucmd('FileType', {
  pattern = { 'help', 'aerial', 'pager', 'toggleterm', 'leetcode.nvim', 'mason' },
  callback = function(args)
    vim.b[args.buf].miniindentscope_disable = true
  end,
})

vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(args)
    if args.data.kind == 'install' and args.data.spec.name == 'nvim-treesitter' then
      if not args.data.active then
        vim.cmd.packadd('nvim-treesitter')
      end
      vim.cmd('TSUpdate')
      return
    end
  end,
})

--lsp attach autocmds
local hl_group = vim.api.nvim_create_augroup('lsp-highlight', { clear = false })
local attach_group = vim.api.nvim_create_augroup('lsp-attach', { clear = true })
local detach_group = vim.api.nvim_create_augroup('lsp-detach', { clear = true })
vim.api.nvim_create_autocmd('LspAttach', {
  group = attach_group,
  callback = function(ev)
    local map = function(lhs, rhs, desc, mode)
      mode = mode or 'n'
      vim.keymap.set(mode, lhs, rhs, { desc = 'lsp:' .. desc })
    end
    map('gca', vim.lsp.buf.code_action, 'Go Code Action')
    map('gcd', vim.lsp.buf.declaration, 'Go Code Declaration')
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method('textDocument/documentHighlight', ev.buf) then
      vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
        group = hl_group,
        buf = ev.buf,
        callback = vim.lsp.buf.document_highlight,
      })
      vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
        group = hl_group,
        buf = ev.buf,
        callback = vim.lsp.buf.clear_references,
      })
    end
  end,
})
--lsp detach clear lsp-attach autocmd
vim.api.nvim_create_autocmd('LspDetach', {
  group = detach_group,
  callback = function(ev)
    vim.lsp.buf.clear_references()
    vim.api.nvim_clear_autocmds({ group = hl_group, buf = ev.buf })
  end,
})

aucmd('BufWritePre', {
  pattern = '*',
  callback = function(args)
    if pcall(require, 'conform') then
      require('conform').format({ bufnr = args.buf })
    end
  end,
})
aucmd('FileType', {
  pattern = 'leetcode.nvim',
  callback = function(_)
    vim.keymap.set('n', '<leader>lr', '<cmd>Leet run<cr>', { desc = 'LeetCode: Run testcases' })
    vim.keymap.set('n', '<leader>ls', '<cmd>Leet submit<cr>', { desc = 'LeetCode: Submit solution' })
    vim.keymap.set('n', '<leader>lc', '<cmd>Leet console<cr>', { desc = 'LeetCode: Toggle console' })
    vim.keymap.set('n', '<leader>ld', '<cmd>Leet desc<cr>', { desc = 'LeetCode: Toggle description' })
    vim.keymap.set('n', '<leader>ll', '<cmd>Leet list<cr>', { desc = 'LeetCode: Problem list' })
  end,
})
