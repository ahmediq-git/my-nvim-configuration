return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
  },
  config = function()
    -- Setup mason first
    require("mason").setup()
    
    local mason_lspconfig = require("mason-lspconfig")
    mason_lspconfig.setup({
      ensure_installed = {
        "ts_ls", -- TypeScript/JavaScript
        "lua_ls", -- Lua
        "html", -- HTML
        "cssls", -- CSS
        "jsonls", -- JSON
        "tailwindcss", -- Tailwind CSS (optional)
      },
      automatic_installation = true,
    })

    -- LSP keymaps
    local on_attach = function(client, bufnr)
      local opts = { buffer = bufnr, silent = true }
      
      -- Type hovering
      vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
      
      -- Go to definition
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
      vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
      
      -- Go to implementation/references
      vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
      vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
      
      -- Rename symbol
      vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
      
      -- Code actions
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
      
      -- Show diagnostics
      vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)
      vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
      vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
    end

    local capabilities = require("cmp_nvim_lsp").default_capabilities()

    -- Setup handlers for each server
    local handlers = {
      -- Default handler
      function(server_name)
        vim.lsp.enable(server_name)
        vim.lsp.config(server_name, {
          on_attach = on_attach,
          capabilities = capabilities,
        })
      end,
      
      -- Lua-specific config
      ["lua_ls"] = function()
        vim.lsp.enable("lua_ls")
        vim.lsp.config("lua_ls", {
          on_attach = on_attach,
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
    }
    
    -- Apply handlers
    for _, server_name in ipairs(mason_lspconfig.get_installed_servers()) do
      local handler = handlers[server_name] or handlers[1]
      handler(server_name)
    end

    -- Diagnostic symbols in sign column
    local signs = { Error = " ", Warn = " ", Hint = " ", Info = " " }
    for type, icon in pairs(signs) do
      local hl = "DiagnosticSign" .. type
      vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
    end

    -- Diagnostic config
    vim.diagnostic.config({
      virtual_text = true,
      signs = true,
      update_in_insert = false,
      underline = true,
      severity_sort = true,
      float = {
        border = "rounded",
        source = "always",
      },
    })
  end,
}
