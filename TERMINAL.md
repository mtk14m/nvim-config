# Guide du Terminal Intégré

## 🚀 Ouvrir le terminal

### Méthode principale

**`<C-\>`** (Ctrl + Backslash) : Ouvrir/Fermer le terminal horizontal

C'est le raccourci le plus rapide et le plus pratique !

### Autres méthodes

- **`<leader>tt`** (Espace + tt) : Ouvrir/Fermer le terminal horizontal
- **`<leader>tf`** (Espace + tf) : Terminal flottant (au-dessus de l'éditeur)
- **`<leader>tv`** (Espace + tv) : Terminal vertical (à droite)
- **`<leader>th`** (Espace + th) : Terminal horizontal (en bas)

## ⌨️ Navigation dans le terminal

### Quitter le mode terminal

- **`<Esc>`** : Quitter le mode terminal et revenir au mode normal
- **`<C-\><C-n>`** : Alternative pour quitter le mode terminal

### Naviguer entre les fenêtres depuis le terminal

Quand vous êtes dans le terminal, vous pouvez naviguer vers l'éditeur :

- **`<C-h>`** : Aller à la fenêtre gauche
- **`<C-j>`** : Aller à la fenêtre du bas
- **`<C-k>`** : Aller à la fenêtre du haut
- **`<C-l>`** : Aller à la fenêtre droite

## 💡 Utilisation pratique

### Exemple 1 : Exécuter une commande rapide

1. Appuyez sur **Ctrl + Backslash** (`<C-\>`)
2. Le terminal s'ouvre en bas
3. Tapez votre commande (par exemple `ls` ou `git status`)
4. Appuyez sur **Esc** pour revenir à l'éditeur

### Exemple 2 : Terminal flottant

1. Appuyez sur **Espace + tf**
2. Un terminal flottant s'ouvre au-dessus de l'éditeur
3. Parfait pour des commandes rapides sans perdre de vue votre code

### Exemple 3 : Terminal vertical

1. Appuyez sur **Espace + tv**
2. Un terminal s'ouvre à droite
3. Idéal pour avoir le terminal et le code côte à côte

## 🎯 Fonctionnalités

### Terminal persistant

- Le terminal reste ouvert même quand vous changez de fichier
- Vous pouvez basculer entre l'éditeur et le terminal facilement

### Terminal contextuel

- Le terminal s'ouvre dans le répertoire du fichier actuel
- Parfait pour exécuter des commandes liées à votre projet

### Terminal flottant

- Le terminal flottant est au-dessus de votre code
- Il se ferme automatiquement après l'exécution d'une commande (optionnel)

## 🔧 Personnalisation

### Changer la taille du terminal

La taille par défaut est de 20 lignes. Pour changer :

1. Modifiez `lua/plugins/terminal.lua`
2. Changez la valeur `size = 20` à la taille souhaitée

### Changer la direction par défaut

Par défaut, le terminal s'ouvre en horizontal. Pour changer :

1. Modifiez `lua/plugins/terminal.lua`
2. Changez `direction = 'horizontal'` à `'vertical'` ou `'float'`

## 📋 Raccourcis récapitulatifs

| Raccourci | Action |
|-----------|--------|
| `<C-\>` | Ouvrir/Fermer terminal (horizontal) |
| `<leader>tt` | Ouvrir/Fermer terminal (horizontal) |
| `<leader>tf` | Terminal flottant |
| `<leader>tv` | Terminal vertical |
| `<leader>th` | Terminal horizontal |
| `<Esc>` (dans terminal) | Quitter le mode terminal |
| `<C-h/j/k/l>` (dans terminal) | Naviguer vers les fenêtres |

## 🎉 Astuces

1. **Pour exécuter rapidement une commande** : Utilisez `<C-\>` pour ouvrir, tapez la commande, puis `<Esc>` pour fermer
2. **Pour garder le terminal ouvert** : Utilisez `<leader>th` pour un terminal horizontal permanent
3. **Pour un terminal discret** : Utilisez `<leader>tf` pour un terminal flottant qui ne prend pas trop de place

