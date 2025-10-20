-- ThePrimeagen-style keymaps (simple and fast)

vim.g.mapleader = " "

local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- jk to escape insert mode
keymap("i", "jk", "<ESC>", opts)

-- Save and quit
keymap("n", "<leader>w", ":w<CR>", opts)
keymap("n", "<leader>q", ":q<CR>", opts)

-- Navigate between splits
keymap("n", "<C-h>", "<C-w>h", opts)
keymap("n", "<C-j>", "<C-w>j", opts)
keymap("n", "<C-k>", "<C-w>k", opts)
keymap("n", "<C-l>", "<C-w>l", opts)

-- Resize splits
keymap("n", "<A-h>", ":vertical resize -2<CR>", opts)
keymap("n", "<A-l>", ":vertical resize +2<CR>", opts)
keymap("n", "<A-j>", ":resize +2<CR>", opts)
keymap("n", "<A-k>", ":resize -2<CR>", opts)

-- Navigate buffers
keymap("n", "<S-l>", ":bnext<CR>", opts)
keymap("n", "<S-h>", ":bprevious<CR>", opts)

-- Clear search highlight
keymap("n", "<leader>h", ":nohlsearch<CR>", opts)


-- Better terminal navigation
vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], { noremap = true })          -- Esc = leave terminal insert mode
vim.keymap.set('t', '<C-h>', [[<Cmd>wincmd h<CR>]], { noremap = true })   -- move left
vim.keymap.set('t', '<C-j>', [[<Cmd>wincmd j<CR>]], { noremap = true })   -- move down
vim.keymap.set('t', '<C-k>', [[<Cmd>wincmd k<CR>]], { noremap = true })   -- move up
vim.keymap.set('t', '<C-l>', [[<Cmd>wincmd l<CR>]], { noremap = true })   -- move right


-- From terminal, jump back to the file above
vim.keymap.set('t', '<C-k>', [[<C-\><C-n><C-w>k]], { noremap = true, silent = true })

--from terminal , jump back to terminal 
vim.keymap.set('t', '<C-j>', [[<C-\><C-n><C-w>j]], { noremap = true, silent = true })




