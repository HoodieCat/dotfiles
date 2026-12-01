if vim.fn.has('win32') == 1 then
  local pwsh_options = {
    shell = 'pwsh',
    shellcmdflag = '-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command [Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.Encoding]::UTF8;',
    shellredir = '-RedirectStandardOutput %s - NoNewWindow -Wait',
    shellpipe = '2>&1 | Out-File -Encoding UTF8 %s; exit $LastExitCode',
    shellquote = '',
    shellxquote = '',
  }
  for options, value in pairs(pwsh_options) do
    vim.o[options] = value
  end
end
require('toggleterm').setup({
  direction = 'float',
  float_opts = {
    border = 'curved',
  },
})
