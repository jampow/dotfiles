-- ============================================================================
-- blink.cmp — motor de autocomplete (LSP, caminhos de arquivo, buffers)
-- Documentação: :help blink-cmp  |  https://cmp.saghen.dev
--
-- Usamos a versão 1.x estável (a branch main é a v2, em desenvolvimento):
-- `version = vim.version.range("1")` faz o vim.pack instalar a última tag 1.x.
--
-- Atalhos do preset "default":
--   Ctrl+Space  abre o menu | Ctrl+n / Ctrl+p (ou setas) escolhem
--   Ctrl+y      aceita     | Ctrl+e esconde | Enter continua quebrando linha
-- ============================================================================

vim.pack.add({
  { src = "https://github.com/Saghen/blink.cmp", version = vim.version.range("1") },
})

require("blink.cmp").setup({
  keymap = { preset = "default" },
  appearance = {
    nerd_font_variant = "mono",
    -- Sem Nerd Font instalada: letras no lugar dos ícones dos tipos de item
    kind_icons = {
      Text = "T", Method = "m", Function = "f", Constructor = "c",
      Field = "F", Variable = "v", Property = "p", Class = "C",
      Interface = "I", Struct = "S", Module = "M", Unit = "U",
      Value = "V", Enum = "E", EnumMember = "e", Keyword = "k",
      Constant = "K", Snippet = "s", Color = "#", File = "f",
      Reference = "r", Folder = "d", Event = "e", Operator = "o",
      TypeParameter = "T",
    },
  },
  completion = {
    documentation = { auto_show = true }, -- mostra a documentação ao selecionar um item
  },
  sources = {
    default = { "lsp", "path", "buffer" },
  },
  fuzzy = { implementation = "prefer_rust" }, -- usa o matcher em Rust se disponível; senão, Lua
})
