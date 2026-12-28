local M = {}

function M.setup()
  require('fzf-lua').setup({
    files = {
      file_icons = false,
      git_icons = false,
      hidden = false,
      fzf_opts = {
        ['--ansi'] = false,
      },
    },
    -- Some servers (lua_ls, clangd) return the same location twice (e.g. as
    -- Location + LocationLink, or decl + def on one line). Dedupe by uri+line so
    -- jump1 also fires when only one unique target remains.
    lsp = {
      definitions = { unique_line_items = true },
      declarations = { unique_line_items = true },
      typedefs = { unique_line_items = true },
      implementations = { unique_line_items = true },
      references = { unique_line_items = true },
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
end

local function fzf()
  require('pack').ensure_fzf()
  return require('fzf-lua')
end

local function lsp_support()
  return #vim.lsp.get_clients({ bufnr = 0 }) > 0
end

function M.keymaps()
  vim.keymap.set('n', '<leader>sf', function()
    fzf().files({ cwd_prompt = false })
  end, { desc = 'search files' })
  vim.keymap.set('n', '<C-_>', function()
    fzf().buffers()
  end, { desc = 'search buffers' })
  vim.keymap.set('n', '<leader>sg', function()
    fzf().live_grep()
  end, { desc = 'live grep' })
  vim.keymap.set('n', '<leader>sr', function()
    fzf().resume()
  end, { desc = 'search resume' })
  vim.keymap.set('n', '<leader>sh', function()
    fzf().helptags()
  end, { desc = 'search help' })
  vim.keymap.set('n', '<leader>sc', function()
    fzf().command_history()
  end, { desc = 'search commands history' })
  vim.keymap.set('n', '<leader>sj', function()
    fzf().jumps()
  end, { desc = 'search jumps' })
  vim.keymap.set('n', '<leader>s.', function()
    fzf().oldfiles()
  end, { desc = 'search oldfiles' })
  vim.keymap.set('n', '<leader>sb', function()
    fzf().grep_curbuf()
  end, { desc = 'search current buffer' })
  vim.keymap.set('n', '<leader>sk', function()
    fzf().keymaps()
  end, { desc = 'search keymaps' })

  -- lsp related
  vim.keymap.set('n', 'gr', function()
    if lsp_support() then
      fzf().lsp_references()
    else
      vim.notify('No LSP client attached', vim.log.levels.INFO)
    end
  end, { desc = '[lsp] go references' })
  vim.keymap.set('n', 'gd', function()
    fzf().lsp_definitions()
  end, { desc = '[lsp] go definitions:' })
  vim.keymap.set('n', '<leader>gs', function()
    fzf().lsp_workspace_symbols()
  end, { desc = '[lsp] go symbols' })
  vim.keymap.set('n', '<leader>ga', function()
    fzf().lsp_code_actions()
  end, { desc = '[lsp] go code actions' })
end

return M
