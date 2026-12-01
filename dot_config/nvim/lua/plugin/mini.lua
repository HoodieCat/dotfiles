require('mini.icons').setup({})
require('mini.pairs').setup({})
require('mini.indentscope').setup({
  symbol = '|',
  draw = {
    delay = 0,
    animation = require('mini.indentscope').gen_animation.none(),
  },
  symbol = '│',
  options = {
    border = 'both',
    indent_at_cursor = true,
    n_lines = 10000,
    try_as_border = false,
  },
})
