-- ============================================================================
-- Tema de cores — primeiro plugin instalado com o vim.pack (nativo)
-- Documentação: :help vim.pack  |  :help vim.pack-examples
--
-- Como funciona:
--   1. vim.pack.add() clona o plugin com git (na primeira vez) em
--      ~/.local/share/nvim/site/pack/core/opt/<nome> e o carrega na hora.
--   2. A revisão instalada fica registrada em nvim-pack-lock.json (na pasta
--      desta config). Commite esse arquivo junto com a config.
--   3. Para atualizar depois: :packupdate  -> revisa o diff -> :write confirma.
-- ============================================================================

vim.pack.add({
  { src = "https://github.com/folke/tokyonight.nvim" },
})

-- Configuração do tema (precisa vir antes de :colorscheme)
require("tokyonight").setup({
  style = "night",     -- variantes: "night", "storm", "day", "moon"
  transparent = false, -- true deixa o fundo do terminal aparecer
  styles = {
    comments = { italic = true },
    keywords = { italic = true },
  },
})

vim.cmd.colorscheme("tokyonight")
