-- user/keymaps.lua
local map = vim.keymap.set
vim.g.mapleader = " "
vim.g.maplocalleader = " "
map("n", "<leader>pv", vim.cmd.Ex, { desc = "Abrir explorador de arquivos (Ex)" })
map("n", "<leader>w", vim.cmd.w, { desc = "Salvar arquivo" })
map("n", "<leader>q", vim.cmd.q, { desc = "Fechar janela" })
map("n", "<leader>Q", vim.cmd.qa, { desc = "Sair do Neovim" })
map("n", "<C-h>", "<C-w>h", { desc = "Mover para janela esquerda" })
map("n", "<C-j>", "<C-w>j", { desc = "Mover para janela abaixo" })
map("n", "<C-k>", "<C-w>k", { desc = "Mover para janela acima" })
map("n", "<C-l>", "<C-w>l", { desc = "Mover para janela direita" })
map("v", "<", "<gv", { desc = "Indentação para esquerda (mantém seleção)" })
map("v", ">", ">gv", { desc = "Indentação para direita (mantém seleção)" })
map("n", "<leader>nh", ":nohl<CR>", { desc = "Remover destaque de busca" })
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Sair do modo Terminal" })
map("n", "<leader>t", ":term<CR>", { desc = "Abrir Terminal" })
