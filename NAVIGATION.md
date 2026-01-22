# Guide de Navigation et Autocomplétion

## 🚀 Navigation dans les fichiers

### Recherche rapide de fichiers
- **`<C-p>`** ou **`<leader>ff`** (Espace + ff) : Rechercher des fichiers (comme Ctrl+P dans VSCode)
- **`<leader>fr`** : Fichiers récemment ouverts
- **`<leader>fs`** : Rechercher le mot sous le curseur dans tous les fichiers

### Recherche dans le contenu
- **`<leader>fg`** : Recherche en temps réel dans tous les fichiers (live grep)
- **`<leader>fb`** : Rechercher dans les buffers ouverts

### Explorateur de fichiers
- **`<C-e>`** : Ouvrir/Fermer l'explorateur de fichiers
- **`<leader>e`** : Focus sur l'explorateur
- Dans l'explorateur :
  - **`<CR>`** ou **`o`** : Ouvrir le fichier
  - **`<C-v>`** : Ouvrir en split vertical
  - **`<C-s>`** : Ouvrir en split horizontal
  - **`i`** : Toggle fichiers ignorés
  - **`.`** : Toggle fichiers cachés

### Navigation entre les buffers
- **`<S-h>`** : Buffer précédent
- **`<S-l>`** : Buffer suivant
- **`<leader>bn`** : Buffer suivant
- **`<leader>bp`** : Buffer précédent
- **`<leader>bd`** : Fermer le buffer actuel
- **`<leader>fb`** : Rechercher dans les buffers ouverts

## ⚡ Navigation rapide dans le texte (Hop.nvim)

### Navigation par caractère
- **`f`** + lettre : Aller au caractère suivant dans la ligne
- **`F`** + lettre : Aller au caractère précédent dans la ligne
- **`t`** + lettre : Aller juste avant le caractère suivant
- **`T`** + lettre : Aller juste après le caractère précédent

### Navigation par mot/ligne
- **`<leader>w`** : Aller à n'importe quel mot visible
- **`<leader>l`** : Aller à n'importe quelle ligne visible

## 💡 Autocomplétion

### Utilisation de base
- **Tapez du code** : L'autocomplétion apparaît automatiquement
- **`<Tab>`** : Sélectionner la suggestion suivante
- **`<S-Tab>`** : Sélectionner la suggestion précédente
- **`<C-n>`** : Sélectionner la suggestion suivante (alternative)
- **`<C-p>`** : Sélectionner la suggestion précédente (alternative)
- **`<CR>`** (Enter) : Confirmer la sélection
- **`<C-Space>`** : Forcer l'ouverture du menu d'autocomplétion
- **`<C-e>`** : Fermer le menu d'autocomplétion

### Navigation dans la documentation
- **`<C-b>`** : Scroll vers le haut dans la documentation
- **`<C-f>`** : Scroll vers le bas dans la documentation

### Sources d'autocomplétion
L'autocomplétion utilise plusieurs sources (par ordre de priorité) :
1. **LSP** : Suggestions intelligentes du serveur de langage
2. **Snippets** : Snippets de code (comme dans VSCode)
3. **Buffer** : Mots du fichier actuel
4. **Path** : Chemins de fichiers

## 🎯 Navigation LSP

- **`gd`** : Aller à la définition
- **`gD`** : Aller à la déclaration
- **`gi`** : Aller à l'implémentation
- **`gr`** : Voir toutes les références
- **`K`** : Afficher la documentation (hover)

## 📝 Conseils pratiques

1. **Pour ouvrir rapidement un fichier** : Utilisez `<C-p>` (comme dans VSCode)
2. **Pour chercher du texte** : Utilisez `<leader>fg` pour une recherche en temps réel
3. **Pour naviguer rapidement** : Utilisez `f` + lettre pour aller directement à un caractère
4. **L'autocomplétion est contextuelle** : Elle s'adapte au type de fichier et au contexte
5. **Les snippets fonctionnent** : Tapez un mot-clé et appuyez sur Tab pour développer

## 🔧 Personnalisation

Tous les raccourcis peuvent être modifiés dans `lua/config/keymaps.lua`

