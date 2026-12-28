return {
  -- base or lib
  { 'nvim-lua/plenary.nvim' },
  -- gui
  { 'MunifTanjim/nui.nvim' },
  -- icon
  { 'nvim-tree/nvim-web-devicons' },
  -- LSP Menu Icons
  { 'onsails/lspkind.nvim' },
  -- A series of mini.nvim plugins
  require('plugins.mini'),
  -- file manager
  { 'stevearc/oil.nvim', opts = {}, lazy = false },
  -- notify
  { 'rcarriga/nvim-notify', opts = {} },
}
