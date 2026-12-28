local M = {}

function M.setup()
  require('render-markdown').setup({
    -- Only render real markdown buffers. LSP/noice hover floats and other
    -- scratch/utility buffers also report `filetype=markdown`, but rendering
    -- them is what caused the popup error when pressing K.
    ignore = function(buf)
      return vim.bo[buf].buftype ~= '' or not vim.bo[buf].buflisted
    end,
  })
end

function M.attach(buf)
  if not buf or not vim.api.nvim_buf_is_valid(buf) or vim.bo[buf].buftype ~= '' then
    return
  end
  vim.wo.number = false
  vim.wo.relativenumber = false
  vim.keymap.set('n', '<leader>mt', function()
    require('render-markdown').toggle()
  end, { buffer = buf, desc = 'markdown toggle' })
end

return M
