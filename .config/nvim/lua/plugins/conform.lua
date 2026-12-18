-- ============================================================================
-- conform.nvim — formatação de código (Prettier para JS/TS e afins)
-- Documentação: :help conform  |  https://github.com/stevearc/conform.nvim
--
-- O conform só orquestra: quem formata é o `prettier` (instalado via npm).
-- Em projetos com prettier local em node_modules/.bin, o conform usa o local;
-- senão, usa o global do PATH. Ele respeita .prettierrc / .editorconfig.
-- ============================================================================

vim.pack.add({
  { src = "https://github.com/stevearc/conform.nvim" },
})

require("conform").setup({
  formatters_by_ft = {
    javascript = { "prettier" },
    javascriptreact = { "prettier" },
    typescript = { "prettier" },
    typescriptreact = { "prettier" },
    json = { "prettier" },
    jsonc = { "prettier" },
    css = { "prettier" },
    scss = { "prettier" },
    html = { "prettier" },
    markdown = { "prettier" },
    -- Outras linguagens: adicione aqui (ex.: lua = { "stylua" })
  },
  -- Formata automaticamente ao salvar (BufWritePre).
  format_on_save = {
    timeout_ms = 500, -- não trava o :w se o prettier demorar
    lsp_format = "fallback", -- se não houver formatter na lista, tenta o LSP
  },
})

-- Formatar manualmente o arquivo (ou a seleção, em modo visual)
vim.keymap.set({ "n", "v" }, "<leader>cf", function()
  require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Formatar arquivo/seleção" })
