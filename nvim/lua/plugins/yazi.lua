-- yazi file manager inside nvim. Keys under <leader>f: LazyVim's own <leader>- (split) and <C-Up> (resize) stay untouched
return {
  "mikavilpas/yazi.nvim",
  version = "*",
  event = "VeryLazy",
  dependencies = {
    { "nvim-lua/plenary.nvim", lazy = true },
  },
  keys = {
    { "<leader>fy", mode = { "n", "v" }, "<cmd>Yazi<cr>", desc = "Yazi (current file)" },
    { "<leader>fY", "<cmd>Yazi cwd<cr>", desc = "Yazi (cwd)" },
  },
  opts = {
    open_for_directories = false,
    keymaps = { show_help = "<f1>" },
  },
}
