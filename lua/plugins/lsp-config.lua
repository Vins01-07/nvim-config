return {
  -- Mason installer
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },

  -- Mason bridge for LSP
  {
    "williamboman/mason-lspconfig.nvim",
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          -- Web Dev
          "html",
          "cssls",
          "ts_ls",       -- ✅ REPLACED tsse
          "jsonls",
          "emmet_ls",
          "yamlls",
          "eslint",
          "tailwindcss",
          "marksman",    -- Markdown

          -- Backend / Systems
          "lua_ls",
          "pyright",     -- Python
          "clangd",      -- C/C++
          "jdtls",       -- Java
          "bashls",
          "dockerls",
        },
      })
    end,
  },

  -- LSP configuration
  {
    "neovim/nvim-lspconfig",
    config = function()
      local lspconfig = require("lspconfig")

      local servers = {
        -- Web Dev
        "html",
        "cssls",
        "ts_ls",       -- ✅ Updated here too
        "jsonls",
        "emmet_ls",
        "yamlls",
        "eslint",
        "tailwindcss",
        "marksman",

        -- Backend / Systems
        "lua_ls",
        "pyright",
        "clangd",
        "jdtls",
        "bashls",
        "dockerls",
      }

      for _, server in ipairs(servers) do
        local ok, _ = pcall(function()
          lspconfig[server].setup({})
        end)
        if not ok then
          vim.notify("LSP setup failed for: " .. server, vim.log.levels.WARN)
        end
      end

      -- LSP Keybindings
      local opts = { noremap = true, silent = true }
      vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
      vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
      vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
      vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)
    end,
  },
}

