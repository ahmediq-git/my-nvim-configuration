return {
  "Mofiqul/vscode.nvim",
  priority = 1000,

  config = function()
    vim.o.background = "dark"

    require("vscode").setup({
      transparent = false,
      italic_comments = true,
      underline_links = true,
      disable_nvimtree_bg = true,
    })

    vim.cmd.colorscheme("vscode")

    local c = require("vscode.colors").get_colors()

    -- FORCE overrides AFTER colorscheme
    local hl = vim.api.nvim_set_hl

    -- Functions / methods
    hl(0, "@function", { fg = c.vscYellow })
    hl(0, "@function.call", { fg = c.vscYellow })
    hl(0, "@method", { fg = c.vscYellow })
    hl(0, "@method.call", { fg = c.vscYellow })
    hl(0, "Function", { fg = c.vscYellow })

    -- LSP
    hl(0, "@lsp.type.function", { fg = c.vscYellow })
    hl(0, "@lsp.type.method", { fg = c.vscYellow })

    -- React components
    hl(0, "@tag.tsx", { fg = "#4ec9b0" })
    hl(0, "@tag.jsx", { fg = "#4ec9b0" })
    hl(0, "@constructor.tsx", { fg = "#4ec9b0" })
    hl(0, "@constructor.jsx", { fg = "#4ec9b0" })

    -- Attributes
    hl(0, "@tag.attribute.tsx", { fg = "#9cdcfe" })
    hl(0, "@tag.attribute.jsx", { fg = "#9cdcfe" })
  end,
}
