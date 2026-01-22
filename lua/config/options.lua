-- Options de configuration de base pour Neovim

-- Activer la numérotation des lignes
vim.opt.number = true
vim.opt.relativenumber = true

-- Activer la coloration syntaxique
vim.opt.syntax = 'on'

-- Activer la recherche incrémentale
vim.opt.incsearch = true
vim.opt.hlsearch = true

-- Ignorer la casse lors de la recherche (sauf si on utilise des majuscules)
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Activer l'indentation intelligente
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2

-- Activer le wrap des lignes longues
vim.opt.wrap = false

-- Activer le curseur en mode ligne
vim.opt.cursorline = true

-- Activer le partage du presse-papiers avec le système
vim.opt.clipboard = 'unnamedplus'

-- Activer la souris
vim.opt.mouse = 'a'

-- Activer le split à droite et en bas (plus naturel)
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Activer la sauvegarde automatique
vim.opt.autowrite = true

-- Désactiver les fichiers de sauvegarde
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.swapfile = false

-- Activer le signcolumn pour les diagnostics
vim.opt.signcolumn = 'yes'

-- Activer le terminal en mode 24-bit pour les couleurs
vim.opt.termguicolors = true

-- Configuration des couleurs du terminal pour améliorer la lisibilité
vim.g.terminal_color_0 = '#45475a'   -- Noir
vim.g.terminal_color_1 = '#f38ba8'   -- Rouge
vim.g.terminal_color_2 = '#a6e3a1'   -- Vert
vim.g.terminal_color_3 = '#f9e2af'   -- Jaune
vim.g.terminal_color_4 = '#89b4fa'   -- Bleu (clair pour meilleure lisibilité)
vim.g.terminal_color_5 = '#f5c2e7'   -- Magenta
vim.g.terminal_color_6 = '#89b4fa'   -- Cyan remplacé par bleu clair (plus lisible)
vim.g.terminal_color_7 = '#bac2de'   -- Blanc
vim.g.terminal_color_8 = '#585b70'   -- Noir brillant
vim.g.terminal_color_9 = '#f38ba8'   -- Rouge brillant
vim.g.terminal_color_10 = '#a6e3a1'  -- Vert brillant
vim.g.terminal_color_11 = '#f9e2af'  -- Jaune brillant
vim.g.terminal_color_12 = '#89b4fa'  -- Bleu brillant (clair)
vim.g.terminal_color_13 = '#f5c2e7'  -- Magenta brillant
vim.g.terminal_color_14 = '#89b4fa'  -- Cyan brillant remplacé par bleu clair
vim.g.terminal_color_15 = '#cdd6f4'  -- Blanc brillant

-- Améliorer la performance
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300

-- Activer le pliage de code
vim.opt.foldmethod = 'indent'
vim.opt.foldlevel = 99

-- Améliorer l'affichage
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8

-- Corriger le fond turquoise/cyan de l'écran d'accueil
vim.api.nvim_create_autocmd('VimEnter', {
  callback = function()
    -- Définir les couleurs de base pour éviter le fond turquoise
    vim.cmd([[
      highlight Normal guibg=#1e1e2e guifg=#cdd6f4
      highlight NormalFloat guibg=#1e1e2e guifg=#cdd6f4
      highlight NonText guibg=#1e1e2e guifg=#45475a
      highlight EndOfBuffer guibg=#1e1e2e guifg=#1e1e2e
      highlight VertSplit guibg=#1e1e2e guifg=#6c7086
      highlight StatusLine guibg=#1e1e2e guifg=#cdd6f4
      highlight StatusLineNC guibg=#1e1e2e guifg=#6c7086
    ]])
  end,
})

