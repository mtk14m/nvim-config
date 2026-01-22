-- Configuration du terminal intégré

return {
  {
    'akinsho/toggleterm.nvim',
    version = '*',
    config = function()
      require('toggleterm').setup({
        size = 20,
        open_mapping = [[<C-\>]],
        hide_numbers = true,
        shade_filetypes = {},
        shade_terminals = false, -- Désactiver l'ombrage pour éviter les problèmes de couleur
        shading_factor = 0,
        start_in_insert = true,
        insert_mappings = true,
        persist_size = true,
        direction = 'horizontal',
        close_on_exit = true,
        shell = vim.o.shell,
        highlights = {
          Normal = {
            guibg = '#1e1e2e', -- Fond sombre pour le terminal
            guifg = '#cdd6f4', -- Texte clair
          },
          NormalFloat = {
            guibg = '#1e1e2e',
            guifg = '#cdd6f4',
          },
          FloatBorder = {
            guifg = '#6c7086', -- Bordure grise (pas de cyan)
            guibg = '#1e1e2e',
          },
        },
        float_opts = {
          border = 'single', -- Bordure simple sans effet
          winblend = 0, -- Pas de transparence/flou
          highlights = {
            border = 'FloatBorder',
            background = 'NormalFloat',
          },
        },
      })
      
      -- Configuration des couleurs du terminal pour améliorer la lisibilité
      vim.api.nvim_create_autocmd('TermOpen', {
        pattern = '*',
        callback = function()
          -- Définir les couleurs du terminal pour une meilleure lisibilité (sans cyan)
          vim.cmd([[
            highlight TermCursor ctermfg=15 ctermbg=242 guifg=#cdd6f4 guibg=#6c7086
            highlight TermCursorNC ctermfg=15 ctermbg=242 guifg=#cdd6f4 guibg=#6c7086
            highlight! link TermCursor Cursor
            highlight! TermCursorNC guibg=#6c7086
            highlight! TermNormal guibg=#1e1e2e guifg=#cdd6f4
            highlight! TermNormalNC guibg=#1e1e2e guifg=#6c7086
          ]])
        end,
      })

      -- Fonction pour créer un terminal flottant
      local Terminal = require('toggleterm.terminal').Terminal
      local lazygit = Terminal:new({
        cmd = 'lazygit',
        dir = 'git_dir',
        direction = 'float',
        float_opts = {
          border = 'single',
          winblend = 0, -- Pas de transparence
        },
        -- Fonction à exécuter à l'ouverture
        on_open = function(term)
          vim.cmd('startinsert!')
          vim.api.nvim_buf_set_keymap(term.bufnr, 'n', 'q', '<cmd>close<CR>', { noremap = true, silent = true })
        end,
        -- Fonction à exécuter à la fermeture
        on_close = function(term)
          vim.cmd('startinsert!')
        end,
      })

      -- Raccourcis pour le terminal
      vim.keymap.set('n', '<leader>tt', '<cmd>ToggleTerm<CR>', { desc = 'Ouvrir/Fermer le terminal' })
      vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], { desc = 'Quitter le mode terminal' })
      vim.keymap.set('t', '<C-h>', [[<C-\><C-n><C-w>h]], { desc = 'Aller à la fenêtre gauche' })
      vim.keymap.set('t', '<C-j>', [[<C-\><C-n><C-w>j]], { desc = 'Aller à la fenêtre du bas' })
      vim.keymap.set('t', '<C-k>', [[<C-\><C-n><C-w>k]], { desc = 'Aller à la fenêtre du haut' })
      vim.keymap.set('t', '<C-l>', [[<C-\><C-n><C-w>l]], { desc = 'Aller à la fenêtre droite' })
      
      -- Terminal flottant
      vim.keymap.set('n', '<leader>tf', function()
        require('toggleterm').toggle(1, 0.3, vim.fn.getcwd(), 'float')
      end, { desc = 'Terminal flottant' })
      
      -- Terminal vertical
      vim.keymap.set('n', '<leader>tv', function()
        require('toggleterm').toggle(1, vim.o.columns * 0.4, vim.fn.getcwd(), 'vertical')
      end, { desc = 'Terminal vertical' })
      
      -- Terminal horizontal
      vim.keymap.set('n', '<leader>th', function()
        require('toggleterm').toggle(1, 20, vim.fn.getcwd(), 'horizontal')
      end, { desc = 'Terminal horizontal' })
      
      -- LazyGit intégré
      vim.keymap.set('n', '<leader>tg', function()
        lazygit:toggle()
      end, { desc = 'Ouvrir LazyGit' })
    end,
  },
}

