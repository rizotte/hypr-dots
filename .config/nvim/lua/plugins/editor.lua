return {
  -- nvim-tree
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = "nvim-tree/nvim-web-devicons",
    config = function()
      require("nvim-tree").setup({
        view = { width = 30 },
        renderer = { group_empty = true }
      })
    end
  },
  -- telescope
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {}
  },
  -- mini.pairs (автоскобки)
  {
    "echasnovski/mini.pairs",
    event = "InsertEnter",
    opts = {},
  },

  -- Trouble (красивый список ошибок)
  {
    "folke/trouble.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {},
  },

  {
    'michaelb/sniprun',
    build = 'sh ./install.sh',
    config = function()
      require'sniprun'.setup({
        display = { "Terminal" } -- результат будет виден прямо в коде
      })
    end,
  },

  -- движок автодополнения
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",     -- подсказки от LSP
      "hrsh7th/cmp-buffer",       -- подсказки из текущего файла
      "hrsh7th/cmp-path",         -- подсказки путей к файлам
      "L3MON4D3/LuaSnip",         -- движок сниппетов
      "saadparwaiz1/cmp_luasnip", -- интеграция сниппетов с cmp
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")

      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-d>"] = cmp.mapping.scroll_docs(-4),
          ["<C-f>"] = cmp.mapping.scroll_docs(4),
          ["<C-Space>"] = cmp.mapping.complete(), -- вызвать меню вручную
          ["<CR>"] = cmp.mapping.confirm({ select = true }), -- подтвердить выбор
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
          { name = "buffer" },
          { name = "path" },
        }),
      })
    end,
  },

  {
  "lewis6991/gitsigns.nvim",
  opts = {
    signs = {
      add = { text = "▎" },
      change = { text = "▎" },
      delete = { text = "" },
    },
  },
  },

  {
    "kylechui/nvim-surround",
    version = "*", -- использовать последнюю стабильную версию
    event = "VeryLazy",
    config = function()
        require("nvim-surround").setup({
            -- здесь можно оставить пустым для стандартных настроек
        })
    end,
  },
  -- плавающий терминал
  {
    'akinsho/toggleterm.nvim',
    version = "*",
    config = function()
      require("toggleterm").setup({
        size = 20,
        open_mapping = [[<c-\>]], -- вызвать на Ctrl + \
        hide_numbers = true,
        shade_terminals = true,
        shading_factor = 2,
        start_in_insert = true,
        insert_mappings = true,
        terminal_mappings = true,
        persist_size = true,
        direction = 'float', -- можно менять на 'horizontal' или 'vertical'
        close_on_exit = true,
        shell = vim.o.shell,
        float_opts = {
          border = 'curved', -- закругленные углы (красиво в hyprland)
          winblend = 3,
        },
      })
    end
  },
}
