-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Map ; to : for easier command mode access
vim.keymap.set("n", ";", ":", { desc = "Enter command mode" })

-- Copy whole buffer to system clipboard
vim.keymap.set("n", "<C-c>", "<cmd>%y+<CR>", { desc = "Copy whole buffer to clipboard" })
