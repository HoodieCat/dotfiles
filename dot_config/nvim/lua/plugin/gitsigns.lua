require('gitsigns').setup{
    signs = {
      add = { text = '+' },
      change = { text = '~' },
      delete = { text = '_' },
      topdelete = { text = '‾' },
      changedelete = { text = '~' },
    },
    on_attach = function(bufnr)
      local gitsigns = require('gitsigns')
      local function map(mode, lhs, rhs, desc)
				vim.keymap.set(mode, lhs, rhs, { 
					buffer = bufnr,
					desc = desc
				})
      end
      -- enter diff mode
      map('n', ']c', function()
        if vim.wo.diff then
          vim.cmd.normal({ ']c', bang = true })
        else
          gitsigns.nav_hunk('next')
        end
      end, 'jump to next git hunk')

      map('n', '[c', function()
        if vim.wo.diff then
          vim.cmd.normal({ '[c', bang = true })
        else
          gitsigns.nav_hunk('prev')
        end
      end, 'jump to previous git hunk')

      --visual mode hunk
      map('v', '<leader>hs', function()
        gitsigns.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
      end, 'Git [H]unk [S]tage Visual Selection')
      map('v', '<leader>hr', function()
        gitsigns.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
      end, 'Git [H]unk [R]eset')
      --normal mode hunk
      map('n', '<leader>hs', gitsigns.stage_hunk, 'git [s]tage hunk [T]oggle')
      map('n', '<leader>hr', gitsigns.reset_hunk, 'git [r]eset hunk')
      map('n', '<leader>hS', gitsigns.stage_buffer, 'git [S]tage buffer')
      map('n', '<leader>hR', gitsigns.reset_buffer, 'git [R]eset buffer')
      map('n', '<leader>hp', gitsigns.preview_hunk_inline, 'git [p]review hunk')
      map('n', '<leader>hb', gitsigns.blame_line, 'git [b]lame line')
      map('n', '<leader>hd', gitsigns.diffthis, 'git [d]iff against index')
    end,
}
