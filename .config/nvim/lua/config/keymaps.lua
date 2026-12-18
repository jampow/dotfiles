-- ============================================================================
-- Atalhos (vim.keymap.set)
-- Documentação: :help vim.keymap.set  |  :help <leader>
-- O <leader> é a barra de espaço; para listar todos: :map <leader>
-- ============================================================================

vim.g.mapleader = " "        -- barra de espaço como tecla líder
vim.g.maplocalleader = " "

-- map(modo, atalho, ação, opções)
local map = vim.keymap.set

-- Utilidades -----------------------------------------------------------------
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Limpar destaque da busca" })

-- Salvar e sair --------------------------------------------------------------
map({ "n", "x" }, "<leader>w", "<cmd>write<CR>", { desc = "Salvar arquivo" })
map("n", "<leader>q", "<cmd>quit<CR>", { desc = "Fechar janela atual" })
map("n", "<leader>Q", "<cmd>quitall<CR>", { desc = "Fechar todas as janelas" })

-- Janelas (splits) -----------------------------------------------------------
map("n", "<C-h>", "<C-w>h", { desc = "Ir para a janela à esquerda" })
map("n", "<C-j>", "<C-w>j", { desc = "Ir para a janela abaixo" })
map("n", "<C-k>", "<C-w>k", { desc = "Ir para a janela acima" })
map("n", "<C-l>", "<C-w>l", { desc = "Ir para a janela à direita" })
map("n", "<leader>sv", "<C-w>v", { desc = "Dividir janela verticalmente" })
map("n", "<leader>sh", "<C-w>s", { desc = "Dividir janela horizontalmente" })

-- Buffers --------------------------------------------------------------------
-- H e L (Shift+h / Shift+l) trocam de buffer, como em configs populares.
-- gg e G continuam indo ao topo/fim do arquivo, e :b <nome> vai direto a um.
map("n", "H", "<cmd>bprevious<CR>", { desc = "Buffer anterior" })
map("n", "L", "<cmd>bnext<CR>", { desc = "Próximo buffer" })
