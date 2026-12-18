# Configuração pessoal do Neovim

Configuração em Lua para **Neovim 0.13** (Arch Linux / WSL, Wayland), com foco em
**JavaScript/TypeScript**. Os plugins são gerenciados pelo **`vim.pack`** nativo
(sem gerenciador externo) e a revisão exata de cada um fica em
`nvim-pack-lock.json` — versione esse arquivo junto com a config.

> Nenhuma Nerd Font é necessária: ícones de `lualine`, `blink.cmp` e `neo-tree`
> estão desativados ou substituídos por letras.

---

## Dependências externas

### Pacotes do sistema (Arch Linux)

```sh
sudo pacman -S neovim git ripgrep fd wl-clipboard curl tar gcc npm
```

| Pacote | Versão testada | Para que serve |
|---|---|---|
| `neovim` | 0.13.0 | editor (precisa de 0.12+ por causa do `vim.pack` / nvim-treesitter novo) |
| `git` | 2.56.1 | `vim.pack` (clona/atualiza plugins), `gitsigns` |
| `ripgrep` (`rg`) | 16.0.0 | busca de texto do Telescope (`<Espaço>fg`) |
| `fd` | 10.5.2 | busca de arquivos do Telescope (`<Espaço>ff`) |
| `wl-clipboard` | 2.3.0 | clipboard do sistema no Wayland (`opt.clipboard = "unnamedplus"`) — em X11 use `xclip` |
| `curl`, `tar` | 8.24 / 1.35 | `nvim-treesitter` (baixar parsers) e download do matcher Rust do `blink.cmp` |
| `gcc` (ou `base-devel`) | — | compilar os parsers do `nvim-treesitter` |
| `npm` (traz `nodejs`) | npm 12.2 / Node 26 | instalar `typescript` e `prettier` |

Opcionais:

- `gvfs` — lixeira no `neo-tree` (`gio trash`); sem ele o `neo-tree` avisa no `:checkhealth`.
- Uma **Nerd Font** — se instalar, ative os ícones: `icons_enabled = true` em
  `lualine.lua`, `icon.enabled = true` em `neo-tree.lua` e remova o override de
  `kind_icons` em `blink.lua`.
- `tree-sitter-cli` via `sudo pacman -S tree-sitter-cli` — alternativa ao binário
  manual abaixo.

### Ferramentas npm (instaladas em `~/.local`, sem sudo)

O prefixo global do npm era `/usr` (sem permissão de escrita), então o npm foi
configurado para instalar em `~/.local` (que já está no `PATH` via `~/.local/bin`):

```sh
npm config set prefix "$HOME/.local"        # grava em ~/.npmrc
npm install -g typescript prettier
```

| Ferramenta | Versão testada | Para que serve |
|---|---|---|
| `typescript` | 7.1.2 | fornece o `tsc`, que a partir do TypeScript 7 tem **servidor LSP oficial** (`tsc --lsp --stdio`). A config `tsc` do `nvim-lspconfig` usa esse servidor. |
| `prettier` | 3.10.3 | formatação de JS/TS/JSON/CSS/HTML/Markdown via `conform.nvim`. O `conform` prefere o `prettier` local do projeto (`node_modules/.bin`) e cai para este global. |

> **Por que não `ts_ls` / `typescript-language-server`?** Ele exige TypeScript
> < 7 (baseado em `tsserver`). Com o TypeScript 7 nativo, o servidor oficial
> `tsc --lsp` é o caminho atual — e o `nvim-lspconfig` já traz a config `tsc`.

### CLI do tree-sitter (≥ 0.26)

Necessário só para **instalar/atualizar parsers** do `nvim-treesitter` (o
highlighting em si é nativo do Neovim). Neste setup está em
`~/.local/bin/tree-sitter` (v0.27.3, binário oficial pré-compilado):

```sh
curl -fsSL -o /tmp/tree-sitter.gz \
  https://github.com/tree-sitter/tree-sitter/releases/download/v0.27.3/tree-sitter-linux-x64.gz
gunzip -c /tmp/tree-sitter.gz > ~/.local/bin/tree-sitter
chmod +x ~/.local/bin/tree-sitter
tree-sitter --version
```

### Plugins (instalados automaticamente pelo `vim.pack`)

Não precisa instalar à mão: `vim.pack.add()` clona em
`~/.local/share/nvim/site/pack/core/opt/` na primeira abertura.

