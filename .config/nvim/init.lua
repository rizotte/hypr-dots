vim.g.lspconfig_format_on_save = true
-- это выключит все сообщения о "deprecated" фичах
vim.deprecate = function() end

vim.g.mapleader = " "
vim.g.maplocalleader = " "
require("core.keymaps")
require("core.options")

-- установка lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup("plugins", {
  -- принудительно отключаем luarocks
  rocks = {
    enabled = false,
  },
})
