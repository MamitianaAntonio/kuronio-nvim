return {
  -- Theme
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "auto",
        transparent_background = true,
        background = {
          light = "latte",
          dark = "mocha",
        },
        no_bold = true, -- pas de bold excessif
        term_colors = true,
      })

      vim.cmd.colorscheme("catppuccin")

      vim.api.nvim_create_autocmd("ColorScheme", {
        callback = function()
          require("config.kuronio-theme").apply()
        end,
      })

      require("config.kuronio-theme").apply()
    end,
  },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin",
    },
  },

  -- Snacks
  {
    "folke/snacks.nvim",

    opts = {
      -- Dashboard
      dashboard = {
        sections = {
          {
            section = "terminal",
            cmd = "chafa --format symbols --symbols vhalf --size 60x10 ~/.config/nvim/assets/kuronio.png; sleep .1",
            height = 8,
            padding = 1,
          },
          { section = "keys", gap = 1, padding = 1 },
          { section = "startup" },
        },
      },

      -- Indent
      indent = {
        enabled = true,
        char = "▏",
        only_scope = false,
        only_current = false,
        hl = "SnacksIndent",

        scope = {
          enabled = false,
        },

        chunk = {
          enabled = false,
        },

        animate = {
          enabled = false,
        },
      },
    },

    init = function()
      vim.api.nvim_set_hl(0, "SnacksIndent", {
        fg = require("config.kuronio-theme").palette().indent,
      })
    end,
  },

  -- Statusline
  {
    "nvim-lualine/lualine.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    opts = function()
      return require("config.kuronio-theme").statusline()
    end,
  },
}
