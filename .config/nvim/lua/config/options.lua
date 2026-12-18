-- ============================================================================
-- Opções do editor (vim.opt)
-- Documentação: :help option-list  |  :help vim.opt
-- ============================================================================

local opt = vim.opt

-- Aparência ------------------------------------------------------------------
opt.number = true             -- mostra o número da linha atual
opt.relativenumber = true     -- demais linhas relativas à atual (ex.: 5j desce 5 linhas)
opt.cursorline = true         -- destaca a linha atual
opt.signcolumn = "yes"        -- reserva a coluna de sinais (gutter); evita o texto "pular" quando aparece um diagnóstico
opt.termguicolors = true      -- cores de 24 bits; necessário para temas modernos
opt.wrap = false              -- não quebra linhas longas na tela
opt.scrolloff = 8             -- mantém 8 linhas de contexto acima/abaixo do cursor
opt.fillchars = { eob = " " } -- esconde o "~" nas linhas vazias depois do fim do arquivo

-- Janelas (splits) -----------------------------------------------------------
opt.splitright = true         -- :vsplit abre à direita
opt.splitbelow = true         -- :split abre abaixo

-- Indentação (2 espaços, padrão comum em JavaScript/TypeScript) --------------
opt.expandtab = true          -- Tab insere espaços em vez de "\t"
opt.shiftwidth = 2            -- espaços por nível de indentação (>>, <<, autoindent)
opt.tabstop = 2               -- largura visual de um caractere Tab
opt.softtabstop = 2           -- espaços que o Tab insere/apaga em modo insert
opt.autoindent = true         -- nova linha herda a indentação da anterior
opt.smartindent = true        -- indentação extra após {, (, etc.
-- Obs.: alguns filetypes (ex.: Makefile) sobrescrevem isso via ftplugin,
-- o que é o comportamento desejado.

-- Busca ----------------------------------------------------------------------
opt.ignorecase = true         -- busca ignora maiúsculas/minúsculas...
opt.smartcase = true          -- ...a menos que você digite alguma maiúscula
opt.incsearch = true          -- mostra o resultado enquanto você digita a busca
opt.hlsearch = true           -- destaca todos os resultados (limpe com <Esc>)

-- Arquivos e edição ----------------------------------------------------------
opt.undofile = true           -- histórico de undo salvo em disco (sobrevive a fechar o nvim)
opt.clipboard = "unnamedplus" -- copiar/colar usa o clipboard do sistema (wl-clipboard no Wayland)
opt.mouse = "a"               -- mouse habilitado em todos os modos
opt.confirm = true            -- :q com alterações pergunta "salvar?" em vez de só dar erro
opt.autoread = true           -- recarrega o arquivo se ele mudar fora do Neovim
opt.updatetime = 250          -- ms de inatividade para gravar swap/diagnósticos
opt.timeoutlen = 400          -- ms de espera para uma sequência de atalhos ser considerada completa
