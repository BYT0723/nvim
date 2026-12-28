local M = {}

M.servers = {
  { name = 'basedpyright', mason = 'basedpyright' },
  { name = 'bashls', mason = 'bash-language-server' },
  { name = 'buf_ls', mason = 'buf' },
  { name = 'clangd' },
  { name = 'cssls', mason = 'css-lsp' },
  { name = 'dockerls', mason = 'dockerfile-language-server' },
  { name = 'docker_compose_language_service', mason = 'docker-compose-language-service' },
  { name = 'dotls', mason = 'dot-language-server' },
  { name = 'emmet_ls', mason = 'emmet-ls' },
  { name = 'gopls' },
  { name = 'jsonls', mason = 'json-lsp' },
  { name = 'lua_ls', mason = 'lua-language-server' },
  { name = 'marksman', mason = 'marksman' },
  { name = 'systemd_lsp' }, -- installed via cargo
  { name = 'rust_analyzer', mason = 'rust-analyzer' },
  { name = 'ts_ls', mason = 'typescript-language-server' },
  { name = 'gdscript' }, -- non-installation server
}

M.dap = {
  codelldb = { command = 'codelldb', mason = 'codelldb' },
  cppdbg = { command = 'OpenDebugAD7', mason = 'cpptools' },
  node = { command = 'js-debug-adapter', mason = 'js-debug-adapter' },
}

M.extra_mason_packages = {
  -- installed but not enabled as LSP servers
  'eslint-lsp',
  'html-lsp',
  'taplo',
  'vim-language-server',
  'vue-language-server',
  'yaml-language-server',
  --- DAP
  'delve',
  -- Linter
  'actionlint',
  'alex',
  'checkmake',
  'codespell',
  'eslint_d',
  'hadolint',
  'proselint',
  'protolint',
  'pylint',
  'sqruff',
  'sqlfluff',
  -- Formatter
  'impl',
  'prettierd',
  'shfmt',
  'stylua',
}

function M.mason_packages()
  local packages = {}
  local seen = {}

  local function add(name)
    if name and not seen[name] then
      seen[name] = true
      table.insert(packages, name)
    end
  end

  for _, server in ipairs(M.servers) do
    add(server.mason)
  end
  for _, dap in pairs(M.dap) do
    add(dap.mason)
  end
  for _, name in ipairs(M.extra_mason_packages) do
    add(name)
  end

  return packages
end

return M
