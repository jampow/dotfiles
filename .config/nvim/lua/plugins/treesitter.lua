-- ============================================================================
-- nvim-treesitter — parsers, queries de highlighting e indentação
-- Documentação: :help nvim-treesitter  |  :help treesitter
--
-- Desde o Neovim 0.12 o nvim-treesitter é a versão reescrita (branch "main"):
-- o plugin instala parsers + queries e o Neovim faz o highlighting nativo
-- (vim.treesitter.start). Requisitos: CLI `tree-sitter` >= 0.26
-- (instalado em ~/.local/bin), `tar`, `curl` e um compilador C (`cc`).
-- Comandos: :TSInstall, :TSUpdate, :TSUninstall, :checkhealth nvim-treesitter
-- ============================================================================

vim.pack.add({
  { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
})

local parsers = {
  "javascript", "typescript", "tsx",
  "json", "lua", "markdown", "css", "html",
}

-- Instala os parsers que faltam (assíncrono; vira no-op quando já estão ok).
require("nvim-treesitter").install(parsers)

-- Filetypes que recebem highlighting do treesitter
local highlight_fts = {
  "javascript", "javascriptreact", "typescript", "typescriptreact",
  "json", "jsonc", "lua", "markdown", "css", "scss", "html",
}

-- Filetypes que também recebem indentação via treesitter (experimental)
local indent_fts = {
  "javascript", "javascriptreact", "typescript", "typescriptreact",
  "json", "jsonc", "lua", "css", "scss", "html",
}

local function in_list(list, value)
  return vim.tbl_contains(list, value)
end

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
  pattern = highlight_fts,
  callback = function(args)
    -- language.add devolve false se o parser não estiver instalado
    -- (assim nada quebra enquanto o :TSInstall roda em background)
    local lang = vim.treesitter.language.get_lang(args.match) or args.match
    if vim.treesitter.language.add(lang) then
      vim.treesitter.start(args.buf, lang)
      if in_list(indent_fts, args.match) then
        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end
    end
  end,
})
