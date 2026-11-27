vim.api.nvim_create_autocmd('FileType', {
  pattern = 'lua',
  callback = function()
    require('lazydev').setup({
      library = {
        { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
        { path = 'wezterm-types', mods = { 'wezterm' } },
      },
      --config for project with default config file
      enabled = function(root_dir)
        local config_path = vim.fs.joinpath(root_dir, '.luarc.jsonc')
        local config_path2 = vim.fs.joinpath(root_dir, '.luarc.json')
        return not vim.uv.fs_stat(config_path) and not vim.uv.fs_stat(config_path2)
      end,
    })
  end,
})
