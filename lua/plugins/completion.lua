return {
  -- completion
  {
    'saghen/blink.cmp',
    dependencies = {
      'saghen/blink.lib',
      'rafamadriz/friendly-snippets',
      { 'saghen/blink.compat', version = '2.*', lazy = true, opts = {} },
      'Kaiser-Yang/blink-cmp-git',
    },
    build = function()
      require('blink.cmp').build():pwait()
    end,
    opts = require('plugins.configs.cmp'),
  },
  {
    'L3MON4D3/LuaSnip',
    version = 'v2.*', -- Replace <CurrentMajor> by the latest released major (first number of latest release)
    build = 'make install_jsregexp',
    event = 'VeryLazy',
    opts = {
      history = true,
      delete_check_events = 'TextChanged',
    },
		-- stylua: ignore
    config = function(_, opts)
      local ls = require('luasnip')
      local auto_expand = ls.expand_auto
      ls.expand_auto = function(...)
        vim.o.undolevels = vim.o.undolevels
        auto_expand(...)
      end
      require('luasnip.loaders.from_lua').load({ paths = {vim.fn.stdpath('config') .. '/snippets/lua'} })
      vim.keymap.set({ 'i', 's' }, '<C-j>', function() return ls.jumpable(1)          and '<Plug>luasnip-jump-next' end,      { expr = true })
      vim.keymap.set({ 'i', 's' }, '<C-k>', function() return ls.jumpable(-1)         and '<Plug>luasnip-jump-prev' end,      { expr = true })
      vim.keymap.set({ 'i', 's' }, '<C-n>', function() return ls.expand_or_jumpable() and '<Plug>luasnip-expand-or-jump' end, { expr = true })
			ls.setup(opts)
		end,
  },
}
