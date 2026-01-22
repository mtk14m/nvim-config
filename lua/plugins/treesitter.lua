-- Configuration de Treesitter (coloration syntaxique améliorée)

return {
  {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    event = { 'BufReadPost', 'BufNewFile' },
    config = function()
      local status_ok, treesitter = pcall(require, 'nvim-treesitter.configs')
      if not status_ok then
        return
      end
      treesitter.setup({
        ensure_installed = {
          'lua',
          'python',
          'javascript',
          'typescript',
          'html',
          'css',
          'json',
          'rust',
          'go',
          'java',
          'bash',
          'markdown',
          'yaml',
          'dockerfile',
          'sql',
          'hcl',              -- Terraform
          'toml',             -- Cargo, pyproject.toml
        },
        highlight = {
          enable = true,
          additional_vim_regex_highlighting = false,
        },
        indent = {
          enable = true,
        },
        -- autotag est géré par nvim-ts-autotag séparément
      })
    end,
  },

  -- Auto-fermeture des balises HTML
  {
    'windwp/nvim-ts-autotag',
  },
}

