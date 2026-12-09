-- Bootstrap Lazy
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({ 'git', 'clone', '--filter=blob:none', 'https://github.com/folke/lazy.nvim.git', '--branch=stable', lazypath })
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup('user.plugins', {
  checker = {
    enabled = true,
    notify = false,
  },
  change_detection = {
    notify = false,
  },
  -- install = {
  --   colorscheme = { 'catppuccin' },
  -- },
})
if vim.env.DESKTOP_THEME == 'hyprcat' then
  vim.cmd.colorscheme('catppuccin-mocha')
else
  vim.cmd.colorscheme('react-theme')
end
-- vim.cmd.colorscheme('react-theme')
