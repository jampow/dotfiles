-- ============================================================================
-- Autocmds (eventos automáticos)
-- Documentação: :help autocmd  |  :help nvim_create_autocmd
--
-- vim.api.nvim_create_autocmd(evento, { group, pattern, callback, desc })
-- Cada assunto tem seu próprio augroup com clear = true, para recarregar a
-- config sem duplicar autocmds.
-- ============================================================================

-- 1) Destaca o texto recém-copiado (y, yy, d, etc.) por um instante ---------
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("UserYankHighlight", { clear = true }),
  desc = "Pisca o texto recém-copiado",
  callback = function()
    vim.hl.on_yank({ timeout = 150 })
  end,
})

-- 2) Reabre o arquivo na última posição do cursor ----------------------------
vim.api.nvim_create_autocmd("BufReadPost", {
  group = vim.api.nvim_create_augroup("UserLastCursor", { clear = true }),
  desc = "Restaura a posição do cursor ao reabrir um arquivo",
  callback = function(args)
    -- Em mensagens de commit a posição salva não ajuda
    if vim.bo[args.buf].filetype == "commit" then
      return
    end
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"') -- { linha (1-based), coluna (0-based) }
    local line_count = vim.api.nvim_buf_line_count(args.buf)
    if mark[1] > 0 and mark[1] <= line_count then
      vim.api.nvim_win_set_cursor(0, mark)
    end
  end,
})

-- 3) Cria as pastas que faltam ao salvar um arquivo novo ---------------------
vim.api.nvim_create_autocmd("BufWritePre", {
  group = vim.api.nvim_create_augroup("UserAutoMkdir", { clear = true }),
  desc = "Cria diretórios pai automaticamente ao salvar",
  callback = function(args)
    -- Ignora buffers especiais (sem nome, terminais, neo-tree, etc.)
    if vim.bo[args.buf].buftype ~= "" then
      return
    end
    local file = vim.api.nvim_buf_get_name(args.buf)
    if file == "" then
      return
    end
    vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
  end,
})

-- 4) Redimensiona os splits quando o terminal muda de tamanho ----------------
vim.api.nvim_create_autocmd("VimResized", {
  group = vim.api.nvim_create_augroup("UserAutoResize", { clear = true }),
  desc = "Iguala o tamanho dos splits ao redimensionar o terminal",
  callback = function()
    vim.cmd("tabdo wincmd =")
  end,
})

-- 5) Recarrega arquivos que mudaram no disco ao voltar o foco ----------------
-- Combina com `opt.autoread = true` (options.lua): o checktime só é feito
-- nesses eventos, então forçamos a checagem ao voltar para o terminal.
vim.api.nvim_create_autocmd({ "FocusGained", "TermClose", "TermLeave" }, {
  group = vim.api.nvim_create_augroup("UserChecktime", { clear = true }),
  desc = "Checa se arquivos abertos mudaram fora do Neovim",
  command = "checktime",
})

-- 6) `q` fecha janelas auxiliares (ajuda, man, quickfix, checkhealth) --------
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("UserQuickClose", { clear = true }),
  pattern = { "help", "man", "qf", "checkhealth" },
  desc = "q fecha janelas auxiliares",
  callback = function(args)
    vim.keymap.set("n", "q", "<cmd>close<CR>", {
      buffer = args.buf,
      silent = true,
      desc = "Fechar janela",
    })
  end,
})
