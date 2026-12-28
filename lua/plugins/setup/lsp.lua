local M = {}

local toolchain = require('toolchain')

-- lsp keybind
local function map_lsp(bufnr)
  -- stylua: ignore
  local lsp_keys = {
    { '<leader>rn', function() vim.lsp.buf.rename() end,                                          desc = 'Global Rename',      mode = { 'n', 'x' } },
    { "<leader>rs", function() require('refactoring').select_refactor() end,                      desc = 'Select Refactor',    mode = { 'n', 'x' }, },
    { '<leader>ca', function() vim.lsp.buf.code_action() end,                                     desc = 'Code Actions' },
    { '<leader>cl', function() vim.lsp.codelens.run() end,                                        desc = 'Code Lens' },
    { 'K',          function() vim.lsp.buf.hover() end,                                           desc = 'Hover Document' },
    { '<leader>=',  function() require('conform').format() end,                                   desc = 'Format' },
    { '<leader>=',  function() require('conform').format({ range = true }) end,                   desc = 'Format Range',       mode = 'v' },
    { "gd",         function() Snacks.picker.lsp_definitions() end,                               desc = "Goto Definition" },
    { "gD",         function() Snacks.picker.lsp_declarations() end,                              desc = "Goto Declaration" },
    { "gr",         function() Snacks.picker.lsp_references() end,                                desc = "References" },
    { "gi",         function() Snacks.picker.lsp_implementations() end,                           desc = "Goto Implementation" },
    { "gtd",        function() Snacks.picker.lsp_type_definitions() end,                          desc = "Goto T[y]pe Definition" },
    { "<leader>vs", function() Snacks.picker.lsp_symbols() end,                                   desc = "LSP Symbols" },
    { "<leader>vS", function() Snacks.picker.lsp_workspace_symbols() end,                         desc = "LSP Workspace Symbols" },
    { "<leader>ui", function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())end, desc = "Toggle inlay hints", mode = 'n' },
  }
  for _, key in pairs(lsp_keys) do
    vim.keymap.set(key.mode or 'n', key[1], key[2], { buffer = bufnr, silent = true, desc = key.desc, expr = key.expr })
  end
end

-- Use an on_attach function to only map the following keys
-- after the language server attaches to the current buffer
local function on_attach(client, bufnr)
  map_lsp(bufnr)
  if client.server_capabilities.inlayHintProvider and vim.lsp.inlay_hint and vim.g.lsp_inlay_hint_enabled then
    vim.lsp.inlay_hint.enable()
  end
end

local inlay_hints = {
  includeInlayParameterNameHints = 'all',
  includeInlayParameterNameHintsWhenArgumentMatchesName = false,
  includeInlayFunctionParameterTypeHints = true,
  includeInlayVariableTypeHints = true,
  includeInlayVariableTypeHintsWhenTypeMatchesName = false,
  includeInlayPropertyDeclarationTypeHints = true,
  includeInlayFunctionLikeReturnTypeHints = true,
  includeInlayEnumMemberValueHints = true,
}

local settings = {
  Lua = {
    runtime = { version = 'LuaJIT' },
    diagnostics = { globals = { 'vim' } },
    workspace = { library = vim.api.nvim_get_runtime_file('', true) },
  },
  gopls = {
    usePlaceholders = true,
    staticcheck = true,
    analyses = {
      nilness = true,
      unusedparams = true,
      unusedwrite = true,
      useany = true,
      shadow = false,
    },
    hints = {
      assignVariableTypes = true,
      compositeLiteralFields = false,
      constantValues = true,
      functionTypeParameters = true,
      parameterNames = true,
    },
    directoryFilters = {
      '-.git',
      '-vendor',
      '-**/node_modules',
    },
  },
  yaml = { keyOrdering = false },
  typescript = { inlayHints = inlay_hints },
  javascript = { inlayHints = inlay_hints },
  basedpyright = {
    analysis = {
      autoSearchPaths = true,
      diagnosticMode = 'openFilesOnly',
    },
    disableTaggedHints = true,
  },
}

local emmet_filetypes = {
  'astro',
  'css',
  'eruby',
  'html',
  'htmldjango',
  'javascriptreact',
  'less',
  'pug',
  'sass',
  'scss',
  'svelte',
  'typescriptreact',
  'vue',
  'gohtmltmpl',
}

local server_overrides = {
  emmet_ls = { filetypes = emmet_filetypes },
  html = { filetypes = { 'html', 'gohtmltmpl' } },
}

function M.setup()
  local capabilities = require('blink.cmp').get_lsp_capabilities()

  -- Use a loop to conveniently call 'setup' on multiple servers and
  -- map buffer local keybindings when the language server attaches
  for _, server in ipairs(toolchain.servers) do
    local name = server.name
    local config = { on_attach = on_attach, settings = settings, capabilities = capabilities }
    local overrides = server_overrides[name]
    if overrides then
      config = vim.tbl_deep_extend('force', config, overrides)
    end
    vim.lsp.enable(name)
    vim.lsp.config(name, config)
  end
end

return M
