local keymaps = require('plugins.keymaps')

return {
  {
    'rcarriga/nvim-dap-ui',
    dependencies = {
      'mfussenegger/nvim-dap',
      'nvim-neotest/nvim-nio',
      { 'leoluz/nvim-dap-go', opts = {} },
    },
    keys = keymaps.Dap,
    config = function()
      require('plugins.setup.dap').setup()
    end,
  },
}
