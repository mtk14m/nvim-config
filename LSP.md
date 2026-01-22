# Configuration LSP et Autocomplétion

## 🚀 Langages supportés

Votre configuration Neovim est maintenant configurée pour l'autocomplétion complète avec LSP pour :

### ✅ Langages configurés

- **Go** (`gopls`) - Autocomplétion, navigation, refactoring
- **Java** (`jdtls`) - Autocomplétion complète, navigation dans les projets Maven/Gradle
- **TypeScript/JavaScript** (`ts_ls`) - Autocomplétion moderne
- **Python** (`pyright`) - Autocomplétion, type checking
- **Bash** (`bashls`) - Autocomplétion pour scripts shell
- **Lua** (`lua_ls`) - Pour la configuration Neovim
- **Rust** (`rust_analyzer`) - Support complet Rust
- **HTML/CSS/JSON** - Support web

## 📦 Installation automatique

Tous les serveurs LSP s'installent automatiquement via Mason lors du premier lancement de Neovim.

### Pour vérifier l'installation

1. Dans Neovim, tapez `:Mason`
2. Vous verrez tous les serveurs LSP disponibles
3. Les serveurs marqués d'une ✓ sont installés

### Pour installer manuellement un serveur

1. Tapez `:Mason` dans Neovim
2. Utilisez `/` pour rechercher un serveur
3. Appuyez sur `i` pour installer
4. Appuyez sur `u` pour mettre à jour
5. Appuyez sur `X` pour désinstaller

## 💡 Utilisation de l'autocomplétion

### Fonctionnalités automatiques

1. **Autocomplétion intelligente** :
   - Apparaît automatiquement quand vous tapez
   - Utilise le contexte du code
   - Suggère les méthodes, variables, fonctions disponibles

2. **Navigation dans le code** :
   - `gd` : Aller à la définition
   - `gD` : Aller à la déclaration
   - `gi` : Aller à l'implémentation
   - `gr` : Voir toutes les références
   - `K` : Afficher la documentation (hover)

3. **Actions de code** :
   - `<leader>ca` : Actions de code (refactoring, corrections)
   - `<leader>rn` : Renommer un symbole
   - `<leader>f` : Formatter le code

4. **Diagnostics** :
   - Les erreurs s'affichent automatiquement
   - `[d` : Diagnostic précédent
   - `]d` : Diagnostic suivant
   - `<leader>e` : Afficher le diagnostic en flottant

### Formatage automatique

Le code est formaté automatiquement à chaque sauvegarde (`Ctrl+S`).

## 🔧 Configuration spécifique par langage

### Go (gopls)

- Analyse des paramètres non utilisés
- Staticcheck activé
- Support complet des modules Go

### Java (jdtls)

- Détection automatique des projets Maven/Gradle
- Support complet des projets Java
- Navigation dans les dépendances

### TypeScript/JavaScript (ts_ls)

- Support des fichiers `.ts`, `.tsx`, `.js`, `.jsx`
- Autocomplétion avec types
- Navigation dans les modules

### Python (pyright)

- Type checking
- Autocomplétion avec types
- Support des environnements virtuels

### Bash (bashls)

- Autocomplétion pour les commandes shell
- Vérification de syntaxe
- Suggestions pour les scripts bash

## 🎯 Raccourcis LSP essentiels

| Raccourci | Action |
|-----------|--------|
| `gd` | Aller à la définition |
| `K` | Documentation (hover) |
| `<leader>ca` | Actions de code |
| `<leader>rn` | Renommer |
| `<leader>f` | Formatter |
| `[d` / `]d` | Diagnostic précédent/suivant |

## 🐛 Dépannage

### L'autocomplétion ne fonctionne pas

1. Vérifiez que le serveur LSP est installé : `:Mason`
2. Vérifiez que le serveur est actif : `:LspInfo`
3. Redémarrez le serveur : `:LspRestart`

### Java ne fonctionne pas

Java nécessite parfois une configuration supplémentaire. Si vous avez des problèmes :

1. Assurez-vous d'avoir Java installé
2. Pour les projets Maven/Gradle, assurez-vous d'être dans le répertoire racine du projet
3. Vérifiez avec `:LspInfo` que jdtls est actif

### Go ne fonctionne pas

1. Assurez-vous d'avoir Go installé
2. Le serveur `gopls` doit être installé (vérifiez avec `:Mason`)
3. Ouvrez un fichier `.go` et attendez quelques secondes

## 📚 Ressources

- [Documentation LSP](https://microsoft.github.io/language-server-protocol/)
- [Mason.nvim](https://github.com/williamboman/mason.nvim)
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)

