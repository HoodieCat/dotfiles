require('fzf-lua').setup({
  files = {
    file_icons = false,
    git_icons = false,
    hidden = false,
    fzf_opts = {
      ['--ansi'] = false,
    },
  },
  keymap = {
    builtin = {
      true,
      ['<C-u>'] = 'preview-page-up',
      ['<C-d>'] = 'preview-page-down',
    },
  },
  actions = {
    files = {
      true,
      ['ctrl-i'] = require('fzf-lua').actions.toggle_hidden,
    },
  },
})
--keymap
local fzf = require('fzf-lua')
vim.keymap.set('n', '<leader>sf', function()
  fzf.files({ cwd_prompt = false })
end, { desc = 'search files' })
vim.keymap.set('n', '<leader>/', fzf.buffers, { desc = 'search buffers' })
vim.keymap.set('n', '<leader>sg', fzf.live_grep, { desc = 'live grep' })
vim.keymap.set('n', '<leader>sr', fzf.resume, { desc = 'search resume' })
vim.keymap.set('n', '<leader>sh', fzf.helptags, { desc = 'search help' })
vim.keymap.set('n', '<leader>sc', fzf.command_history, { desc = 'search commands history' })
vim.keymap.set('n', '<leader>sj', fzf.jumps, { desc = 'search jumps' })
vim.keymap.set('n', '<leader>s.', fzf.oldfiles, { desc = 'search oldfiles' })
vim.keymap.set('n', '<leader>sb', fzf.grep_curbuf, { desc = 'search oldfiles' })
vim.keymap.set('n', '<leader>sk', fzf.keymaps, { desc = 'search keymaps' })

--lsp related
--lsp supported
function lsp_support()
  if vim.lsp.get_clients({ bufnr = 0 }) then
    return true
  end
  return false
end
vim.keymap.set('n', 'gr', function()
  if lsp_support() then
    fzf.lsp_references()
  end
  return 'gd'
end, { desc = '[lsp] go references' })
vim.keymap.set('n', 'gd', fzf.lsp_definitions, { desc = '[lsp] go definitions:' })
vim.keymap.set('n', '<leader>gs', fzf.lsp_workspace_symbols, { desc = '[lsp] go symbols' })
vim.keymap.set('n', '<leader>ga', fzf.lsp_code_actions, { desc = '[lsp] go code actions' })
