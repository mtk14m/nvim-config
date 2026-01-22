-- Plugins pour améliorer la navigation

return {
  -- Navigation rapide dans le texte (comme EasyMotion)
  {
    'phaazon/hop.nvim',
    branch = 'v2',
    config = function()
      require('hop').setup({
        keys = 'etovxqpdygfblzhckisuran',
        -- Configuration pour éviter les erreurs de colonne
        jump_on_sole_occurrence = false,
        create_hl_autocmd = false,
      })
      
      -- Raccourcis pour Hop (configuration sécurisée sans override de f/F/t/T)
      -- Note: f/F/t/T sont déjà utilisés par Vim pour la navigation, on les laisse intacts
      -- Utilisez plutôt les raccourcis leader pour Hop
      
      vim.keymap.set('n', '<leader>w', function()
        require('hop').hint_words()
      end, { desc = 'Aller au mot' })
      
      vim.keymap.set('n', '<leader>l', function()
        require('hop').hint_lines()
      end, { desc = 'Aller à la ligne' })
      
      vim.keymap.set('n', '<leader>c', function()
        require('hop').hint_char1()
      end, { desc = 'Aller au caractère' })
    end,
  },

  -- Navigation intelligente entre les mots
  {
    'chaoren/vim-wordmotion',
  },
}

