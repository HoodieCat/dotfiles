--ensure_installed
local parsers = { 'markdown', 'python', 'javascript', 'c', 'cpp', 'lua', 'markdown_inline', 'vim', 'vimdoc', 'luadoc' }
require('nvim-treesitter').install(parsers)

local function treesitter_attach(bufnr, lang)
  if not vim.api.nvim_buf_is_valid(bufnr) then
    return
  end
  if not vim.treesitter.language.add(lang) then
    return
  end
  vim.treesitter.start(bufnr, lang)
end
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'lua', 'c', 'cpp', 'python' },
  callback = function(args)
    vim.treesitter.start(args.buf)
    vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    vim.wo[0][0].foldmethod = 'expr'
    vim.wo[0][0].foldlevel = 99
  end,
})
