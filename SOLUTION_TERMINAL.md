# Solution pour le problème de couleur turquoise/cyan dans Terminal macOS

## 🔍 Problème identifié

Le Terminal macOS par défaut **ne supporte pas les true colors (24-bit)**. Cela cause des problèmes d'affichage avec les thèmes modernes comme Catppuccin, qui utilisent des couleurs RGB.

## ✅ Solutions trouvées

### Solution 1 : Utiliser iTerm2 (Recommandé)

**iTerm2 supporte les true colors** et affichera correctement les thèmes Neovim.

1. Téléchargez iTerm2 : https://iterm2.com/
2. Installez-le
3. Configurez les variables d'environnement dans votre `~/.zshrc` :

```bash
export TERM="xterm-256color"
export COLORTERM="truecolor"
```

4. Redémarrez votre terminal
5. Lancez Neovim - les couleurs devraient être correctes

### Solution 2 : Configurer le Terminal macOS (Solution actuelle)

La configuration actuelle détecte automatiquement le Terminal macOS et :
- Désactive `termguicolors` (pas de support true color)
- Utilise les couleurs 256 couleurs avec `ctermbg`/`ctermfg`
- Force un fond sombre pour éviter le turquoise

### Solution 3 : Configurer les variables d'environnement

Ajoutez dans votre `~/.zshrc` ou `~/.bash_profile` :

```bash
# Pour Terminal macOS
export TERM="xterm-256color"

# Pour iTerm2 ou autres terminaux avec true color
export TERM="xterm-256color"
export COLORTERM="truecolor"
```

Puis rechargez :
```bash
source ~/.zshrc
```

## 🎯 Recommandation

**Utilisez iTerm2** pour une meilleure expérience :
- Support complet des true colors
- Meilleure performance
- Plus de fonctionnalités
- Compatibilité parfaite avec Neovim

## 📝 Configuration iTerm2 recommandée

1. **Profils → Colors** :
   - Choisissez un thème sombre (Dark Background)
   - Désactivez "Cursor Boost" (mettre à 0)
   - Réduisez "Minimum Contrast" si les couleurs sont trop ternes

2. **Profils → Text** :
   - Cochez "Use bright colors for bold text" si nécessaire

3. **Profils → Terminal** :
   - Report Terminal Type : `xterm-256color`

## 🔧 Si le problème persiste

1. Vérifiez que `termguicolors` est bien configuré dans Neovim
2. Vérifiez les variables d'environnement : `echo $TERM` et `echo $COLORTERM`
3. Testez avec iTerm2 pour confirmer que c'est bien un problème de terminal

## 📚 Sources

- Reddit r/neovim : Discussions sur les problèmes de couleurs
- Stack Overflow : Solutions pour termguicolors
- Documentation iTerm2 : Configuration des couleurs

