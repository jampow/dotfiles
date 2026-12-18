-- ============================================================================
-- Ponto de entrada da configuração do Neovim (~/.config/nvim/init.lua)
--
-- Cada arquivo em lua/ vira um módulo e é carregado aqui, na ordem desejada.
-- Ex.: require("config.options") -> lua/config/options.lua
-- ============================================================================

require("config.options") -- opções do editor
require("config.keymaps") -- atalhos

-- Próximas etapas (plugins) entram aqui, ex.: require("plugins.colorscheme")
