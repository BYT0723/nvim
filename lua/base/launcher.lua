local M = {}

local util = require('base.util')
local shellescape = vim.fn.shellescape

local VimCommands = {
  ['vim'] = 'source %',
  ['lua'] = 'luafile %',
  ['markdown'] = 'MarkdownPreviewToggle',
}

-- Map file types to corresponding commands
local function runFileCmd(type)
  local relativePath = util.relative_path()
  local relativePathExclueName = util.relative_path_ex_name()
  local filenameExcludeSuffix = util.filename_ex_suffix()

  local cmd = ''
  if type == 'c' or type == 'cpp' then
    local compiler = type == 'c' and 'gcc' or 'g++'
    -- Create a directory to store binaries
    local binDir = util.cwd() .. '/.bin'
    if vim.fn.isdirectory(binDir) == 0 then
      vim.fn.mkdir(binDir)
    end
    local binary = shellescape(binDir .. '/' .. filenameExcludeSuffix)
    cmd = string.format('%s -o %s %s && %s', compiler, binary, shellescape(relativePath), binary)
  elseif type == 'rust' then
    cmd = 'cargo run'
  elseif type == 'go' then
    cmd = 'go run ' .. shellescape(relativePath)
  elseif type == 'sh' or type == 'bash' then
    cmd = 'bash ' .. shellescape(relativePath)
  elseif type == 'zsh' then
    cmd = 'zsh ' .. shellescape(relativePath)
  elseif type == 'javascript' or type == 'typescript' then
    cmd = 'node ' .. shellescape(relativePath)
  elseif type == 'html' then
    cmd = 'surf ' .. shellescape(relativePath)
  elseif type == 'python' then
    cmd = 'python ' .. shellescape(relativePath)
  elseif type == 'proto' then
    cmd = 'protoc --proto_path='
      .. shellescape(relativePathExclueName)
      .. ' --go-grpc_out='
      .. shellescape(relativePathExclueName .. '/pb')
      .. ' '
      .. shellescape(relativePath)
  elseif type == 'gdscript' then
    cmd = 'godot ' .. shellescape(relativePath)
  end
  return cmd
end

-- run file
function M.runFile()
  local filetype = vim.bo.filetype
  local cmd = VimCommands[filetype]
  if cmd ~= nil and cmd ~= '' then
    vim.cmd(cmd)
    return
  end

  if filetype == 'dot' then
    vim.cmd('!vimdot ' .. shellescape(vim.fn.expand('%:p')) .. ' &')
    return
  end

  cmd = runFileCmd(filetype)
  if cmd == '' then
    vim.notify('No run command for filetype: ' .. (filetype == '' and '[none]' or filetype), vim.log.levels.WARN)
    return
  end

  local win, _ = Snacks.terminal.get(nil, { start_insert = false })
  win:show()
  vim.fn.chansend(vim.api.nvim_buf_get_var(win.buf, 'terminal_job_id'), cmd .. '\n')
end

return M
