return {
  "HiPhish/rainbow-delimiters.nvim",
  event = { "BufReadPost", "BufNewFile" },
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
  },
  config = function()
    local rd = require("rainbow-delimiters")

    -- ------------------------------------------------------------
    -- 1. GLOBAL CONFIG (TSX / JSX SAFE)
    -- ------------------------------------------------------------
    vim.g.rainbow_delimiters = {
      strategy = {
        [""] = rd.strategy["global"],
      },
      query = {
        [""] = "rainbow-delimiters",
        lua = "rainbow-blocks",

        javascript = "rainbow-delimiters",
        javascriptreact = "rainbow-delimiters",
        typescript = "rainbow-delimiters",
        typescriptreact = "rainbow-delimiters",
      },
      -- 🔒 EXACTLY 3 COLORS — cycles automatically
      highlight = {
        "RainbowDelimiterYellow",
        "RainbowDelimiterViolet",
        "RainbowDelimiterBlue",
      },
    }

    -- ------------------------------------------------------------
    -- 2. HIGHLIGHT DEFINITIONS (VSCode-accurate)
    -- ------------------------------------------------------------
    local function set_rainbow_colors()
      local hl = vim.api.nvim_set_hl

      hl(0, "RainbowDelimiterYellow", { fg = "#ffd800" })
      hl(0, "RainbowDelimiterViolet", { fg = "#c266bf" })
      hl(0, "RainbowDelimiterBlue", { fg = "#169fff" })
    end

    -- Apply now
    set_rainbow_colors()

    -- ------------------------------------------------------------
    -- 3. REAPPLY AFTER COLORSCHEME CHANGES (vscode.nvim-proof)
    -- ------------------------------------------------------------
    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("RainbowDelimitersColors", { clear = true }),
      callback = set_rainbow_colors,
    })

    -- ------------------------------------------------------------
    -- 4. TSX / JSX FAILSAFE
    -- ------------------------------------------------------------
    vim.api.nvim_create_autocmd("FileType", {
      pattern = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
      },
      callback = function()
        vim.schedule(function()
          pcall(require("rainbow-delimiters").enable)
        end)
      end,
    })
  end,
}
