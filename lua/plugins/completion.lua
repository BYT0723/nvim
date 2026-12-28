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
			ls.setup(opts)
		end,
  },
}
