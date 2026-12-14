-- explorer opens without the search box; "/" brings it up when needed
return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        -- auto_hide: search box hides again once focus leaves it
        explorer = { layout = { hidden = { "input" }, auto_hide = { "input" } } },
      },
    },
  },
}
