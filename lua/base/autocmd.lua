local filetypes = {
  sh = { '.aliases', '.secret' },
}

for key, value in pairs(filetypes) do
  for _, pattern in ipairs(value) do
    vim.api.nvim_create_autocmd({ 'BufRead', 'BufNewFile' }, {
      pattern = pattern,
      callback = function()
        vim.bo.filetype = key
      end,
    })
  end
end

-- The global indentation is 4 spaces, but some languages are more suitable for 2 spaces indentation
-- Flexible setting of 2 space indentation according to different languages
vim.api.nvim_create_autocmd('FileType', {
  pattern = {
    'c',
    'cpp',
    'css',
    'gohtmltmpl',
    'html',
    'javascript',
    'json',
    'less',
    'lua',
    'markdown',
    'scss',
    'typescript',
    'vue',
    'yaml',
  },
  callback = function()
    vim.bo.shiftwidth = 2
    vim.bo.tabstop = 2
  end,
})

-- 当文件过大时，关闭语法高亮
-- When the file is too large, turn off the grammar highlight
vim.api.nvim_create_autocmd('BufReadPre', {
  pattern = '*',
  callback = function()
    local file_size = vim.fn.getfsize(vim.fn.expand('%'))
    if file_size > 1 * 1024 * 1024 then
      vim.treesitter.stop()
    end
  end,
})

-- auto set markdown
vim.api.nvim_create_autocmd('FileType', { pattern = { 'markdown' }, command = 'setlocal conceallevel=2' })
vim.api.nvim_create_autocmd('FileType', { pattern = { 'markdown' }, command = 'setlocal wrap' })

vim.api.nvim_create_autocmd('RecordingEnter', {
  callback = function()
    vim.notify('󰑋 ' .. vim.fn.reg_recording() .. ' recording...')
  end,
})

vim.api.nvim_create_autocmd('RecordingLeave', {
  callback = function()
    vim.notify('󰑋 ' .. vim.fn.reg_recording() .. ' done.')
  end,
})

-- 当aerc等邮件客户端打开时,关闭状态栏
-- When AERC and other mail clients are opened, turn off the status bar
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'mail',
  callback = function()
    vim.opt.showtabline = 0
  end,
})
