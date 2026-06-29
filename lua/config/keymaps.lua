-- Key mappings configuration
-- ~/.config/nvim/lua/config/keymaps.lua

local keymap = vim.keymap.set

-- General keymaps
keymap("n", "<leader>w", ":w<CR>", { desc = "Save file" })
keymap("n", "<leader>q", ":q<CR>", { desc = "Quit" })
keymap("n", "<leader>x", ":x<CR>", { desc = "Save and quit" })

-- Window navigation
keymap("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
keymap("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
keymap("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
keymap("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- Window resizing
keymap("n", "<C-Up>", ":resize +2<CR>", { desc = "Increase window height" })
keymap("n", "<C-Down>", ":resize -2<CR>", { desc = "Decrease window height" })
keymap("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
keymap("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })

-- Buffer navigation
<<<<<<< HEAD
keymap("n", "<A-l>", ":bnext<CR>", { desc = "Next buffer" })
keymap("n", "<A-h>", ":bprevious<CR>", { desc = "Previous buffer" })
=======
-- KEY ALT = A
keymap("n", "<A-l>", ":bnext<CR>", { desc = "Next buffer" })
keymap("n", "<A-h>", ":bprev<CR>", { desc = "Previous buffer" })
>>>>>>> 98b00bda9fe1525601947bdb7de463facfa7e745
keymap("n", "<leader>bd", ":bdelete<CR>", { desc = "Delete buffer" })

-- Clear search highlighting
keymap("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlights" })

-- Better indenting
keymap("v", "<", "<gv", { desc = "Indent left" })
keymap("v", ">", ">gv", { desc = "Indent right" })

-- Move text up and down
keymap("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move text down" })
keymap("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move text up" })

-- File explorer
keymap("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Toggle file explorer" }) 

-- Telescope
keymap("n", "<leader>ff", ":Telescope find_files<CR>", { desc = "Find files" })
keymap("n", "<leader>fg", ":Telescope live_grep<CR>", { desc = "Live grep" })
keymap("n", "<leader>fb", ":Telescope buffers<CR>", { desc = "Find buffers" })
keymap("n", "<leader>fw", ":Telescope grep_string<CR>", { desc = "Find words" })
keymap("n", "<leader>fh", ":Telescope help_tags<CR>", { desc = "Help tags" })

-- lazygit
<<<<<<< HEAD
keymap("n", "<leader>lg", ":LazyGit<CR>", { noremap = true, silent = true, desc = "Open LazyGit" })

-- Move lines in normal mode
keymap("n", "<A-j>", ":m .+1<CR>", { desc = "Move line down" })
keymap("n", "<A-k>", ":m .-2<CR>", { desc = "Move line up" })
=======
keymap("n", "<leader>lg", ":LazyGit<CR>", { noremap = True, silent = True, desc = "Open LazyGit" })

-- lines
keymap("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
keymap("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })
>>>>>>> 98b00bda9fe1525601947bdb7de463facfa7e745
