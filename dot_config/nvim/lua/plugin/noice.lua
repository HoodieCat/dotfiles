require('noice').setup({
  lsp = {
    signature = {
      enabled = true,
      auto_open = {
        enabled = false,
      },
    },
  },
  presets = {
    bottom_search = false,
    long_message_to_split = true,
    lsp_doc_border = true,
  },
  views = {
    notify = {
      timeout = 3000,
    },
  },
})
