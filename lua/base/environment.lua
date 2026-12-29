-- 设置英文环境
pcall(function()
  vim.cmd('language en_US.UTF-8')
end)

-- fix nvim-notify bug
vim.o.termguicolors = true

-- 交换文件
vim.o.swapfile = false
-- 忽略大小写
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.showmatch = true
-- 隐藏底部模式显示， like "-- INSERT --"
vim.o.showmode = false
-- 折叠
vim.o.wrap = false
-- 高亮行
vim.o.cursorline = true

vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.expandtab = true

-- 相对行号
vim.o.number = true
vim.o.relativenumber = true
-- 系统剪贴板
vim.o.clipboard = 'unnamedplus'

-- neovide
if vim.g.neovide then
  vim.g.neovide_opacity = 0.9
  vim.g.neovide_floating_shadow = false
  vim.g.neovide_hide_mouse_when_typing = true
  vim.g.neovide_confirm_quit = true
  vim.o.guifont = 'CaskaydiaCove Nerd Font:h12'
  -- vim.o.linespace = 1
end

vim.g.lsp_inlay_hint_enabled = true

vim.g.do_filetype_lua = true
vim.g.did_load_filetypes = false

-- 显示不可见字符
vim.o.list = true
vim.opt.listchars = {
  tab = '  ',
  space = '·',
  trail = ' ',
  extends = '',
  precedes = '',
  nbsp = '·',
  eol = '↴',
}

vim.opt.guicursor = 'n-v:block,c-i-ci-ve:ver25,r-cr:hor20,o:hor50'
