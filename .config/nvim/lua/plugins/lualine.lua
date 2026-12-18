-- ============================================================================
-- lualine.nvim — barra de status (statusline) escrita em Lua
-- Documentação: :help lualine  |  https://github.com/nvim-lualine/lualine.nvim
--
-- A barra é dividida em seções: a (esquerda), b, c ... x, y, z (direita).
-- Cada seção recebe uma lista de "componentes" (strings prontas ou funções).
-- ============================================================================

vim.pack.add({
  { src = "https://github.com/nvim-lualine/lualine.nvim" },
})

require("lualine").setup({
  options = {
    theme = "auto", -- segue o tema de cores ativo (tokyonight)
    icons_enabled = false, -- sem Nerd Font instalada; mude para true se instalar uma
    component_separators = { left = "|", right = "|" },
    section_separators = { left = "", right = "" }, -- sem setas/powerline
    globalstatus = true, -- uma única barra embaixo para todas as janelas
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch", "diff", "diagnostics" }, -- branch/diff precisam de gitsigns
    lualine_c = { { "filename", path = 1 } }, -- path = 1: caminho relativo à pasta do projeto
    lualine_x = { "filetype" },
    lualine_y = { "progress" },
    lualine_z = { "location" },
  },
})
