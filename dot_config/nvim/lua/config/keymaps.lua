-- Keymaps are loaded on the VeryLazy event.
-- LazyVim defaults: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

-- Zed's cmd-p / cmd-shift-p, on keys a terminal can send
vim.keymap.set("n", "<C-p>", function() Snacks.picker.files() end, { desc = "Find Files (Zed cmd-p)" })
vim.keymap.set("n", "<leader>P", function() Snacks.picker.commands() end, { desc = "Command Palette (Zed cmd-shift-p)" })
