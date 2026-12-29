local keymaps = require('plugins.keymaps')

return {
  -- UI美化
  {
    'folke/noice.nvim',
    lazy = false,
    keys = keymaps.Noice,
    opts = {
      lsp = {
        -- override markdown rendering so that **cmp** and other plugins use **Treesitter**
        override = {
          ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
          ['vim.lsp.util.stylize_markdown'] = true,
          ['cmp.entry.get_documentation'] = true, -- requires hrsh7th/nvim-cmp
        },
      },
      -- you can enable a preset for easier configuration
      presets = {
        bottom_search = false, -- use a classic bottom cmdline for search
        command_palette = true, -- position the cmdline and popupmenu together
        long_message_to_split = true, -- long messages will be sent to a split
        inc_rename = false, -- enables an input dialog for inc-rename.nvim
        lsp_doc_border = false, -- add a border to hover docs and signature help
      },
    },
  },

  {
    'folke/snacks.nvim',
    lazy = false,
    init = function()
      require('plugins.setup.snacks').setup()
    end,
    opts = require('plugins.configs.snacks'),
    keys = keymaps.Snacks,
  },
  -- quickfix
  {
    'kevinhwang91/nvim-bqf',
    ft = 'qf',
  },

  -- colorscheme
  {
    -- https://github.com/folke/tokyonight.nvim
    'folke/tokyonight.nvim',
    lazy = false,
    init = function()
      vim.cmd([[colorscheme tokyonight]])
    end,
    opts = require('plugins.configs.tokyonight'),
  },
  -- Breadcrumbs
  {
    'Bekaboo/dropbar.nvim',
    enabled = false,
    config = function()
      local dropbar_api = require('dropbar.api')
      vim.keymap.set('n', '<Leader>;', dropbar_api.pick, { desc = 'Pick symbols in winbar' })
      vim.keymap.set('n', '[;', dropbar_api.goto_context_start, { desc = 'Go to start of current context' })
      vim.keymap.set('n', '];', dropbar_api.select_next_context, { desc = 'Select next context' })
    end,
  },
  -- Zen Mode like vscode
  { 'folke/zen-mode.nvim', opts = {} },
  {
    'folke/trouble.nvim',
    cmd = 'Trouble',
    keys = keymaps.Trouble,
    opts = {},
  },
  -- which key
  {
    'folke/which-key.nvim',
    event = 'VeryLazy',
    opts = { preset = 'helix' },
  },
}
