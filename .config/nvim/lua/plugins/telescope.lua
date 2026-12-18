-- ============================================================================
-- Telescope — busca difusa (fuzzy finder) de arquivos, texto, buffers e ajuda
-- Documentação: :help telescope  |  https://github.com/nvim-telescope/telescope.nvim
--
-- Dependências: plenary.nvim (biblioteca Lua usada pelo Telescope)
-- Ferramentas do sistema: rg (live_grep) e fd (find_files) — já instalados.
-- ============================================================================

vim.pack.add({
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  { src = "https://github.com/nvim-telescope/telescope.nvim" },
})

require("telescope").setup({
  defaults = {
    -- Pastas que nunca queremos ver nos resultados (padrões Lua)
    file_ignore_patterns = { "node_modules", "%.git/", "dist/", "build/", "coverage/" },
  },
  pickers = {
    -- Mostra também arquivos ocultos (.env, .eslintrc, .github/...) em find_files
    find_files = { hidden = true },
  },
})

local builtin = require("telescope.builtin")
local map = vim.keymap.set

-- Atalhos do leader (o which-key vai listá-los automaticamente)
map("n", "<leader>ff", builtin.find_files, { desc = "Telescope: buscar arquivos" })
map("n", "<leader>fg", builtin.live_grep, { desc = "Telescope: buscar texto (grep ao vivo)" })
map("n", "<leader>fw", builtin.grep_string, { desc = "Telescope: buscar palavra sob o cursor" })
map("n", "<leader>fb", builtin.buffers, { desc = "Telescope: buffers abertos" })
map("n", "<leader>fr", builtin.oldfiles, { desc = "Telescope: arquivos recentes" })
map("n", "<leader>fh", builtin.help_tags, { desc = "Telescope: ajuda (:help)" })
