
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end

vim.opt.rtp:prepend(lazypath)

local plugin_specs = require(PKNAME .. ".plugins")


-- Setup lazy.nvim
require("lazy").setup({
  -- spec="core.plugins",
  spec = plugin_specs,
  ui = {
    title = "Plugin Manager",
    -- border = "rounded",
    -- title_pos = "center",
  },
  rocks = {
    enabled = false,
    hererocks = false,
  },
  install = {
    -- colorscheme = { "tokyonight", "habamax" }
  },
  -- automatically check for plugin updates
  checker = { enabled = true },
  change_detection = { notify = true },
})

