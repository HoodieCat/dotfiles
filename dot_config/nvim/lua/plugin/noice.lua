require('noice').setup({
  lsp = {
    override = {
      ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
      ['vim.lsp.util.stylize_markdown'] = true,
    },
    signature = {
      enabled = true,
      auto_open = {
        enabled = true,
        trigger = true,
        throttle = 50,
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
