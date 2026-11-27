vim.api.nvim_create_autocmd('FileType', {
  pattern = 'markdown',
  callback = function(args)
    vim.pack.add({ 'https://github.com/MeanderingProgrammer/render-markdown.nvim' })
    if vim.o.relativenumber then
      vim.o.relativenumber = false
    end
    if vim.o.number then
      vim.o.number = false
    end
    require('render-markdown').setup({})
    vim.keymap.set(
      'n',
      '<leader>mt',
      require('render-markdown').toggle,
      { buffer = args.buf, desc = 'markdown toggle' }
    )
  end,
})
