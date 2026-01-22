-- Configuration de Telescope (recherche et navigation)

return {
  {
    'nvim-telescope/telescope.nvim',
    version = '*',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-telescope/telescope-ui-select.nvim',
    },
    config = function()
      require('telescope').setup({
        defaults = {
          mappings = {
            i = {
              ['<C-u>'] = false,
              ['<C-d>'] = false,
              ['<C-j>'] = require('telescope.actions').move_selection_next,
              ['<C-k>'] = require('telescope.actions').move_selection_previous,
              ['<C-q>'] = require('telescope.actions').send_to_qflist + require('telescope.actions').open_qflist,
            },
          },
          file_ignore_patterns = {
            'node_modules',
            '.git',
            '.DS_Store',
            '%.pyc',
            '__pycache__',
          },
          prompt_prefix = '🔍 ',
          selection_caret = '➤ ',
          entry_prefix = '  ',
          initial_mode = 'insert',
          selection_strategy = 'reset',
          sorting_strategy = 'descending',
          layout_strategy = 'horizontal',
          layout_config = {
            horizontal = {
              mirror = false,
            },
            vertical = {
              mirror = false,
            },
          },
          -- Désactiver le highlight Treesitter dans les previews pour éviter l'erreur ft_to_lang
          preview = {
            treesitter = {
              enable = false,
            },
          },
        },
        pickers = {
          find_files = {
            hidden = true,
            find_command = (function()
              -- Vérifier si fd est disponible
              if vim.fn.executable('fd') == 1 then
                return { 'fd', '--type', 'f', '--hidden', '--follow', '--exclude', '.git' }
              else
                -- Utiliser find par défaut si fd n'est pas disponible
                return { 'find', '.', '-type', 'f', '-not', '-path', '*/.git/*' }
              end
            end)(),
          },
          live_grep = {
            additional_args = function()
              -- Vérifier si ripgrep est disponible
              if vim.fn.executable('rg') == 1 then
                return { '--hidden' }
              else
                return {}
              end
            end,
          },
        },
        extensions = {
          ['ui-select'] = {
            require('telescope.themes').get_dropdown(),
          },
        },
      })

      require('telescope').load_extension('ui-select')
    end,
  },

  {
    'nvim-telescope/telescope-ui-select.nvim',
  },
}

