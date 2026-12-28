return {
  -- lsp
  {
    'neovim/nvim-lspconfig',
    dependencies = { 'saghen/blink.cmp' },
    config = function()
      require('plugins.setup.lsp').setup()
    end,
  },
  -- lsp manager
  {
    'williamboman/mason.nvim',
    event = 'VeryLazy',
    init = function()
      require('plugins.setup.mason').setup()
    end,
    opts = require('plugins.configs.mason'),
  },
  -- refactor
  -- {
  --   'ThePrimeagen/refactoring.nvim',
  --   dependencies = { 'lewis6991/async.nvim' },
  --   lazy = false,
  --   opts = {},
  -- },
  -- format manager
  {
    'stevearc/conform.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = require('plugins.configs.conform'),
  },
}
