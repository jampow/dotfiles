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
require("plugins.gitsigns") -- sinais e ações do git
require("plugins.lualine") -- barra de status
require("plugins.neo-tree") -- árvore lateral de arquivos

-- Próximas etapas: LSP (JS/TS), autocomplete, formatação...
