local M = {}
local toolchain = require('toolchain')

function M.setup()
  local ensure_installed = toolchain.mason_packages()
  vim.api.nvim_create_user_command('MasonInstallAll', function()
    vim.cmd('MasonInstall ' .. table.concat(ensure_installed, ' '))
  end, {})
end

return M
