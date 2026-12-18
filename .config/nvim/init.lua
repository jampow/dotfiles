-- ============================================================================
-- Ponto de entrada da configuração do Neovim (~/.config/nvim/init.lua)
--
-- Cada arquivo em lua/ vira um módulo e é carregado aqui, na ordem desejada.
-- Ex.: require("config.options") -> lua/config/options.lua
-- ============================================================================

require("config.options") -- opções do editor
require("config.keymaps") -- atalhos

-- Plugins (cada arquivo em lua/plugins/ instala e configura um plugin)
require("plugins.colorscheme") -- tema de cores (vim.pack)
require("plugins.which-key") -- menu de atalhos
require("plugins.telescope") -- busca de arquivos, texto, buffers e ajuda

-- Próximas etapas: gitsigns, lualine, LSP (JS/TS)...
