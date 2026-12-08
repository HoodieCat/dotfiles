require('render-markdown').setup({
  -- Only render real markdown buffers. LSP/noice hover floats and other
  -- scratch/utility buffers also report `filetype=markdown`, but rendering
  -- them is what caused the popup error when pressing K.
  ignore = function(buf)
    return vim.bo[buf].buftype ~= '' or not vim.bo[buf].buflisted
  end,
})

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'markdown',
  callback = function(args)
    if vim.bo[args.buf].buftype ~= '' then
      return
    end
    vim.wo.number = false
    vim.wo.relativenumber = false
    vim.keymap.set('n', '<leader>mt', function()
      require('render-markdown').toggle()
    end, { buffer = args.buf, desc = 'markdown toggle' })
  end,
})
