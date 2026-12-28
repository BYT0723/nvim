local keymaps = require('plugins.keymaps')

return {
  -- translator
  {
    'BYT0723/pantran.nvim',
    keys = keymaps.PanTran,
    opts = {
      default_engine = 'google',
      engines = {
        google = {
          default_source = 'auto',
          default_target = 'en',
        },
      },
      window = {
        window_config = {
          border = 'rounded',
        },
      },
    },
  },

  -- github issue
  {
    'pwntester/octo.nvim',
    cmd = 'Octo',
    init = function()
      vim.treesitter.language.register('markdown', 'octo')
    end,
    opts = {
      -- or "fzf-lua" or "snacks" or "default"
      picker = 'snacks',
      -- bare Octo command opens picker of commands
      enable_builtin = true,
    },
    keys = keymaps.Octo,
  },

  -- AI
  -- stylua: ignore
  {
    'nickjvandyke/opencode.nvim',
    lazy = false,
    keys = keymaps.Opencode,
    config = function()
      vim.g.opencode_opts = {
      }
    end,
  },
  -- normal/insert模式切换的输入法记忆
  { 'h-hg/fcitx.nvim', event = 'VeryLazy' },

  -- Statistics
  { 'wakatime/vim-wakatime', event = 'VeryLazy' },
  -- Personal plugin development
  { 'BYT0723/typist.nvim', opts = {}, event = 'VeryLazy' },
  { 'BYT0723/goctl.nvim', enabled = false, opts = {} },
  -- Game
  {
    'jim-fx/sudoku.nvim',
    cmd = 'Sudoku',
    opts = {},
  },
  -- plugin dev
  {
    'folke/lazydev.nvim',
    ft = 'lua',
    opts = {
      library = {
        { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
      },
    },
  },
}
