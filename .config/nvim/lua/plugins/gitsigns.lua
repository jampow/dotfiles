-- ============================================================================
-- gitsigns.nvim — sinais de alterações do git no gutter e ações por hunk
-- Documentação: :help gitsigns  |  https://github.com/lewis6991/gitsigns.nvim
--
-- Mostra no gutter (coluna de sinais) o que mudou em relação ao último commit:
--   + adicionado   ~ modificado   - removido
-- Também permite navegar, ver o diff, fazer stage/reset de pedaços ("hunks").
-- Só aparece em buffers dentro de um repositório git.
-- ============================================================================

vim.pack.add({
  { src = "https://github.com/lewis6991/gitsigns.nvim" },
})

require("gitsigns").setup({
  signs = {
    add = { text = "┃" }, -- linha nova
    change = { text = "┃" }, -- linha modificada
    delete = { text = "▁" }, -- linha removida (aparece na linha de cima)
    topdelete = { text = "▔" },
    changedelete = { text = "~" },
    untracked = { text = "┆" }, -- arquivo ainda não rastreado
  },
  current_line_blame = false, -- true mostra o "git blame" na linha atual o tempo todo
  on_attach = function(bufnr)
    local gs = require("gitsigns")
    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
    end

    -- Navegar entre hunks (funciona sem leader)
    map("n", "]c", function() gs.nav_hunk("next") end, "Git: próximo hunk")
    map("n", "[c", function() gs.nav_hunk("prev") end, "Git: hunk anterior")

    -- Ações do leader
    map("n", "<leader>hp", gs.preview_hunk, "Git: pré-visualizar hunk")
    map("n", "<leader>hb", function() gs.blame_line({ full = true }) end, "Git: blame da linha")
    map("n", "<leader>hd", gs.diffthis, "Git: diff do arquivo")
    map("n", "<leader>ht", gs.toggle_deleted, "Git: mostrar/ocultar linhas removidas")

    -- Stage / reset do hunk (normal e visual — no visual, só a seleção)
    map("n", "<leader>hs", gs.stage_hunk, "Git: stage do hunk")
    map("n", "<leader>hr", gs.reset_hunk, "Git: reset do hunk")
    map("v", "<leader>hs", function()
      gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
    end, "Git: stage da seleção")
    map("v", "<leader>hr", function()
      gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
    end, "Git: reset da seleção")
  end,
})
