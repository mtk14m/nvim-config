-- Configuration Git

return {
  -- Signes Git dans la marge
  {
    'lewis6991/gitsigns.nvim',
    config = function()
      require('gitsigns').setup({
        signs = {
          add = { text = '+' },
          change = { text = '~' },
          delete = { text = '_' },
          topdelete = { text = '‾' },
          changedelete = { text = '~' },
        },
        on_attach = function(bufnr)
          local gs = package.loaded.gitsigns

          local function map(mode, l, r, opts)
            opts = opts or {}
            opts.buffer = bufnr
            vim.keymap.set(mode, l, r, opts)
          end

          -- Navigation
          map('n', ']c', function()
            if vim.wo.diff then return ']c' end
            vim.schedule(function() gs.next_hunk() end)
            return '<Ignore>'
          end, { expr = true, desc = 'Hunk suivant' })

          map('n', '[c', function()
            if vim.wo.diff then return '[c' end
            vim.schedule(function() gs.prev_hunk() end)
            return '<Ignore>'
          end, { expr = true, desc = 'Hunk précédent' })

          -- Actions
          map('n', '<leader>hs', gs.stage_hunk, { desc = 'Stager le hunk' })
          map('n', '<leader>hr', gs.reset_hunk, { desc = 'Réinitialiser le hunk' })
          map('v', '<leader>hs', function() gs.stage_hunk { vim.fn.line('.'), vim.fn.line('v') } end, { desc = 'Stager la sélection' })
          map('v', '<leader>hr', function() gs.reset_hunk { vim.fn.line('.'), vim.fn.line('v') } end, { desc = 'Réinitialiser la sélection' })
          map('n', '<leader>hS', gs.stage_buffer, { desc = 'Stager le buffer' })
          map('n', '<leader>hu', gs.undo_stage_hunk, { desc = 'Annuler le stage' })
          map('n', '<leader>hR', gs.reset_buffer, { desc = 'Réinitialiser le buffer' })
          map('n', '<leader>hp', gs.preview_hunk, { desc = 'Prévisualiser le hunk' })
          map('n', '<leader>hb', function() gs.blame_line { full = true } end, { desc = 'Blame de la ligne' })
          map('n', '<leader>tb', gs.toggle_current_line_blame, { desc = 'Toggle blame' })
          map('n', '<leader>hd', gs.diffthis, { desc = 'Diff' })
          map('n', '<leader>hD', function() gs.diffthis('~') end, { desc = 'Diff avec HEAD' })
          map('n', '<leader>td', gs.toggle_deleted, { desc = 'Toggle supprimé' })
        end,
      })
    end,
  },
}

