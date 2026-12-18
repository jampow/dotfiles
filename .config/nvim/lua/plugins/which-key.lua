-- ============================================================================
-- which-key.nvim — mostra os atalhos disponíveis enquanto você digita
-- Documentação: :help which-key  |  https://github.com/folke/which-key.nvim
--
-- Ao apertar <Espaço> e esperar um instante, aparece um menu com todos os
-- atalhos do leader e suas descrições (as que passamos em `desc` nos keymaps).
-- ============================================================================

vim.pack.add({
  { src = "https://github.com/folke/which-key.nvim" },
})

require("which-key").setup({
  preset = "classic", -- visual "clássico" (alternativas: "modern", "helix")
})
