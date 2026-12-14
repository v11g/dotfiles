-- extra parsers on top of LazyVim's list (ensure_installed is merged, not replaced)
return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "css",
        "hurl",
        "json5",
        "graphql",
        "prisma",
        "rust",
        "go",
      },
      highlight = { disable = { "css" } },
      indent = { disable = { "css" } },
    },
  },
}
