return {
  
  -- тема tokyonight
    {
      'sainnhe/gruvbox-material',
      lazy = false,
      priority = 1000,
      config = function()
        -- 0 - обычный фон, 1 - прозрачный, 2 - прозрачный везде (включая плагины)
        vim.g.gruvbox_material_transparent_background = 2
        -- Optionally configure and load the colorscheme
        -- directly inside the plugin declaration.
        vim.g.gruvbox_material_enable_italic = true
        vim.cmd.colorscheme('gruvbox-material')
      end
    },
  -- статусная строка (внизу)
  {
    "echasnovski/mini.statusline",
    config = function()
      require('mini.statusline').setup({ set_vim_settings = false })
    end
  },
  -- bufferline
  {
    "akinsho/bufferline.nvim",
    dependencies = "nvim-tree/nvim-web-devicons",
    opts = {
      options = {
        offsets = {{ filetype = "NvimTree", text = "File Explorer", padding = 1 }}
      }
    }
  },
  {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {},
  },

  {
  "echasnovski/mini.indentscope",
  version = false,
  opts = {
    symbol = "│",
    options = { try_as_border = true },
  },
  },
  -- dashboard
  {
    'nvimdev/dashboard-nvim',
    event = 'VimEnter',
    config = function()
      require('dashboard').setup({
        theme = 'hyper',
        config = {
          header = {
            [[                                  ]],
            [[  ███╗   ██╗██╗   ██╗██╗███╗   ███╗ ]],
            [[  ████╗  ██║██║   ██║██║████╗ ████║ ]],
            [[  ██╔██╗ ██║██║   ██║██║██╔████╔██║ ]],
            [[  ██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║ ]],
            [[  ██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║ ]],
            [[  ╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝ ]],
            [[                                  ]],
          },
          shortcut = {
            { desc = '󰊄 поиск файлов', group = 'Label', action = 'Telescope find_files', key = 'f' },
            { desc = '󰱼 поиск текста', group = 'Label', action = 'Telescope live_grep', key = 'g' },
            { desc = ' недавние', group = 'Label', action = 'Telescope oldfiles', key = 'r' },
            { desc = ' настройки', group = 'Label', action = 'edit $MYVIMRC', key = 'c' },
          },
        },
      })
    end,
  }
}
