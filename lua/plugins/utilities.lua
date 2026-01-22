-- Utilitaires divers

return {
  -- Commenter le code facilement
  {
    'numToStr/Comment.nvim',
    config = function()
      require('Comment').setup({
        toggler = {
          line = 'gcc',
          block = 'gbc',
        },
        opleader = {
          line = 'gc',
          block = 'gb',
        },
      })
    end,
  },

  -- Parenthèses, crochets, etc. automatiques
  {
    'windwp/nvim-autopairs',
    event = 'InsertEnter',
    config = function()
      require('nvim-autopairs').setup({})
      local cmp_autopairs = require('nvim-autopairs.completion.cmp')
      local cmp = require('cmp')
      cmp.event:on('confirm_done', cmp_autopairs.on_confirm_done())
    end,
    dependencies = { 'hrsh7th/nvim-cmp' },
  },

  -- Surligner les occurrences du mot sous le curseur
  {
    'RRethy/vim-illuminate',
    config = function()
      require('illuminate').configure({
        delay = 200,
        large_file_cutoff = 2000,
        large_file_overrides = {
          providers = { 'lsp' },
        },
      })
    end,
  },

  -- Amélioration de la navigation avec /
  {
    'haya14busa/vim-asterisk',
    config = function()
      vim.g['asterisk#keeppos'] = 1
    end,
  },

  -- Amélioration de la sélection visuelle
  {
    'terryma/vim-expand-region',
  },

  -- Afficher les couleurs CSS/HEX
  {
    'norcalli/nvim-colorizer.lua',
    config = function()
      require('colorizer').setup({
        '*',
        css = { rgb_fn = true },
        html = { names = false },
      })
    end,
  },

  -- Afficher les caractères invisibles
  {
    'lukas-reineke/virt-column.nvim',
    config = function()
      require('virt-column').setup({
        char = '│',
      })
    end,
  },
}

