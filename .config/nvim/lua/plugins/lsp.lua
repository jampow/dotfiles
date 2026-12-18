-- ============================================================================
-- LSP — servidor de linguagem oficial do TypeScript 7 (JavaScript/TypeScript)
-- Documentação: :help lsp  |  :help lspconfig-all  |  :checkhealth vim.lsp
--
-- O nvim-lspconfig só fornece as configurações dos servidores (pasta lsp/);
-- quem conversa com o servidor é o cliente LSP nativo do Neovim (0.11+):
--   vim.lsp.config("nome", { ... })  -> ajusta/define a configuração
--   vim.lsp.enable("nome")           -> ativa para os filetypes da config
--
-- Servidor: `tsc` (TypeScript 7+, instalado via npm) rodando com "--lsp".
-- A config `tsc` do nvim-lspconfig procura o binário no node_modules/.bin do
-- projeto primeiro e depois no PATH. (O antigo `ts_ls` /
-- typescript-language-server exige TypeScript < 7 e ficou legado.)
-- ============================================================================

vim.pack.add({
  { src = "https://github.com/neovim/nvim-lspconfig" },
})

-- Avisa o servidor das capacidades extras de autocomplete do blink.cmp
-- (o blink precisa já estar carregado — por isso vem antes no init.lua).
vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})

-- Ajustes do tsc: deixamos só os inlay hints de nomes de parâmetros em
-- literais (os padrões do nvim-lspconfig ligam vários outros, mais poluídos).
vim.lsp.config("tsc", {
  settings = {
    ["js/ts"] = {
      inlayHints = {
        parameterNames = { enabled = "literals" },
        parameterTypes = { enabled = false },
        variableTypes = { enabled = false },
        propertyDeclarationTypes = { enabled = false },
        functionLikeReturnTypes = { enabled = false },
        enumMemberValues = { enabled = false },
      },
      referencesCodeLens = { enabled = false },
      implementationsCodeLens = { enabled = false },
    },
  },
})

vim.lsp.enable("tsc")

-- Diagnósticos (erros/avisos) ------------------------------------------------
vim.diagnostic.config({
  virtual_text = { spacing = 2 }, -- mensagem curta ao lado da linha
  severity_sort = true, -- erros antes de avisos
  float = { border = "rounded", source = true },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "E",
      [vim.diagnostic.severity.WARN] = "W",
      [vim.diagnostic.severity.INFO] = "I",
      [vim.diagnostic.severity.HINT] = "H",
    },
  },
})

-- Atalhos aplicados a todo buffer com LSP anexado -----------------------------
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
  callback = function(args)
    local map = function(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = desc })
    end

    -- Conceitos do LSP: definição, referências, renomear, ações de código
    map("gd", vim.lsp.buf.definition, "LSP: ir para a definição")
    map("<leader>cr", vim.lsp.buf.references, "LSP: referências do símbolo")
    map("<leader>rn", vim.lsp.buf.rename, "LSP: renomear símbolo")
    map("<leader>ca", vim.lsp.buf.code_action, "LSP: ações de código (quick fix)")
    map("<leader>cd", vim.diagnostic.open_float, "LSP: diagnóstico da linha")
    -- Também existem por padrão: K (hover), gra, grn, grr, gri, grt, gO,
    -- [d / ]d (diagnósticos anterior/próximo).
  end,
})
