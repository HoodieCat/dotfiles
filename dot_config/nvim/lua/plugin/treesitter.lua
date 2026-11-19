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
  if vim.treesitter.query.get(lang, 'indents') ~= nil then
    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    vim.wo[0][0].foldmethod = 'expr'
    vim.wo[0][0].foldlevel = 99
  end
end

local available_parsers = require('nvim-treesitter').get_available()
vim.api.nvim_create_autocmd('FileType', {
  callback = function(args)
    local buf, filetype = args.buf, args.match
    local language = vim.treesitter.language.get_lang(filetype)
    if not language then
      return
    end
    local installed_parsers = require('nvim-treesitter').get_installed('parsers')
    if vim.tbl_contains(installed_parsers, language) then
      treesitter_attach(buf, language)
    elseif vim.tbl_contains(available_parsers, language) then
      require('nvim-treesitter').install(language):await(function()
        treesitter_attach(buf, language)
      end)
    else
      treesitter_attach(buf, language)
    end
  end,
})
