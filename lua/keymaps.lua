-- Global keymaps
local map = vim.keymap.set

-- Example: better escape in insert mode
map("i", "jk", "<Esc>", { desc = "Exit insert mode" })

-- Leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "