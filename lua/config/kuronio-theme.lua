local M = {}

-- Kuronio violet accents + Catppuccin colors, one set per background
local palettes = {
  dark = {
    accent = "#4d4188", -- primary Kuronio violet (muted, not neon)
    accent_soft = "#7568bd", -- softer violet, for less prominent elements
    bg_deep = "#181825", -- catppuccin mantle
    fg_light = "#cdd6f4", -- catppuccin text
    visual = "#3a3a4a", -- Visual selection background

    -- lualine
    mode_bg = "#cba6f7",
    mode_fg = "#1e1e2e",
    branch = "#b4befe",
    text = "#cdd6f4",
    filetype = "#a6adc8",
    separator = "#585b70",
    location = "#89b4fa",
    inactive = "#6c7086",
    indent = "#313244",
  },
  light = {
    accent = "#4d4188",
    accent_soft = "#6b5cb8", -- slightly darker violet, readable on light bg
    bg_deep = "#e6e9ef", -- catppuccin mantle (latte)
    fg_light = "#4c4f69", -- catppuccin text (latte)
    visual = "#acb0be", -- Visual selection background (latte surface2)

    -- lualine
    mode_bg = "#cba6f7",
    mode_fg = "#1e1e2e",
    branch = "#7287fd",
    text = "#4c4f69",
    filetype = "#6c6f85",
    separator = "#9ca0b0",
    location = "#1e66f5",
    inactive = "#9ca0b0",
    indent = "#ccd0da",
  },
}

function M.palette()
  return palettes[vim.o.background == "light" and "light" or "dark"]
end

function M.apply()
  local hl = vim.api.nvim_set_hl
  local p = M.palette()

  -- Dashboard header: the one place Kuronio should be clearly visible
  hl(0, "SnacksDashboardHeader", { fg = p.accent_soft })

  -- Current line number: a subtle daily-use accent, doesn't compete
  -- with catppuccin's diagnostic/syntax colors
  hl(0, "CursorLineNr", { fg = p.accent })

  -- Floating window borders: tinted just enough to feel intentional,
  -- dark enough to stay in catppuccin's tonal range
  hl(0, "FloatBorder", { fg = p.accent_soft, bg = "NONE" })

  -- Popup menu selection: uses the accent as background, but kept
  -- dark/muted rather than a bright violet block
  hl(0, "PmenuSel", { fg = p.fg_light, bg = p.bg_deep })

  -- Indent guides
  hl(0, "SnacksIndent", { fg = p.indent })

  -- Visual selection
  hl(0, "Visual", { bg = p.visual, bold = false })
end

-- Full lualine statusline config for the current background
function M.statusline()
  local p = M.palette()

  return {
    options = {
      theme = "auto",
      globalstatus = true,

      component_separators = "",
      section_separators = "",

      disabled_filetypes = {
        statusline = {
          "dashboard",
          "alpha",
          "starter",
        },
      },

      always_divide_middle = false,

      refresh = {
        statusline = 100,
      },
    },

    sections = {
      -- MODE
      lualine_a = {
        {
          "mode",

          fmt = function()
            local mode_icons = {
              n = "󰆧", -- Normal
              i = "󰏫", -- Insert
              v = "󰈈", -- Visual
              [""] = "󰈈", -- Visual Block
              V = "󰈈", -- Visual Line
              c = "󰘳", -- Command
              R = "󰛔", -- Replace
              t = "󰆍", -- Terminal
            }

            return mode_icons[vim.fn.mode()] or "󰊠"
          end,

          padding = {
            left = 1,
            right = 1,
          },

          color = {
            fg = p.mode_fg,
            bg = p.mode_bg,
            gui = "NONE",
          },
        },
      },

      -- GIT
      lualine_b = {
        {
          "branch",
          icon = "",

          padding = {
            left = 1,
            right = 1,
          },

          color = {
            fg = p.branch,
          },
        },

        {
          "diff",

          symbols = {
            added = "＋",
            modified = "～",
            removed = "－",
          },

          padding = {
            left = 1,
            right = 1,
          },

          colored = true,
        },
      },

      -- FILE
      lualine_c = {
        {
          "filename",
          path = 1,

          symbols = {
            modified = " ●",
            readonly = " ",
            unnamed = "[No Name]",
          },

          color = {
            fg = p.text,
          },

          padding = {
            left = 2,
            right = 1,
          },
        },
      },

      -- RIGHT
      lualine_x = {
        {
          "diagnostics",

          symbols = {
            error = "󰅚 ",
            warn = "󰀪 ",
            info = "󰋽 ",
            hint = "󰌶 ",
          },

          colored = true,

          padding = {
            left = 1,
            right = 1,
          },
        },

        {
          "filetype",
          icon_only = true,

          padding = {
            left = 1,
            right = 1,
          },

          color = {
            fg = p.filetype,
          },
        },

        {
          function()
            return "│"
          end,

          color = {
            fg = p.separator,
          },

          padding = 0,
        },

        {
          "location",

          padding = {
            left = 1,
            right = 1,
          },

          color = {
            fg = p.location,
          },
        },
      },

      lualine_y = {},

      -- SIGNATURE
      lualine_z = {
        {
          function()
            return "󰔷 Kuronio"
          end,

          padding = {
            left = 1,
            right = 1,
          },

          color = {
            fg = p.mode_fg,
            bg = p.mode_bg,
            gui = "bold",
          },
        },
      },
    },

    -- Inactive
    inactive_sections = {
      lualine_a = {},
      lualine_b = {},

      lualine_c = {
        {
          "filename",
          path = 1,

          color = {
            fg = p.inactive,
          },
        },
      },

      lualine_x = {},
      lualine_y = {},
      lualine_z = {},
    },
  }
end

return M