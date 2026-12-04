-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Toggle light/dark theme (catppuccin latte/mocha)
local function toggle_background()
  vim.o.background = vim.o.background == "dark" and "light" or "dark"
  require("catppuccin").load()
  require("config.kuronio-theme").apply()
  require("lualine").setup(require("config.kuronio-theme").statusline())
end

-- Override LazyVim's bare <leader>ub (Dark Background) so the colorscheme
-- actually reloads on background change
vim.keymap.set("n", "<leader>ub", toggle_background, { desc = "Toggle Dark/Light Background" })
vim.api.nvim_create_user_command("ThemeToggle", toggle_background, { desc = "Toggle light/dark theme" })
