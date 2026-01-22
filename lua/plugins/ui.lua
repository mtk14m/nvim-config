-- Plugins pour l'interface utilisateur

return {
  -- Thème moderne et beau
  {
    'catppuccin/nvim',
    name = 'catppuccin',
    priority = 1000,
    config = function()
      require('catppuccin').setup({
        flavour = 'mocha', -- latte, frappe, macchiato, mocha
        transparent_background = false,
        background = {
          light = 'latte',
          dark = 'mocha',
        },
        show_end_of_buffer = false,
        term_colors = true, -- Activer les couleurs du terminal pour éviter les problèmes de lisibilité
        dim_inactive = {
          enabled = false,
          shade = 'dark',
          percentage = 0.15,
        },
        no_italic = false,
        no_bold = false,
        styles = {
          comments = { 'italic' },
          conditionals = { 'italic' },
          loops = {},
          functions = {},
          keywords = {},
          strings = {},
          variables = {},
          numbers = {},
          booleans = {},
          properties = {},
          types = {},
          operators = {},
        },
        color_overrides = {},
        custom_highlights = {
          -- Corriger le fond turquoise/cyan - forcer toutes les zones
          Normal = { bg = '#1e1e2e', fg = '#cdd6f4' },
          NormalFloat = { bg = '#1e1e2e', fg = '#cdd6f4' },
          NonText = { bg = '#1e1e2e', fg = '#45475a' },
          EndOfBuffer = { bg = '#1e1e2e', fg = '#1e1e2e' },
          MsgArea = { bg = '#1e1e2e', fg = '#cdd6f4' },
          StatusLine = { bg = '#313244', fg = '#cdd6f4' },
          StatusLineNC = { bg = '#1e1e2e', fg = '#6c7086' },
          WinSeparator = { bg = '#1e1e2e', fg = '#6c7086' },
        },
        integrations = {
          cmp = true,
          gitsigns = true,
          nvimtree = true,
          treesitter = true,
          notify = false,
          mini = {
            enabled = false,
            indentscope_color = '',
          },
        },
      })
      vim.cmd.colorscheme 'catppuccin'
      
      -- Forcer les couleurs après le chargement du thème pour éviter le turquoise
      vim.api.nvim_create_autocmd('ColorScheme', {
        pattern = '*',
        callback = function()
          vim.cmd([[
            highlight Normal guibg=#1e1e2e guifg=#cdd6f4
            highlight NormalFloat guibg=#1e1e2e guifg=#cdd6f4
            highlight NonText guibg=#1e1e2e guifg=#45475a
            highlight EndOfBuffer guibg=#1e1e2e guifg=#1e1e2e
            highlight VertSplit guibg=#1e1e2e guifg=#6c7086
            highlight StatusLine guibg=#313244 guifg=#cdd6f4
            highlight StatusLineNC guibg=#1e1e2e guifg=#6c7086
            highlight WinSeparator guibg=#1e1e2e guifg=#6c7086
            highlight MsgArea guibg=#1e1e2e guifg=#cdd6f4
            highlight MsgSeparator guibg=#1e1e2e guifg=#6c7086
          ]])
        end,
      })
      
      -- Appliquer immédiatement aussi
      vim.cmd([[
        highlight Normal guibg=#1e1e2e guifg=#cdd6f4
        highlight NormalFloat guibg=#1e1e2e guifg=#cdd6f4
        highlight NonText guibg=#1e1e2e guifg=#45475a
        highlight EndOfBuffer guibg=#1e1e2e guifg=#1e1e2e
        highlight VertSplit guibg=#1e1e2e guifg=#6c7086
        highlight StatusLine guibg=#313244 guifg=#cdd6f4
        highlight StatusLineNC guibg=#1e1e2e guifg=#6c7086
        highlight WinSeparator guibg=#1e1e2e guifg=#6c7086
        highlight MsgArea guibg=#1e1e2e guifg=#cdd6f4
        highlight MsgSeparator guibg=#1e1e2e guifg=#6c7086
      ]])
    end,
  },

  -- Barre de statut en bas
  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function()
      require('lualine').setup({
        options = {
          theme = 'catppuccin',
          component_separators = { left = '│', right = '│' },
          section_separators = { left = '', right = '' },
        },
        sections = {
          lualine_a = { 'mode' },
          lualine_b = { 'branch', 'diff', 'diagnostics' },
          lualine_c = { 'filename' },
          lualine_x = { 'encoding', 'fileformat', 'filetype' },
          lualine_y = { 'progress' },
          lualine_z = { 'location' },
        },
      })
    end,
  },

  -- Barre d'onglets en haut
  {
    'akinsho/bufferline.nvim',
    version = '*',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function()
      require('bufferline').setup({
        options = {
          mode = 'tabs',
          separator_style = 'thin',
          always_show_bufferline = true,
          show_buffer_close_icons = true,
          show_close_icon = true,
          color_icons = true,
          diagnostics = 'nvim_lsp',
          offsets = {
            {
              filetype = 'NvimTree',
              text = 'Explorateur de fichiers',
              text_align = 'left',
              separator = true,
            },
          },
        },
      })
    end,
  },

  -- Explorateur de fichiers (comme dans VSCode)
  {
    'nvim-tree/nvim-tree.lua',
    version = '*',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function()
      require('nvim-tree').setup({
        view = {
          width = 30,
          side = 'left',
        },
        on_attach = function(bufnr)
          local api = require('nvim-tree.api')
          
          -- Raccourcis personnalisés
          local function opts(desc)
            return { desc = 'nvim-tree: ' .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
          end
          
          -- Raccourcis par défaut
          vim.keymap.set('n', '<C-]>', api.tree.change_root_to_node, opts('CD'))
          vim.keymap.set('n', '<C-e>', api.node.open.replace_tree_buffer, opts('Open: In Place'))
          vim.keymap.set('n', '<C-k>', api.node.show_info_popup, opts('Info'))
          vim.keymap.set('n', '<C-r>', api.fs.rename_sub, opts('Rename: Omit Filename'))
          vim.keymap.set('n', '<C-t>', api.node.open.tab, opts('Open: New Tab'))
          vim.keymap.set('n', '<C-v>', api.node.open.vertical, opts('Open: Vertical Split'))
          vim.keymap.set('n', '<C-x>', api.node.open.horizontal, opts('Open: Horizontal Split'))
          vim.keymap.set('n', '<BS>', api.node.navigate.parent_close, opts('Close Directory'))
          vim.keymap.set('n', '<CR>', api.node.open.edit, opts('Open'))
          vim.keymap.set('n', '<Tab>', api.node.open.preview, opts('Open Preview'))
          vim.keymap.set('n', '>', api.node.navigate.sibling.next, opts('Next Sibling'))
          vim.keymap.set('n', '<', api.node.navigate.sibling.prev, opts('Previous Sibling'))
          vim.keymap.set('n', '.', api.node.run.cmd, opts('Run Command'))
          vim.keymap.set('n', '-', api.tree.change_root_to_parent, opts('Up'))
          vim.keymap.set('n', 'a', api.fs.create, opts('Create'))
          vim.keymap.set('n', 'bmv', api.marks.bulk.move, opts('Move Bookmarked'))
          vim.keymap.set('n', 'B', api.tree.toggle_no_buffer_filter, opts('Toggle No Buffer'))
          vim.keymap.set('n', 'c', api.fs.copy.node, opts('Copy'))
          vim.keymap.set('n', 'C', api.tree.toggle_git_clean_filter, opts('Toggle Git Clean'))
          vim.keymap.set('n', '[c', api.node.navigate.git.prev, opts('Prev Git'))
          vim.keymap.set('n', ']c', api.node.navigate.git.next, opts('Next Git'))
          vim.keymap.set('n', 'd', api.fs.remove, opts('Delete'))
          vim.keymap.set('n', 'D', api.fs.trash, opts('Trash'))
          vim.keymap.set('n', 'E', api.tree.expand_all, opts('Expand All'))
          vim.keymap.set('n', 'e', api.fs.rename_basename, opts('Rename: Basename'))
          vim.keymap.set('n', ']e', api.node.navigate.diagnostics.next, opts('Next Diagnostic'))
          vim.keymap.set('n', '[e', api.node.navigate.diagnostics.prev, opts('Prev Diagnostic'))
          vim.keymap.set('n', 'F', api.live_filter.clear, opts('Clean Filter'))
          vim.keymap.set('n', 'f', api.live_filter.start, opts('Filter'))
          vim.keymap.set('n', 'g?', api.tree.toggle_help, opts('Help'))
          vim.keymap.set('n', 'gy', api.fs.copy.absolute_path, opts('Copy Absolute Path'))
          vim.keymap.set('n', 'H', api.tree.toggle_hidden_filter, opts('Toggle Dotfiles'))
          vim.keymap.set('n', 'I', api.tree.toggle_gitignore_filter, opts('Toggle Git Ignore'))
          vim.keymap.set('n', 'J', api.node.navigate.sibling.last, opts('Last Sibling'))
          vim.keymap.set('n', 'K', api.node.navigate.sibling.first, opts('First Sibling'))
          vim.keymap.set('n', 'm', api.marks.toggle, opts('Toggle Bookmark'))
          vim.keymap.set('n', 'o', api.node.open.edit, opts('Open'))
          vim.keymap.set('n', 'O', api.node.open.no_window_picker, opts('Open: No Window Picker'))
          vim.keymap.set('n', 'p', api.fs.paste, opts('Paste'))
          vim.keymap.set('n', 'P', api.node.navigate.parent, opts('Parent Directory'))
          vim.keymap.set('n', 'q', api.tree.close, opts('Close'))
          vim.keymap.set('n', 'r', api.fs.rename, opts('Rename'))
          vim.keymap.set('n', 'R', api.tree.reload, opts('Refresh'))
          vim.keymap.set('n', 's', api.node.run.system, opts('Run System'))
          vim.keymap.set('n', 'S', api.tree.search_node, opts('Search'))
          vim.keymap.set('n', 'U', api.tree.toggle_custom_filter, opts('Toggle Hidden'))
          vim.keymap.set('n', 'W', api.tree.collapse_all, opts('Collapse'))
          vim.keymap.set('n', 'x', api.fs.cut, opts('Cut'))
          vim.keymap.set('n', 'y', api.fs.copy.filename, opts('Copy Name'))
          vim.keymap.set('n', 'Y', api.fs.copy.relative_path, opts('Copy Relative Path'))
          vim.keymap.set('n', '<2-LeftMouse>', api.node.open.edit, opts('Open'))
          vim.keymap.set('n', '<2-RightMouse>', api.tree.change_root_to_node, opts('CD'))
        end,
        renderer = {
          group_empty = true,
          icons = {
            show = {
              file = true,
              folder = true,
              folder_arrow = true,
              git = true,
            },
            glyphs = {
              default = '📄',
              symlink = '🔗',
              folder = {
                arrow_closed = '▶',
                arrow_open = '▼',
                default = '📁',
                open = '📂',
                empty = '📁',
                empty_open = '📂',
                symlink = '🔗',
                symlink_open = '🔗',
              },
            },
          },
        },
        filters = {
          dotfiles = false,
        },
        git = {
          enable = true,
          ignore = false,
          timeout = 500,
        },
        actions = {
          open_file = {
            window_picker = {
              enable = false,
            },
          },
        },
      })
    end,
  },

  -- Icônes pour les fichiers
  {
    'nvim-tree/nvim-web-devicons',
    lazy = true,
  },

  -- Indentation visuelle
  {
    'lukas-reineke/indent-blankline.nvim',
    main = 'ibl',
    config = function()
      require('ibl').setup({
        indent = {
          char = '│',
          tab_char = '│',
        },
        scope = {
          enabled = true,
          char = '└',
          highlight = { 'Function', 'Label' },
        },
      })
    end,
  },

  -- Amélioration de la barre de commande
  {
    'folke/noice.nvim',
    event = 'VeryLazy',
    dependencies = {
      'MunifTanjim/nui.nvim',
      'rcarriga/nvim-notify',
    },
    config = function()
      require('noice').setup({
        lsp = {
          override = {
            ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
            ['vim.lsp.util.stylize_markdown'] = true,
            ['cmp.entry.get_documentation'] = true,
          },
        },
        presets = {
          bottom_search = true,
          command_palette = true,
          long_message_to_split = true,
          inc_rename = false,
          lsp_doc_border = false,
        },
      })
    end,
  },

  -- Notifications améliorées
  {
    'rcarriga/nvim-notify',
    config = function()
      require('notify').setup({
        stages = 'fade_in_slide_out',
        timeout = 3000,
        max_height = function()
          return math.floor(vim.o.lines * 0.75)
        end,
        max_width = function()
          return math.floor(vim.o.columns * 0.75)
        end,
      })
      vim.notify = require('notify')
    end,
  },
}

