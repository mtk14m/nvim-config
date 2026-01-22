-- Configuration Neovim moderne et simple
-- Point d'entrée principal

-- Détecter le terminal et configurer en conséquence
local term_program = vim.env.TERM_PROGRAM or ''
local term = vim.env.TERM or ''
local colorterm = vim.env.COLORTERM or ''
local is_macos_terminal = term_program == 'Apple_Terminal'
local supports_truecolor = colorterm == 'truecolor' or colorterm == '24bit' or term:match('256color')

-- Configuration des variables d'environnement si nécessaire (pour Terminal macOS)
if is_macos_terminal and not supports_truecolor then
  -- Terminal macOS ne supporte pas true colors, utiliser 256 couleurs
  vim.cmd([[
    set t_Co=256
    set background=dark
    " Désactiver termguicolors pour Terminal macOS (pas de support true color)
    set notermguicolors
  ]])
else
  -- Autres terminaux (iTerm2, VSCode, etc.) - activer true colors
  vim.cmd([[
    set termguicolors
    set background=dark
    set t_Co=256
  ]])
end

-- Forcer le fond sombre IMMÉDIATEMENT pour éviter le turquoise/cyan
vim.cmd([[
  highlight Normal guibg=#1e1e2e guifg=#cdd6f4 ctermbg=234 ctermfg=251
  highlight NormalFloat guibg=#1e1e2e guifg=#cdd6f4 ctermbg=234 ctermfg=251
  highlight NonText guibg=#1e1e2e guifg=#45475a ctermbg=234 ctermfg=240
  highlight EndOfBuffer guibg=#1e1e2e guifg=#1e1e2e ctermbg=234 ctermfg=234
  highlight MsgArea guibg=#1e1e2e guifg=#cdd6f4 ctermbg=234 ctermfg=251
  highlight StatusLine guibg=#313244 guifg=#cdd6f4 ctermbg=236 ctermfg=251
  highlight StatusLineNC guibg=#1e1e2e guifg=#6c7086 ctermbg=234 ctermfg=242
  highlight WinSeparator guibg=#1e1e2e guifg=#6c7086 ctermbg=234 ctermfg=242
]])

-- Installer lazy.nvim automatiquement s'il n'est pas présent
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    'git',
    'clone',
    '--filter=blob:none',
    'https://github.com/folke/lazy.nvim.git',
    '--branch=stable',
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Charger les options de base
require('config.options')

-- Charger les raccourcis clavier
require('config.keymaps')

-- Charger le gestionnaire de plugins
require('lazy').setup('plugins')