| Plugin | Papel | Config |
|---|---|---|
| `folke/tokyonight.nvim` | tema de cores (`night`) | `lua/plugins/colorscheme.lua` |
| `folke/which-key.nvim` | menu de atalhos ao apertar `<Espaço>` | `lua/plugins/which-key.lua` |
| `nvim-telescope/telescope.nvim` + `nvim-lua/plenary.nvim` | busca fuzzy (arquivos, texto, buffers, ajuda) | `lua/plugins/telescope.lua` |
| `lewis6991/gitsigns.nvim` | sinais de git no gutter + ações por hunk | `lua/plugins/gitsigns.lua` |
| `nvim-lualine/lualine.nvim` | barra de status | `lua/plugins/lualine.lua` |
| `nvim-neo-tree/neo-tree.nvim` + `MunifTanjim/nui.nvim` + `plenary.nvim` | árvore lateral de arquivos | `lua/plugins/neo-tree.lua` |
| `Saghen/blink.cmp` (tag 1.x) | autocomplete (LSP, caminhos, buffer) | `lua/plugins/blink.lua` |
| `neovim/nvim-lspconfig` | configs de servidores LSP (aqui, `tsc`) | `lua/plugins/lsp.lua` |
| `stevearc/conform.nvim` | formatação ao salvar com Prettier | `lua/plugins/conform.lua` |
| `nvim-treesitter/nvim-treesitter` (branch `main`) | parsers e queries de highlighting/indentação | `lua/plugins/treesitter.lua` |

Parsers do treesitter instalados em `~/.local/share/nvim/site/{parser,queries}`:
`javascript`, `typescript`, `tsx`, `json`, `lua`, `markdown`, `markdown_inline`,
`css`, `html`.

---

## Estrutura de arquivos

```text
~/.config/nvim/
├── init.lua                    -- ponto de entrada: carrega config/ e plugins/ na ordem
├── nvim-pack-lock.json         -- revisões dos plugins (gerado pelo vim.pack)
├── README.md
└── lua/
    ├── config/
    │   ├── options.lua         -- vim.opt (aparência, indentação 2 espaços, busca, clipboard...)
    │   ├── keymaps.lua         -- leader = espaço, salvar/sair, splits, buffers
    │   └── autocmds.lua        -- autocmds (yank highlight, último cursor, mkdir ao salvar...)
    └── plugins/
        ├── colorscheme.lua     -- tokyonight
        ├── which-key.lua
        ├── telescope.lua       -- pickers + atalhos <Espaço>f*
        ├── gitsigns.lua        -- keymaps por buffer no on_attach
        ├── lualine.lua
        ├── neo-tree.lua        -- árvore + atalhos <Espaço>e/E/ge
        ├── blink.lua           -- autocomplete (deve vir antes do LSP)
        ├── lsp.lua             -- vim.lsp.config/enable("tsc"), diagnósticos, LspAttach
        ├── conform.lua         -- formatters_by_ft + format_on_save
        └── treesitter.lua      -- install(parsers) + autocmd FileType
```

Ordem de carregamento no `init.lua` importa: `options` → `keymaps` → `autocmds`
→ plugins; `blink` antes de `lsp` (capabilities são negociadas ao iniciar o cliente).

---

## Atalhos principais

Leader = **Espaço**. Pressione `<Espaço>` e espere (~0,4 s) para o `which-key`
listar os atalhos; `:WhichKey` mostra tudo.

### Globais

| Atalho | Ação |
|---|---|
| `Esc` | limpa o destaque da busca |
| `<Espaço>w` | salvar arquivo (normal e visual) |
| `<Espaço>q` / `<Espaço>Q` | fechar janela / fechar todas |
| `Ctrl+h/j/k/l` | navegar entre janelas |
| `<Espaço>sv` / `<Espaço>sh` | dividir janela vertical / horizontal |
| `H` / `L` | buffer anterior / próximo |
| `]d` / `[d` | próximo / anterior diagnóstico (nativo) |

### Telescope

| Atalho | Ação |
|---|---|
| `<Espaço>ff` | buscar arquivos (mostra ocultos; ignora `node_modules`, `.git/`, `dist/`, `build/`, `coverage/`) |
| `<Espaço>fg` | buscar texto no projeto (grep ao vivo) |
| `<Espaço>fw` | buscar a palavra sob o cursor |
| `<Espaço>fb` | buffers abertos |
| `<Espaço>fr` | arquivos recentes |
| `<Espaço>fh` | tags de ajuda (`:help`) |

Dentro do Telescope: digite para filtrar, `Ctrl+n`/`Ctrl+p` (ou `Ctrl+j`/`Ctrl+k`)
navegam, `Enter` abre, `Esc` fecha, `Tab` seleciona múltiplos, `Ctrl+u`/`Ctrl+d`
rolam o preview; no modo normal, `q` fecha.

### Gitsigns (buffers dentro de repositório git)

| Atalho | Ação |
|---|---|
| `]c` / `[c` | próximo / anterior hunk |
| `<Espaço>hp` | pré-visualizar hunk |
| `<Espaço>hs` / `<Espaço>hr` | stage / reset do hunk (normal e visual) |
| `<Espaço>hb` | `git blame` da linha |
| `<Espaço>hd` | diff do arquivo |
| `<Espaço>ht` | mostrar/ocultar linhas removidas inline |

### Neo-tree

| Atalho | Ação |
|---|---|
| `<Espaço>e` | abrir/fechar árvore |
| `<Espaço>E` | abrir árvore revelando o arquivo atual |
| `<Espaço>ge` | fonte `git_status` |
| `a` / `A` | criar arquivo / pasta |
| `d` / `r` | apagar / renomear |
| `c` / `x` / `p` | copiar / cortar / colar |
| `H` | mostrar/ocultar ocultos |
| `?` | ajuda de atalhos da janela |
| `q` | fechar a árvore |

