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
keymap("n", "<A-l>", ":bnext<CR>", { desc = "Next buffer" })
keymap("n", "<A-h>", ":bprevious<CR>", { desc = "Previous buffer" })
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

-- Filetype switching
keymap("n", "<leader>st", ":Telescope filetypes<CR>", { desc = "Switch filetype" })

-- Indentation cycling: 2sp → 4sp → tabs → 2sp...
keymap("n", "<leader>si", function()
  local modes = {
    { label = "2 spaces", ts = 2, sw = 2, et = true },
    { label = "4 spaces", ts = 4, sw = 4, et = true },
    { label = "tabs (4)",  ts = 4, sw = 4, et = false },
  }
  local current = (vim.bo.tabstop or 2) .. (vim.bo.expandtab and "s" or "t")
  local next

  for i, m in ipairs(modes) do
    if m.ts .. (m.et and "s" or "t") == current then
      next = modes[i % #modes + 1]
      break
    end
  end
  if not next then next = modes[1] end

  vim.bo.tabstop    = next.ts
  vim.bo.shiftwidth = next.sw
  vim.bo.expandtab  = next.et
  vim.bo.softtabstop = next.ts
  print("Indent: " .. next.label)
end, { desc = "Cycle indent: 2sp → 4sp → tabs" })

-- lazygit
keymap("n", "<leader>lg", ":LazyGit<CR>", { noremap = true, silent = true, desc = "Open LazyGit" })
keymap("n", "<leader>lo", ":DiffviewOpen<CR>", { noremap = true, silent = true, desc = "Diff view Open" })

-- Move lines in normal mode
keymap("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
keymap("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })

-- Cycle mode: Normal ↔ Insert, escape from Visual
keymap({"n", "i", "v"}, "<leader><Tab>", function()
  local mode = vim.fn.mode()
  if mode == "n" then
    -- Normal → Insert
    vim.api.nvim_input("i")
  elseif mode == "i" then
    -- Insert → Normal
    vim.api.nvim_input("<Esc>")
  elseif mode == "v" or mode == "V" or mode == "\22" then
    -- Visual (char/line/block) → Normal
    vim.api.nvim_input("<Esc>")
  end
end, { desc = "Normal ↔ Insert, escape from Visual" })
