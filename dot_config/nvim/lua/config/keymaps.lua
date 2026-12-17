-- Keymaps are loaded on the VeryLazy event.
-- LazyVim defaults: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

-- Zed's cmd-p / cmd-shift-p, on keys a terminal can send.
-- LazyVim.pick uses whichever picker is enabled (fzf-lua here).
vim.keymap.set("n", "<C-p>", LazyVim.pick("files"), { desc = "Find Files (Zed cmd-p)" })
vim.keymap.set("n", "<leader>P", LazyVim.pick("commands"), { desc = "Command Palette (Zed cmd-shift-p)" })
