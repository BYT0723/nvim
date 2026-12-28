local keymaps = require('plugins.keymaps')
local util = require('base.util')

return {
  -- markdown preview
  {
    'iamcco/markdown-preview.nvim',
    ft = 'markdown',
    init = function()
      vim.g.mkdp_browser = 'chromium'
      vim.g.mkdp_refresh_slow = 0
      vim.g.mkdp_auto_close = 0
    end,
    build = function()
      vim.fn['mkdp#util#install']()
    end,
  },
  -- image preview
  -- 关闭此插件，会覆盖tui,导致遮盖内容
  {
    '3rd/image.nvim',
    ft = { 'markdown', 'norg' },
    opts = {
      backend = 'sixel', -- "kitty" or "ueberzug" or "sixel"
    },
  },
  -- neorg
  {
    'nvim-neorg/neorg',
    enabled = false,
    lazy = false, -- Disable lazy loading as some `lazy.nvim` distributions set `lazy = true` by default
    version = '*', -- Pin Neorg to the latest stable release
    opts = require('plugins.configs.neorg'),
    config = function(_, opts)
      require('plugins.setup.neorg').setup(opts)
    end,
  },
  -- markdown render in editor
  {
    'MeanderingProgrammer/render-markdown.nvim',
    ft = { 'markdown' },
    -- stylua: ignore
    init = function()
      vim.api.nvim_set_hl(0, 'RenderMarkdownCheckboxProgress',      { bold = true, fg = '#00AFFF' })
      vim.api.nvim_set_hl(0, 'RenderMarkdownCheckboxInterrupt',     { bold = true, fg = '#888888' })
      vim.api.nvim_set_hl(0, 'RenderMarkdownCheckboxImportant',     { bold = true, fg = '#d73128' })
      vim.api.nvim_set_hl(0, 'RenderMarkdownCheckboxCancelled',     { link = '@comment' })
      vim.api.nvim_set_hl(0, 'RenderMarkdownCheckboxCancelledText',	{ link = '@markup.strikethrough' })
    end,
    opts = {
      -- stylua: ignore
      checkbox = {
        unchecked = { icon = '󰄱', highlight = 'RenderMarkdownUnchecked', scope_highlight = nil },
        checked   = { icon = '󰄵', highlight = 'RenderMarkdownChecked',   scope_highlight = 'RenderMarkdownCheckboxDoneText',},
        custom = {
          progress  = { raw = '[>]', rendered = '', highlight = 'RenderMarkdownCheckboxProgress',  scope_highlight = nil },
          interrupt = { raw = '[~]', rendered = '', highlight = 'RenderMarkdownCheckboxInterrupt', scope_highlight = nil },
          important = { raw = '[!]', rendered = '', highlight = 'RenderMarkdownCheckboxImportant', scope_highlight = nil },
					cancelled  = { raw = '[-]', rendered = '', highlight = 'RenderMarkdownCheckboxCancelled', scope_highlight = 'RenderMarkdownCheckboxCancelledText' },
        },
      },
      file_types = { 'markdown' },
      sign = { enabled = false },
      code = { language_border = ' ', language_left = '█', language_right = '█' },
    },
  },
  -- orgmode
  {
    'nvim-orgmode/orgmode',
    enabled = false,
    event = 'VeryLazy',
    ft = { 'org' },
    config = function()
      -- Setup orgmode
      require('orgmode').setup({
        org_agenda_files = '~/Documents/Orgfiles/**/*',
        org_default_notes_file = '~/Documents/Orgfiles/refile.org',
      })
    end,
  },
  -- obsidian
  {
    'obsidian-nvim/obsidian.nvim',
    version = '*', -- recommended, use latest release instead of latest commit
    keys = keymaps.Obsidian,
    ft = { 'markdown' },
    opts = require('plugins.configs.obsidian'),
    config = function(_, opts)
      local src_dir = vim.fn.stdpath('config') .. '/assets/obsidian_templates'
      for _, ws in ipairs(opts.workspaces or {}) do
        local target_dir = ws.path .. '/' .. opts.templates.folder
        util.mkdir(target_dir)
        local result = vim.system({ 'cp', '-rn', src_dir .. '/.', target_dir }):wait()
        if result.code ~= 0 then
          vim.notify('obsidian copy default templates error: ' .. vim.trim(result.stderr or ''), vim.log.levels.ERROR)
        end
      end
      require('obsidian').setup(opts)
    end,
  },
}
