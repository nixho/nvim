-- init.lua: Modular Neovim Configuration

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.loop.fs_stat(lazypath) then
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
require('config.plugins')    -- Plugin specifications
require('config.settings')   -- Basic vim options
require('config.keymaps')    -- Key mappings
require('config.treesitter') -- Tree-sitter setup
require('config.lsp')        -- LSP and completion
require('config.ui')         -- UI plugins: statusline, bufferline, etc.
require('config.autocmds')   -- Autocommands and filetype plugins

-- End of init.lua
