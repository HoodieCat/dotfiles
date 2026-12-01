local function opts()
  if vim.fn.has('win32') == 1 then
    return {
      default_command = { 'D:\\im-select\\im-select.exe' },
    }
  end
  return {
    default_command = { '/mnt/d/im-select/im-select.exe' },
    default_method_selected = '1033',
  }
end
require('im_select').setup(opts())
