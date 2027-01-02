--ensure_installed
local parsers = {
  'markdown',
  'python',
  'javascript',
  'c',
  'cpp',
  'lua',
  'markdown_inline',
  'vim',
  'vimdoc',
  'luadoc',
  'latex',
  'html',
  'toml',
  'json',
  'yaml',
}
--attach indent/fold method when ts parse detected
local installed = require('nvim-treesitter').get_installed('parsers')
local missing = vim.tbl_filter(function(p)
  return not vim.tbl_contains(installed, p)
end, parsers)
if #missing > 0 then
  require('nvim-treesitter').install(missing)
end
local function ts_attach(bufnr, lang)
  if not vim.api.nvim_buf_is_valid(bufnr) then
    return
  end
  if not vim.treesitter.language.add(lang) then
    return
  end
  vim.treesitter.start(bufnr, lang)
  if vim.treesitter.query.get(lang, 'folds') then
    local win = vim.fn.bufwinid(bufnr)
    if win ~= -1 then
      vim.wo[win].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
      vim.wo[win].foldmethod = 'expr'
      vim.wo[win].foldlevel = 99
    end
  end
  if vim.treesitter.query.get(lang, 'indents') then
    vim.bo[bufnr].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end
end

local available_parsers = require('nvim-treesitter').get_available()
vim.api.nvim_create_autocmd('FileType', {
  pattern = '*',
  callback = function(args)
    local buf, filetype = args.buf, args.match
    local language = vim.treesitter.language.get_lang(filetype)
    if not language or not vim.tbl_contains(parsers, language) then
      return
    end
    local installed_parsers = require('nvim-treesitter').get_installed('parsers')
    if vim.tbl_contains(installed_parsers, language) then
      ts_attach(buf, language)
    elseif vim.tbl_contains(available_parsers, language) then
      require('nvim-treesitter').install(language):await(function()
        ts_attach(buf, language)
      end)
    else
      ts_attach(buf, language)
    end
  end,
})

require('nvim-treesitter-textobjects').setup({
  select = {
    lookahead = true,
    selection_modes = {
      ['@parameter.outer'] = 'v',
      ['@function.outer'] = 'V',
    },
  },
  move = {
    set_jumps = true,
  },
})

vim.keymap.set({ 'x', 'o' }, 'af', function()
  require('nvim-treesitter-textobjects.select').select_textobject('@function.outer', 'textobjects')
end)

vim.keymap.set({ 'x', 'o' }, 'if', function()
  require('nvim-treesitter-textobjects.select').select_textobject('@function.inner', 'textobjects')
end)
vim.keymap.set({ 'x', 'o' }, 'ia', function()
  require('nvim-treesitter-textobjects.select').select_textobject('@parameter.inner', 'textobjects')
end)
vim.keymap.set({ 'x', 'o' }, 'aa', function()
  require('nvim-treesitter-textobjects.select').select_textobject('@parameter.outer', 'textobjects')
end)
vim.keymap.set({ 'n', 'x', 'o' }, ']f', function()
  require('nvim-treesitter-textobjects.move').goto_next_start('@function.outer', 'textobjects')
end)
vim.keymap.set({ 'n', 'x', 'o' }, '[f', function()
  require('nvim-treesitter-textobjects.move').goto_previous_start('@function.outer', 'textobjects')
end)
vim.keymap.set({ 'n', 'x', 'o' }, ']a', function()
  require('nvim-treesitter-textobjects.move').goto_next_start('@parameter.inner', 'textobjects')
end)
vim.keymap.set({ 'n', 'x', 'o' }, '[a', function()
  require('nvim-treesitter-textobjects.move').goto_previous_start('@parameter.inner', 'textobjects')
end)
