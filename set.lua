vim.g.mapleader = ","
vim.g.maplocalleader = ","

vim.opt.timeoutlen = 500

vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.smarttab = true
vim.opt.list = true
-- vim.opt.listchars = "eol:.,tab:>-,trail:~,extends:>,precedes:<"
vim.opt.listchars = "eol:⏎,tab:↦ ,trail:,extends:>,precedes:<"

vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.cursorline = true
vim.opt.signcolumn = "yes:1"
vim.opt.scrolloff = 8
vim.opt.showcmd = true
-- 
-- vim.opt.swapfile = false
-- vim.opt.backup = false
-- vim.opt.undodir = os.getenv("HOME") .. "/.config/nvim/undodir"
-- vim.opt.undofile = true
-- vim.opt.clipboard = "unnamed"
-- 
vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase =true
 
vim.opt.termguicolors = true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.mouse = 'a'

vim.opt.showmode = false

vim.api.nvim_exec2('language en_US.UTF-8', {})

