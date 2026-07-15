vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.termguicolors = true
vim.o.clipboard = 'unnamedplus'
vim.o.mouse = 'a'
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true
vim.o.wrap = false
vim.opt.formatoptions:remove({ 'c', 'r', 'o' })
vim.g.mapleader = ' '
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.autoformat = false

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Splits
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Persistent undo
vim.opt.undofile = true

-- Faster CursorHold for LSP diagnostics / gitsigns
vim.opt.updatetime = 50

-- Prevent layout shift with signcolumn always on
vim.opt.signcolumn = 'yes'

-- Keep context around cursor
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
