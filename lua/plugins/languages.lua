local keymaps = require('plugins.keymaps')
local util = require('base.util')

return {
  -- language
  -- rust
  { 'mrcjkb/rustaceanvim', enabled = false, version = '^9', lazy = false },
  { 'saecki/crates.nvim', ft = 'toml', opts = {} },
  -- golang
  {
    'ray-x/go.nvim',
    build = ':lua require("go.install").update_all_sync()', -- if you need to install/update all binaries
    dependencies = { 'ray-x/guihua.lua' },
    ft = { 'go', 'gomod', 'gosum', 'gotmpl' },
    init = function()
      vim.g.go_term_enabled = true
      vim.g.go_term_mode = 'split'
      vim.g.go_term_reuse = true
      vim.g.go_term_height = 10
      vim.g.go_term_width = 20
    end,
    opts = {
      lsp_inlay_hints = { enable = false }, -- disable inlay hints, because it will conflict with Neovim's built-in inlay hints
      diagnostic = false, -- disable diagnostic because it will overwrite custom diagnostic configuration
    },
		-- stylua: ignore
    config = function(_, opts)
      require('go').setup(opts)
      vim.keymap.set('n', '<leader>rc',  '<cmd>GoCoverage -p<CR>',                { buffer = true, desc = 'Go coverage package of the current buffer'  })
      vim.keymap.set('n', '<leader>rC',  '<cmd>GoTool cover -html=cover.cov<CR>', { buffer = true, desc = 'Show go coverage by browser'  })
    end,
  },
  -- godot
  { 'habamax/vim-godot', ft = { 'gdscript', 'gdresource' } },
  -- sql
  {
    'kndndrj/nvim-dbee',
    build = function()
      require('dbee').install()
    end,
    keys = keymaps.DB,
    opts = {},
  },
  -- interview
  {
    'kawre/leetcode.nvim',
    cmd = 'Leet',
    build = ':TSUpdate html', -- if you have `nvim-treesitter` installed
    opts = {
      cn = { -- leetcode.cn
        enabled = true,
        translator = true,
        translate_problems = true,
      },
      lang = 'golang',
      injector = {
        ['golang'] = {
          before = { 'package leetcode' },
          after = {},
        },
      },
      image_support = false,
      picker = { provider = 'snacks-picker' },
    },
    config = function(_, opts)
      local dir = vim.fn.stdpath('data') .. '/leetcode'
      util.mkdir(dir)
      if vim.fn.filereadable(dir .. '/go.mod') == 0 then
        vim.fn.system('cd ' .. dir .. ' && go mod init leetcode')
      end
      require('leetcode').setup(opts)
    end,
  },
}
