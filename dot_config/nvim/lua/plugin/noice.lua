require('noice').setup({
  lsp = {
    signature = {
      auto_open = {
        enabled = false,
      },
    },
  },
  presets = {
    bottom_search = true,
    long_message_to_split = true,
    lsp_doc_border = true,
  },
  views = {
    notify = {
      timeout = 1000,
      stages = 'no_animation',
    },
  },
})
