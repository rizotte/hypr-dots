return {
  -- подсветка синтаксиса
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      local status, ts = pcall(require, "nvim-treesitter.configs")
      if not status then return end
      ts.setup({
        ensure_installed = { "lua", "python", "bash", "markdown", "vim", "vimdoc" },
        highlight = { enable = true },
        indent = { enable = true },
      })
    end,
  },
  -- LSP и Mason
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp", -- добавил зависимость, чтобы capabilities работали
    },
    config = function()
      require("mason").setup()
      require("mason-lspconfig").setup({
        ensure_installed = { "pyright", "lua_ls" },
      })

      local lspconfig = require("lspconfig")
      
      -- подключаем возможности автодополнения
      local capabilities = require('cmp_nvim_lsp').default_capabilities()

      -- Питон (теперь с поддержкой подсказок)
      lspconfig.pyright.setup({
        capabilities = capabilities,
      })

      -- Луа (с фиксом и поддержкой подсказок)
      lspconfig.lua_ls.setup({
        capabilities = capabilities,
        settings = {
          Lua = {
            diagnostics = {
              globals = { "vim" },
            },
          },
        },
      })
    end,
  },
}