### LSP (somente em buffers com servidor anexado)

| Atalho | Ação |
|---|---|
| `gd` | ir para a definição (`Ctrl+o` volta) |
| `K` | documentação/hover (nativo) |
| `<Espaço>cr` | referências do símbolo |
| `<Espaço>rn` | renomear símbolo |
| `<Espaço>ca` | ações de código / quick fix |
| `<Espaço>cd` | diagnóstico da linha em float |
| `gra`, `grn`, `grr`, `gri`, `grt`, `gO` | atalhos LSP nativos do Neovim 0.11+ |

### Autocomplete (blink.cmp, preset `default`)

| Atalho | Ação |
|---|---|
| `Ctrl+Space` | abrir o menu (ou a documentação se já aberto) |
| `Ctrl+n` / `Ctrl+p` (ou setas) | próximo / anterior |
| `Ctrl+y` | aceitar o item selecionado |
| `Ctrl+e` | esconder o menu |
| `Enter` | quebra de linha normal |

### Formatação e árvores

| Atalho | Ação |
|---|---|
| `<Espaço>cf` | formatar arquivo (ou seleção, em modo visual) |

Autocmds ativos (`lua/config/autocmds.lua`): destaca texto copiado; restaura a
última posição do cursor ao reabrir arquivo; cria pastas pai ao salvar; equaliza
splits quando o terminal é redimensionado; `checktime` ao voltar o foco (recarrega
arquivos alterados fora do Neovim); `q` fecha janelas de `help`, `man`, `qf` e
`checkhealth`.

---

## Comandos úteis

| Comando | O que faz |
|---|---|
| `:packupdate` | atualiza plugins e mostra um buffer de diff (`:write` confirma, `:q` descarta) |
| `:packupdate <nome>` | atualiza só um plugin |
| `:packdel` | remove plugins |
| `:restart` | reinicia o Neovim (após mudar a config) |
| `:checkhealth` | diagnóstico geral (`:checkhealth vim.pack`, `:checkhealth vim.lsp`, `:checkhealth nvim-treesitter`) |
| `:lsp restart` / `:lsp disable` | reinicia / para o servidor LSP |
| `:LspLog` | abre o log do LSP (quando o servidor não anexa) |
| `:ConformInfo` | mostra formatters configurados/disponíveis e o log |
| `:TSInstall <lang>` / `:TSUpdate` / `:TSUninstall <lang>` | gerencia parsers do treesitter (após `:packupdate`, rode `:TSUpdate`) |
| `:InspectTree` / `:Inspect` | árvore sintática / grupo de highlight sob o cursor |
| `:WhichKey` | lista todos os atalhos |
| `:Telescope` / `:Neotree` / `:Gitsigns` | comandos dos plugins |

---

## Instalação do zero (outra máquina)

1. Copie esta pasta para `~/.config/nvim` (e `~/.local/bin/tree-sitter`, se não
   usar o pacote do sistema).
2. Instale os pacotes do sistema (`sudo pacman -S ...` da seção acima).
3. Instale as ferramentas npm: `npm config set prefix "$HOME/.local"` e
   `npm install -g typescript prettier`. Confirme que `~/.local/bin` está no `PATH`.
4. Instale o CLI do tree-sitter (seção acima).
5. Abra o `nvim`: os plugins são instalados nas revisões do `nvim-pack-lock.json`
   e os parsers do treesitter são baixados/compilados em background (ou rode
   `:TSInstall all` dentro do Neovim).
6. Rode `:checkhealth` para conferir.

## Avisos conhecidos do `:checkhealth`

- **`vim.deprecated` — `vim.F.if_nil`**: vem do `plenary.nvim`/`telescope.nvim`
  (upstream); inofensivo hoje, será relevante só no Neovim 0.15.
- **`which-key` — ícones limitados**: nenhum provedor de ícones (`mini.icons` /
  `nvim-web-devicons`) instalado de propósito (sem Nerd Font).
- **`neo-tree` — `gio trash`**: instale `gvfs` se quiser apagar arquivos para a lixeira.
- **`vim.provider`**: provedores Python/Perl/Ruby/Node não são usados por esta
  config (são para plugins remotos).
- **`vim.health` — graphics protocol**: depende do terminal (aparece em execução
  headless); não afeta a config.
- **`blink.cmp` — providers dinâmicos**: aviso informativo.

## Observações

- Os arquivos de config são versionados junto com os dotfiles — não há `.gitignore`
  aqui dentro; `nvim-pack-lock.json` deve entrar no versionamento.
- Prettier sem `.prettierrc` no projeto usa os padrões (aspas duplas, ponto e
  vírgula, 80 colunas); a indentação do editor é 2 espaços, alinhada com o padrão.
- `blink.cmp` está fixado na série 1.x (`version = vim.version.range("1")`)
  porque o branch `main` hoje é a v2 em desenvolvimento.
