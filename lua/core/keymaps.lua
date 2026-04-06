-- lua/core/keymaps.lua

local map = vim.keymap.set

-- Leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- ============
-- Normal mode
-- ============

-- Better window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Move to left split" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right split" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to bottom split" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to top split" })

-- Resize splits
map("n", "<C-Up>",    "<cmd>resize +2<cr>",          { desc = "Increase split height" })
map("n", "<C-Down>",  "<cmd>resize -2<cr>",          { desc = "Decrease split height" })
map("n", "<C-Left>",  "<cmd>vertical resize -2<cr>", { desc = "Decrease split width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase split width" })

-- Buffer navigation
map("n", "<S-l>", "<cmd>bnext<cr>",     { desc = "Next buffer" })
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev buffer" })
map("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Delete buffer" })

-- Move lines up/down
map("n", "<A-j>", "<cmd>m .+1<cr>==",  { desc = "Move line down" })
map("n", "<A-k>", "<cmd>m .-2<cr>==",  { desc = "Move line up" })

-- Keep cursor centered when jumping
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down centered" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up centered" })
map("n", "n",     "nzzzv",   { desc = "Next search result centered" })
map("n", "N",     "Nzzzv",   { desc = "Prev search result centered" })

-- Clear search highlight
map("n", "<leader>nh", "<cmd>nohl<cr>", { desc = "Clear search highlight" })

-- Don't yank on paste (keep register clean)
map("n", "x", '"_x', { desc = "Delete without yanking" })

-- Better indenting (stay in visual mode)
map("n", "<", "<<", { desc = "Unindent" })
map("n", ">", ">>", { desc = "Indent" })

-- Splits
map("n", "<leader>sv", "<C-w>v",          { desc = "Split vertically" })
map("n", "<leader>sh", "<C-w>s",          { desc = "Split horizontally" })
map("n", "<leader>se", "<C-w>=",          { desc = "Equalize splits" })
map("n", "<leader>sx", "<cmd>close<cr>",  { desc = "Close split" })

-- Quick save & quit
map("n", "<leader>w", "<cmd>w<cr>",  { desc = "Save" })
map("n", "<leader>q", "<cmd>q<cr>",  { desc = "Quit" })
map("n", "<leader>Q", "<cmd>qa<cr>", { desc = "Quit all" })

-- ============
-- Visual mode
-- ============

-- Stay in visual mode after indenting
map("v", "<", "<gv", { desc = "Unindent" })
map("v", ">", ">gv", { desc = "Indent" })

-- Move selected lines up/down
map("v", "<A-j>", ":m '>+1<cr>gv=gv", { desc = "Move selection down" })
map("v", "<A-k>", ":m '<-2<cr>gv=gv", { desc = "Move selection up" })

-- Don't yank on paste over selection
map("v", "p", '"_dP', { desc = "Paste without yanking selection" })
