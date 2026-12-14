--- Set random color scheme with turning off transparent background
local function randomize_theme()
  local night_themes = {
    "gruvbox",
    "tokyonight",
    "catppuccin-mocha",
    "dracula",
    "kanagawa",
  }
  local idx = tonumber(os.date("%S")) % #night_themes + 1

  local colorscheme = night_themes[idx]
  vim.notify("Selected colorscheme: " .. colorscheme)

  vim.cmd.colorscheme(colorscheme)
end

-- Define a keymap to randomize color scheme
vim.keymap.set("n", "<leader>tc", randomize_theme, {
  desc = "Randomize colorscheme",
})

return {
  { "ellisonleao/gruvbox.nvim", lazy = true },
  {
    "folke/tokyonight.nvim",
    lazy = true,
    opts = { style = "moon" },
  },
  {
    "Mofiqul/dracula.nvim",
    opts = {
      show_end_of_buffer = true,
      -- set italic comment
      italic_comment = true,
    },
    config = function(_, opts)
      local dracula = require("dracula")
      dracula.setup(opts)
      -- Disable spell check as it's too red
      vim.o.spell = false
    end,
    lazy = true,
  },
  {
    "rebelot/kanagawa.nvim",
    lazy = true,
    opts = {
      dimInactive = true, -- dim inactive window `:h hl-NormalNC`
      -- Remove gutter background
      colors = {
        theme = {
          all = {
            ui = {
              bg_gutter = "none",
            },
          },
        },
      },
      overrides = function(colors)
        local theme = colors.theme
        return {
          -- Transparent background
          NormalFloat = { bg = "none" },
          FloatBorder = { bg = "none" },
          FloatTitle = { bg = "none" },
        }
      end,
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "tokyonight",
    },
  },
}
