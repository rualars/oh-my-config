-- Docs: https://neovim.io/doc/user/map.html
-- LazyVim keymaps: https://lazyvim.org/keymaps

local map = vim.keymap.set

vim.g.mapleader = " "

-- ── Insert mode ──────────────────────────────────────────────────────────────
map("i", "jk", "<ESC>")

-- ── Normal mode ──────────────────────────────────────────────────────────────
map("n", "<CR>", "o<ESC>")
map("n", "H", "g^")
map("n", "L", "g$")
map("n", "*", "*Nzz")

-- Window navigation
map("n", "<Leader>wl", "<C-w>l")
map("n", "<Leader>wk", "<C-w>k")
map("n", "<Leader>wj", "<C-w>j")
map("n", "<Leader>wh", "<C-w>h")

-- Window resize
map("n", "<A-Left>",  "<cmd>vertical resize -2<cr>", { desc = "Decrease Window Width" })
map("n", "<A-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase Window Width" })
map("n", "<A-Up>",    "<cmd>resize +2<cr>",          { desc = "Increase Window Height" })
map("n", "<A-Down>",  "<cmd>resize -2<cr>",          { desc = "Decrease Window Height" })

-- Buffer
map("n", "<Right>", "]b")
map("n", "<Left>", "[b")

-- ── Visual mode ──────────────────────────────────────────────────────────────
map("v", "H", "g^")
map("v", "L", "g$")
map("v", "<C-c>", '"+y')

-- ── Motion ───────────────────────────────────────────────────────────────────
map({ "n", "v" }, "j", "gj")
map({ "n", "v" }, "k", "gk")

-- ── Command mode ─────────────────────────────────────────────────────────────
map("c", "<C-v>", "<C-r>+")
