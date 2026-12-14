local neogeo_opts = {}

if not vim.g.vscode then
  neogeo_opts = {
    enabled = true,
    -- built-in vim.snippet; LazyVim no longer ships LuaSnip
    snippet_engine = "nvim",
  }
end

return {
  {
    -- A better annotation generator. Supports multiple languages and annotation conventions.
    -- <C-n> to jump to next annotation, <C-p> to jump to previous annotation
    "danymat/neogen",
    vscode = true,
    dependencies = "nvim-treesitter/nvim-treesitter",
    opts = neogeo_opts,
    cmd = "Neogen",
    keys = {
      -- explicit types: plain :Neogen guesses "class" for functions with the current treesitter
      { "<leader>ci", "<cmd>Neogen func<cr>", desc = "Neogen - Function docstring" },
      { "<leader>cI", "<cmd>Neogen class<cr>", desc = "Neogen - Class docstring" },
    },
  },
}
