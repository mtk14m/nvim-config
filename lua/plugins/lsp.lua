-- Configuration LSP (Language Server Protocol)

return {
  -- Configuration LSP
  {
    'neovim/nvim-lspconfig',
    dependencies = {
      'williamboman/mason.nvim',
      'williamboman/mason-lspconfig.nvim',
    },
    config = function()
      -- Configuration Mason (gestionnaire de LSP, DAP, linters, formatters)
      require('mason').setup({
        ui = {
          icons = {
            package_installed = '✓',
            package_pending = '➜',
            package_uninstalled = '✗',
          },
        },
      })

      require('mason-lspconfig').setup({
        ensure_installed = {
          'lua_ls',           -- Lua
          'pyright',          -- Python
          'gopls',            -- Go
          'jdtls',            -- Java
          'ts_ls',            -- TypeScript/JavaScript
          'bashls',           -- Bash
          'yamlls',           -- YAML (DevOps, Kubernetes, Docker Compose, etc.)
          'html',             -- HTML
          'cssls',            -- CSS
          'jsonls',           -- JSON
          'rust_analyzer',    -- Rust
          'dockerls',         -- Docker
          'terraformls',        -- Terraform
        },
        automatic_installation = true,
      })
      
      -- Installer typescript-language-server manuellement si nécessaire
      -- Vous pouvez l'installer avec :Mason et chercher "typescript"

      -- Configuration LSP
      local lspconfig = require('lspconfig')
      local capabilities = require('cmp_nvim_lsp').default_capabilities()

      -- Configuration par défaut pour tous les serveurs LSP
      local on_attach = function(client, bufnr)
        -- Activer le formatage automatique à la sauvegarde
        if client.supports_method('textDocument/formatting') then
          vim.api.nvim_create_autocmd('BufWritePre', {
            buffer = bufnr,
            callback = function()
              vim.lsp.buf.format({ async = false })
            end,
          })
        end
      end

      -- Configuration pour Lua
      lspconfig.lua_ls.setup({
        capabilities = capabilities,
        on_attach = on_attach,
        settings = {
          Lua = {
            runtime = {
              version = 'LuaJIT',
            },
            diagnostics = {
              globals = { 'vim' },
            },
            workspace = {
              library = vim.api.nvim_get_runtime_file('', true),
            },
            telemetry = {
              enable = false,
            },
          },
        },
      })

      -- Configuration pour Python
      lspconfig.pyright.setup({
        capabilities = capabilities,
        on_attach = on_attach,
      })

      -- Configuration pour TypeScript/JavaScript
      lspconfig.ts_ls.setup({
        capabilities = capabilities,
        on_attach = on_attach,
      })

      -- Configuration pour HTML
      lspconfig.html.setup({
        capabilities = capabilities,
        on_attach = on_attach,
      })

      -- Configuration pour CSS
      lspconfig.cssls.setup({
        capabilities = capabilities,
        on_attach = on_attach,
      })

      -- Configuration pour JSON
      lspconfig.jsonls.setup({
        capabilities = capabilities,
        on_attach = on_attach,
      })

      -- Configuration pour Rust
      lspconfig.rust_analyzer.setup({
        capabilities = capabilities,
        on_attach = on_attach,
      })

      -- Configuration pour Go
      lspconfig.gopls.setup({
        capabilities = capabilities,
        on_attach = on_attach,
        settings = {
          gopls = {
            analyses = {
              unusedparams = true,
            },
            staticcheck = true,
          },
        },
      })

      -- Configuration pour Java
      lspconfig.jdtls.setup({
        capabilities = capabilities,
        on_attach = on_attach,
        root_dir = function(fname)
          return require('lspconfig.util').root_pattern('pom.xml', 'build.gradle', '.git')(fname)
            or require('lspconfig.util').path.dirname(fname)
        end,
      })

      -- Configuration pour Bash
      lspconfig.bashls.setup({
        capabilities = capabilities,
        on_attach = on_attach,
      })

      -- Configuration pour YAML (DevOps, Kubernetes, Docker Compose, etc.)
      lspconfig.yamlls.setup({
        capabilities = capabilities,
        on_attach = on_attach,
        settings = {
          yaml = {
            schemas = {
              kubernetes = '*.yaml',
              ['http://json.schemastore.org/kustomization'] = 'kustomization.yaml',
              ['http://json.schemastore.org/docker-compose'] = 'docker-compose*.yaml',
              ['http://json.schemastore.org/github-workflow'] = '.github/workflows/*',
              ['http://json.schemastore.org/github-action'] = '.github/action.{yml,yaml}',
              ['http://json.schemastore.org/ansible-stable-2.9'] = 'roles/*/tasks/*.{yaml,yml}',
              ['http://json.schemastore.org/ansible-playbook'] = '*playbook*.{yaml,yml}',
            },
            format = {
              enable = true,
            },
            validate = true,
            completion = true,
            hover = true,
          },
        },
      })

      -- Configuration pour Docker
      lspconfig.dockerls.setup({
        capabilities = capabilities,
        on_attach = on_attach,
      })

      -- Configuration pour Terraform
      lspconfig.terraformls.setup({
        capabilities = capabilities,
        on_attach = on_attach,
      })

      -- Signes pour les diagnostics
      local signs = { Error = '✗', Warn = '⚠', Hint = '💡', Info = 'ℹ' }
      for type, icon in pairs(signs) do
        local hl = 'DiagnosticSign' .. type
        vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = '' })
      end

      -- Configuration des diagnostics
      vim.diagnostic.config({
        virtual_text = {
          prefix = '●',
          spacing = 4,
        },
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
      })
    end,
  },

  -- Gestionnaire de LSP, DAP, linters, formatters
  {
    'williamboman/mason.nvim',
    build = ':MasonUpdate',
  },

  -- Intégration Mason avec LSP
  {
    'williamboman/mason-lspconfig.nvim',
  },

  -- UI pour LSP (optionnel - peut être commenté si problème)
  {
    'glepnir/lspsaga.nvim',
    event = 'LspAttach',
    config = function()
      require('lspsaga').setup({
        symbol_in_winbar = {
          enable = true,
        },
        ui = {
          code_action = '💡',
        },
      })
    end,
    dependencies = {
      { 'nvim-tree/nvim-web-devicons' },
      { 'nvim-treesitter/nvim-treesitter' },
    },
  },
}

