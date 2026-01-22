# Configuration Neovim Moderne

Une configuration Neovim moderne, simple et visuellement agréable, similaire à VSCode, parfaite pour débuter.

## ✨ Fonctionnalités

- 🎨 **Thème moderne** : Catppuccin (thème sombre et élégant)
- 📁 **Explorateur de fichiers** : Nvim-tree (comme dans VSCode)
- 🔍 **Recherche puissante** : Telescope (recherche de fichiers, contenu, etc.)
- 💡 **Autocomplétion intelligente** : nvim-cmp avec LSP
- 🛠️ **Support LSP** : Auto-installation des serveurs de langage
- 📊 **Barre de statut** : Lualine avec informations Git
- 📑 **Onglets** : Bufferline pour naviguer entre les fichiers
- 🌳 **Coloration syntaxique** : Treesitter pour une meilleure coloration
- 🔧 **Formatage automatique** : Formatage à la sauvegarde
- 🎯 **Git intégré** : Signes Git dans la marge

## 📋 Prérequis

- Neovim 0.9.0 ou supérieur
- Git
- Un terminal avec support 24-bit colors

## 🚀 Installation

1. **Cloner ou copier cette configuration** dans votre répertoire de configuration Neovim :

```bash
# Sur macOS/Linux
cp -r nvim-config ~/.config/nvim

# Ou si vous êtes déjà dans le répertoire
cp -r . ~/.config/nvim
```

2. **Lancer Neovim** :

```bash
nvim
```

3. **Les plugins s'installeront automatiquement** lors du premier lancement grâce à lazy.nvim.

## ⌨️ Raccourcis clavier principaux

### Navigation de base
- `<C-s>` : Sauvegarder le fichier (comme dans VSCode)
- `<C-q>` : Quitter
- `<C-e>` : Ouvrir/Fermer l'explorateur de fichiers
- `<C-h/j/k/l>` : Naviguer entre les fenêtres

### Recherche
- `<leader>ff` : Rechercher des fichiers
- `<leader>fg` : Rechercher dans le contenu des fichiers
- `<leader>fb` : Rechercher dans les buffers ouverts
- `<leader>fh` : Rechercher dans l'aide

### Navigation dans les buffers
- `<leader>bn` : Buffer suivant
- `<leader>bp` : Buffer précédent
- `<leader>bd` : Fermer le buffer actuel

### LSP (Language Server Protocol)
- `gd` : Aller à la définition
- `K` : Afficher la documentation
- `<leader>ca` : Actions de code
- `<leader>rn` : Renommer
- `<leader>f` : Formatter le code
- `[d` / `]d` : Diagnostic précédent/suivant

### Git
- `]c` / `[c` : Hunk Git suivant/précédent
- `<leader>hs` : Stager le hunk
- `<leader>hp` : Prévisualiser le hunk

### Édition
- `<A-j>` / `<A-k>` : Déplacer la ligne vers le bas/haut
- `<C-d>` : Dupliquer la ligne
- `<C-/>` : Commenter/Décommenter

## 🎨 Personnalisation

### Changer le thème

Pour changer le thème Catppuccin, modifiez `lua/plugins/ui.lua` :

```lua
flavour = 'mocha', -- latte, frappe, macchiato, mocha
```

### Ajouter des serveurs LSP

Modifiez `lua/plugins/lsp.lua` et ajoutez dans la liste `ensure_installed` :

```lua
ensure_installed = {
  'lua_ls',
  'pyright',
  -- Ajoutez vos serveurs ici
},
```

### Modifier les raccourcis

Tous les raccourcis sont dans `lua/config/keymaps.lua`. Vous pouvez les modifier selon vos préférences.

## 📁 Structure des fichiers

```
nvim-config/
├── init.lua                 # Point d'entrée
├── lua/
│   ├── config/
│   │   ├── options.lua      # Options de base
│   │   └── keymaps.lua      # Raccourcis clavier
│   └── plugins/
│       ├── init.lua         # Configuration lazy.nvim
│       ├── ui.lua           # Plugins d'interface
│       ├── lsp.lua          # Configuration LSP
│       ├── completion.lua   # Autocomplétion
│       ├── telescope.lua    # Recherche
│       ├── treesitter.lua   # Coloration syntaxique
│       ├── git.lua          # Intégration Git
│       └── utilities.lua    # Utilitaires
└── README.md
```

## 🔧 Dépannage

### Les plugins ne s'installent pas

Assurez-vous d'avoir une connexion Internet et que Git est installé. Relancez Neovim.

### Les couleurs ne s'affichent pas correctement

Vérifiez que votre terminal supporte les couleurs 24-bit. Ajoutez dans votre `.zshrc` ou `.bashrc` :

```bash
export TERM=xterm-256color
```

### Le LSP ne fonctionne pas

Les serveurs LSP s'installent automatiquement via Mason. Vous pouvez vérifier avec `:Mason` dans Neovim.

## 📚 Ressources

- [Documentation Neovim](https://neovim.io/doc/)
- [Lazy.nvim](https://github.com/folke/lazy.nvim)
- [Catppuccin](https://github.com/catppuccin/nvim)

## 💡 Conseils pour débuter

1. **Utilisez l'explorateur de fichiers** : `<C-e>` pour voir votre structure de projet
2. **Explorez avec Telescope** : `<leader>ff` pour trouver rapidement des fichiers
3. **Utilisez l'autocomplétion** : Tapez du code et utilisez `<Tab>` pour compléter
4. **Apprenez les raccourcis progressivement** : Commencez par les plus basiques
5. **Personnalisez** : N'hésitez pas à modifier la configuration selon vos besoins

## 🎉 Profitez de votre nouvelle configuration Neovim !

Cette configuration est conçue pour être simple, moderne et productive. N'hésitez pas à l'adapter à vos besoins !

# nvim-config
