-- ============================================================================
-- neo-tree.nvim — árvore lateral de arquivos (estilo VS Code)
-- Documentação: :help neo-tree  |  https://github.com/nvim-neo-tree/neo-tree.nvim
--
-- Dependências: plenary.nvim (já instalado pelo Telescope) e nui.nvim.
-- Dentro da árvore: Enter abre, a cria, d apaga, r renomeia, c copia,
-- x corta, p cola, H mostra/oculta ocultos, ? mostra todos os atalhos.
-- ============================================================================

vim.pack.add({
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  { src = "https://github.com/MunifTanjim/nui.nvim" },
  { src = "https://github.com/nvim-neo-tree/neo-tree.nvim" },
})

require("neo-tree").setup({
  close_if_last_window = true, -- fecha o Neovim se só sobrar a janela da árvore
  popup_border_style = "rounded",
  enable_git_status = true,
  enable_diagnostics = true,
  default_component_configs = {
    icon = { enabled = false }, -- sem Nerd Font instalada; mude para true se instalar uma
  },
  filesystem = {
    -- Mostra .env, .eslintrc, .github etc., mas esconde o que está no .gitignore
    filtered_items = {
      hide_dotfiles = false,
      hide_gitignored = true,
      hide_by_name = { "node_modules" },
    },
    follow_current_file = { enabled = true }, -- destaca o arquivo aberto no editor
    use_libuv_file_watcher = true, -- atualiza a árvore quando algo muda no disco
  },
  window = {
    width = 32,
  },
})

local map = vim.keymap.set

map("n", "<leader>e", "<cmd>Neotree toggle<CR>", { desc = "Neo-tree: abrir/fechar árvore" })
map("n", "<leader>E", "<cmd>Neotree reveal<CR>", { desc = "Neo-tree: revelar arquivo atual" })
map("n", "<leader>ge", "<cmd>Neotree git_status<CR>", { desc = "Neo-tree: status do git" })
