-- init.lua: Modular Neovim Configuration

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
    vim.fn.system({
        'git', 
        'clone', 
        '--filter=blob:none',
        'https://github.com/folke/lazy.nvim.git',
        '--branch=stable', lazypath,
    })
end

vim.opt.rtp:prepend(lazypath)

-- Load configuration modules
-- Place each file under ~/.config/nvim/lua/config/
require('config.plugins')      -- Plugin specifications
require('config.settings')     -- Basic vim options
require('config.keymaps')      -- Key mappings
require('config.lsp')          -- LSP and completion
require('config.autocmds')     -- Autocommands and filetype plugins
require('config.ui')           -- UI plugins (lualine, bufferline, gitsigns, nvim-tree)

-- End of init.lua
