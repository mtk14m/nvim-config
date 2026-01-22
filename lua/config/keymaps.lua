-- Raccourcis clavier personnalisés

-- Définir la touche leader (espace)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Sauvegarder avec Ctrl+S (comme dans VSCode)
vim.keymap.set('n', '<C-s>', ':w<CR>', { desc = 'Sauvegarder le fichier' })
vim.keymap.set('i', '<C-s>', '<Esc>:w<CR>', { desc = 'Sauvegarder le fichier' })

-- Quitter avec Ctrl+Q
vim.keymap.set('n', '<C-q>', ':q<CR>', { desc = 'Quitter' })

-- Navigation entre les fenêtres avec Ctrl+h/j/k/l
vim.keymap.set('n', '<C-h>', '<C-w>h', { desc = 'Aller à la fenêtre gauche' })
vim.keymap.set('n', '<C-j>', '<C-w>j', { desc = 'Aller à la fenêtre du bas' })
vim.keymap.set('n', '<C-k>', '<C-w>k', { desc = 'Aller à la fenêtre du haut' })
vim.keymap.set('n', '<C-l>', '<C-w>l', { desc = 'Aller à la fenêtre droite' })

-- Redimensionner les fenêtres
vim.keymap.set('n', '<C-Up>', '<C-w>+', { desc = 'Augmenter la hauteur' })
vim.keymap.set('n', '<C-Down>', '<C-w>-', { desc = 'Diminuer la hauteur' })
vim.keymap.set('n', '<C-Left>', '<C-w><', { desc = 'Diminuer la largeur' })
vim.keymap.set('n', '<C-Right>', '<C-w>>', { desc = 'Augmenter la largeur' })

-- Déplacer les lignes avec Alt+j/k
vim.keymap.set('n', '<A-j>', ':m .+1<CR>==', { desc = 'Déplacer la ligne vers le bas' })
vim.keymap.set('n', '<A-k>', ':m .-2<CR>==', { desc = 'Déplacer la ligne vers le haut' })
vim.keymap.set('i', '<A-j>', '<Esc>:m .+1<CR>==gi', { desc = 'Déplacer la ligne vers le bas' })
vim.keymap.set('i', '<A-k>', '<Esc>:m .-2<CR>==gi', { desc = 'Déplacer la ligne vers le haut' })
vim.keymap.set('v', '<A-j>', ':m \'>+1<CR>gv=gv', { desc = 'Déplacer la sélection vers le bas' })
vim.keymap.set('v', '<A-k>', ':m \'<-2<CR>gv=gv', { desc = 'Déplacer la sélection vers le haut' })

-- Dupliquer les lignes avec Ctrl+d
vim.keymap.set('n', '<C-d>', 'yyP', { desc = 'Dupliquer la ligne' })

-- Commenter/Décommenter avec Ctrl+/
vim.keymap.set('n', '<C-/>', 'gcc', { desc = 'Commenter/Décommenter la ligne' })
vim.keymap.set('v', '<C-/>', 'gc', { desc = 'Commenter/Décommenter la sélection' })

-- Rechercher et remplacer
vim.keymap.set('n', '<leader>sr', ':%s/', { desc = 'Rechercher et remplacer' })

-- Nettoyer la recherche
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = 'Nettoyer la recherche' })

-- Ouvrir l'explorateur de fichiers avec Ctrl+E
vim.keymap.set('n', '<C-e>', '<cmd>NvimTreeToggle<CR>', { desc = 'Ouvrir/Fermer l\'explorateur de fichiers' })
vim.keymap.set('n', '<leader>e', '<cmd>NvimTreeFocus<CR>', { desc = 'Focus sur l\'explorateur' })

-- Recherche avec Telescope (navigation améliorée)
vim.keymap.set('n', '<leader>ff', '<cmd>Telescope find_files<CR>', { desc = 'Rechercher des fichiers' })
vim.keymap.set('n', '<leader>fg', '<cmd>Telescope live_grep<CR>', { desc = 'Rechercher dans les fichiers' })
vim.keymap.set('n', '<leader>fb', '<cmd>Telescope buffers<CR>', { desc = 'Rechercher dans les buffers' })
vim.keymap.set('n', '<leader>fh', '<cmd>Telescope help_tags<CR>', { desc = 'Rechercher dans l\'aide' })
vim.keymap.set('n', '<leader>fr', '<cmd>Telescope oldfiles<CR>', { desc = 'Fichiers récents' })
vim.keymap.set('n', '<leader>fs', '<cmd>Telescope grep_string<CR>', { desc = 'Rechercher le mot sous le curseur' })
vim.keymap.set('n', '<C-p>', '<cmd>Telescope find_files<CR>', { desc = 'Rechercher des fichiers (Ctrl+P)' })

-- Navigation dans les buffers (améliorée)
vim.keymap.set('n', '<leader>bn', '<cmd>bnext<CR>', { desc = 'Buffer suivant' })
vim.keymap.set('n', '<leader>bp', '<cmd>bprev<CR>', { desc = 'Buffer précédent' })
vim.keymap.set('n', '<leader>bd', '<cmd>bdelete<CR>', { desc = 'Fermer le buffer' })
vim.keymap.set('n', '<S-h>', '<cmd>bprev<CR>', { desc = 'Buffer précédent' })
vim.keymap.set('n', '<S-l>', '<cmd>bnext<CR>', { desc = 'Buffer suivant' })

-- LSP
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = 'Aller à la définition' })
vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, { desc = 'Aller à la déclaration' })
vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, { desc = 'Aller à l\'implémentation' })
vim.keymap.set('n', 'gr', vim.lsp.buf.references, { desc = 'Voir les références' })
vim.keymap.set('n', 'K', vim.lsp.buf.hover, { desc = 'Afficher la documentation' })
vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, { desc = 'Actions de code' })
vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, { desc = 'Renommer' })
vim.keymap.set('n', '<leader>f', function()
  vim.lsp.buf.format { async = true }
end, { desc = 'Formatter le code' })

-- Diagnostic
vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, { desc = 'Diagnostic précédent' })
vim.keymap.set('n', ']d', vim.diagnostic.goto_next, { desc = 'Diagnostic suivant' })
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Ouvrir le diagnostic' })

-- Terminal (raccourcis supplémentaires)
vim.keymap.set('n', '<leader>tt', '<cmd>ToggleTerm<CR>', { desc = 'Ouvrir/Fermer le terminal' })
vim.keymap.set('n', '<leader>tf', '<cmd>ToggleTerm direction=float<CR>', { desc = 'Terminal flottant' })
vim.keymap.set('n', '<leader>tv', '<cmd>ToggleTerm direction=vertical<CR>', { desc = 'Terminal vertical' })
vim.keymap.set('n', '<leader>th', '<cmd>ToggleTerm direction=horizontal<CR>', { desc = 'Terminal horizontal' })

