local M = {}
local dap = require('dap')
local dapui = require('dapui')
local dap_tools = require('toolchain').dap

function M.setup()
  dapui.setup()

  vim.g.dapStatus = false

  vim.fn.sign_define('DapBreakpoint', { text = '', texthl = 'Error', linehl = '', numhl = '' })

  dap.adapters.codelldb = {
    type = 'server',
    port = '${port}',
    executable = {
      command = dap_tools.codelldb.command,
      args = { '--port', '${port}' },
    },
  }

  dap.adapters.cppdbg = {
    id = 'cppdbg',
    type = 'executable',
    command = dap_tools.cppdbg.command,
  }

  dap.configurations.cpp = {
    {
      name = 'Launch file',
      type = 'cppdbg',
      request = 'launch',
      program = function()
        return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
      end,
      cwd = '${workspaceFolder}',
      stopAtEntry = true,
    },
    {
      name = 'Attach to gdbserver :1234',
      type = 'cppdbg',
      request = 'launch',
      MIMode = 'gdb',
      miDebuggerServerAddress = 'localhost:1234',
      miDebuggerPath = '/usr/bin/gdb',
      cwd = '${workspaceFolder}',
      program = function()
        return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
      end,
    },
  }
  dap.configurations.c = dap.configurations.cpp
  dap.configurations.rust = dap.configurations.cpp

  dap.adapters.node = {
    type = 'executable',
    command = dap_tools.node.command,
  }

  dap.configurations.javascript = {
    {
      name = 'Launch',
      type = 'node',
      request = 'launch',
      program = '${file}',
      cwd = vim.fn.getcwd(),
      sourceMaps = true,
      protocol = 'inspector',
      console = 'integratedTerminal',
    },
    {
      name = 'Attach to process',
      type = 'node',
      request = 'attach',
      processId = require('dap.utils').pick_process,
    },
  }
end

function M.DapToggle()
  dapui.toggle()
  if vim.g.dapStatus then
    dap.terminate()
  else
    dap.continue()
  end
  vim.g.dapStatus = not vim.g.dapStatus
end

return M
